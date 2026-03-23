#include <conio.h>
#include <i86.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>

#include "baslib.h"

#include <dos.h>

static char __far *vga;
static unsigned char __far *bios_font;

static int text_row = 0;
static int text_col = 0;
static unsigned char text_colour = 7;


void screen0() {
    union REGPACK regs;

    regs.w.ax = 0x0003;  // AH = 0 (Set Mode), AL = 0x03 (Standard Text Mode)
    intr(0x10, &regs);
}

void screen9() {
    union REGPACK regs;

    regs.w.ax = 0x0010;  // AH = 0 (Set Mode), AL = 0x10 (Mode 10h/Screen 9)
    intr(0x10, &regs);

    bios_font = get_bios_font();
    vga = (char __far *)MK_FP(0xA000, 0x0000);

    // set write mode 0 and mask state
    outpw(0x3CE, 0x05);
    outpw(0x3CE, 0xFF08);
}

void set_visual_page(int page) {
    union REGPACK regs;

    regs.h.ah = 0x05;
    regs.h.al = (unsigned char)page;
    intr(0x10, &regs);
}

void cls() {
    // Sequencer index, 2 is the map mask register and 15 enables all planes
    outpw(0x3C4, 0x0F02);
    
    _fmemset(vga, 0, 28000);
}

void cls_page(int page) {
    // Sequencer index, 2 is the map mask register and 15 enables all planes
    outpw(0x3C4, 0x0F02);
    
    _fmemset(vga + (page * 0x8000), 0, 28000);
}

void pcopy() {
    unsigned char __far *src;
    unsigned char __far *dest;
    volatile register unsigned char _;
    register int i;

    src = vga;
    dest = vga + 0x8000;

    // Use EGA write mode 1 to copy screens
    outpw(0x3CE, 0x0105);

    for(i = 0; i < 28000; i++) {
        _ = *src++;
        *dest++ = _;
    }

    // Reset write mode 0
    outpw(0x3CE, 0x0005);
}

unsigned char __far *get_bios_font() {
    union REGPACK regs;

    regs.w.ax = 0x1130; // 11 = character generator, 30 = get current info
    regs.w.bx = 0x0200; // 02 = 8x14 character set (BL is not used)

    intr(0x10, &regs);
    return (unsigned char __far *)MK_FP(regs.w.es, regs.w.bp);
}

void print_char(char c) {
    unsigned int offset;
    unsigned int i;
    volatile register unsigned char _;
    unsigned char __far *char_data = bios_font + (unsigned char)c * 14;

    if(c == '\n') {
        text_col = 0;
        text_row++;
        return;
    }

    if(c == '\b') {
        if(text_col > 1) text_col--;
        return;
    }

    offset = (text_row * 14 * 80) + text_col;

    outpw(0x3CE, 0x0005); // Set write mode 0
    outpw(0x3C4, 0x0F02); // Enable all planes
    
    for (i = 0; i < 14; i++) {
        vga[offset] = 0;
        offset += 80;
    }

    offset -= (80*14);

    outpw(0x3C4, 0x02 | text_colour << 8); // Enable only the current colour

    for (i = 0; i < 14; i++) {
        vga[offset] = char_data[i];
        offset += 80; // next scanline
    }

    // Reset the planes to all enabled
    outpw(0x3C4, 0x0F02);

    // Advance the text position for BASIC compatibility
    text_col++;
    if(text_col >= 80) {
        text_col = 0;
        text_row++;
    }
}

void print(const char *format, ...) {
    char buffer[80];
    const char *c;

    va_list args;

    va_start(args, format);
    vsprintf(buffer, format, args);
    va_end(args);

    c = buffer;
    while(*c) {
        print_char(*c++);
    }
}

void locate(unsigned char row, unsigned char col) {
    text_row = row - 1;
    text_col = col - 1;
}

void colour(unsigned char colour) {
    text_colour = colour;
}

void bload(const char *filename, unsigned char __far *dest) {
    FILE *fp;
    unsigned char header[7];
    unsigned short length;
    unsigned int i;

    fp = fopen(filename, "rb");
    if (!fp) return;

    if (fread(header, 1, 7, fp) != 7) {
        fclose(fp);
        return;
    }

    length = *(unsigned short *)&header[5];

    for (i = 0; i < length; i++) {
        dest[i] = (unsigned char)fgetc(fp);
    }

    fclose(fp);
}

void pset(int x, int y, unsigned char colour) {
    unsigned char __far *ptr;
    volatile register unsigned char _;

    ptr = vga + (y * 80) + (x >> 3);

    // enable set/reset
    outpw(0x3CE, 0x0F01);

    // set the colour
    outpw(0x3CE, colour << 8);

    // set bit mask according to horizontal pixel
    outpw(0x3CE, 0x08 | (0x80 >> (x & 0x07)) << 8);

    // load the latches to prevent destruction of adjacent pixels
    _ = *ptr;
    *ptr = colour;

    // Restore write mode 0 and mask state
    outpw(0x3CE, 0x0000);
    outpw(0x3CE, 0x0001);
    outpw(0x3CE, 0xFF08);
}

unsigned char get_point(int x, int y) {
    unsigned char __far *ptr;
    register unsigned char c = 0;
    register unsigned char mask;
    register unsigned char p;

    ptr = vga + (y * 80) + (x >> 3);
    mask = 0x80 >> (x & 7);

    for(p = 0; p < 4; p++) {
        // select plane to read
        outpw(0x3CE, 0x04 | p << 8);

        // add bit if set
        if(*ptr & mask) c |= (1 << p);
    }

    return c;
}

void hline(int x1, int x2, int y, unsigned char colour) {
    int i, x;
    int x1_bytes, x2_bytes;
    int dx, n_bytes;
    unsigned char __far *ptr;
    volatile register unsigned char _;
    char lmask, rmask;

    // swap coords if necessary
    if(x1 > x2) {
        x = x1; x1 = x2; x2 = x;
    }

    x1_bytes = x1 >> 3;
    x2_bytes = x2 >> 3;
   
    dx = x2_bytes - x1_bytes;
    ptr = vga + (y * 80) + (x1_bytes);

    // fill all bits in the set register
    outpw(0x3CE, 0x0F01);

    // set the colour
    outpw(0x3CE, 0x00 | colour << 8);

    switch (x1 % 8) {
        case 0: lmask=0xFF; break;
        case 1: lmask=0x7F; break;
        case 2: lmask=0x3F; break;
        case 3: lmask=0x1F; break;
        case 4: lmask=0x0F; break;
        case 5: lmask=0x07; break;
        case 6: lmask=0x03; break;
        case 7: lmask=0x01; break;
    }

    switch (x2 % 8) {
        case 0: rmask=0x80; break;
        case 1: rmask=0xC0; break;
        case 2: rmask=0xE0; break;
        case 3: rmask=0xF0; break;
        case 4: rmask=0xF8; break;
        case 5: rmask=0xFC; break;
        case 6: rmask=0xFE; break;
        case 7: rmask=0xFF; break;
    }

    if(dx == 0) {
        outpw(0x3CE, 0x08 | (lmask & rmask) << 8);
        _ = *ptr;
        *ptr = _; // set register contains colour here so value doesn't matter
    } else if(dx == 1) {
        outpw(0x3CE, 0x08 | lmask << 8);
        _ = *ptr;
        *ptr = _;

        outpw(0x3CE, 0x08 | rmask << 8);
        _ = *++ptr;
        *ptr = _;
    } else if (dx > 1) {
        n_bytes = dx - 1;

        outpw(0x3CE, 0x08 | lmask << 8);
        _ = *ptr;
        *ptr = _;
        
        outp(0x3CF, 0XFF);
        _fmemset(++ptr, _, n_bytes);

        ptr += n_bytes;
        outpw(0x3CE, 0x08 | rmask << 8);
        _ = *ptr;
        *ptr = _;
    }

    // cleanup
    outpw(0x3CE, 0x00);
    outpw(0x3CE, 0x01);
    
    //outpw(0x3C4, 0x0F02);
    outpw(0x3CE, 0xFF08);
}

void vline(int x, int y1, int y2, unsigned char colour) {
    int x_bytes;
    unsigned char __far *ptr;
    volatile register unsigned char _;
    int y, dy;

    ptr = vga + (y1 * 80) + (x >> 3);

    if(y1 > y2) {
        y = y1; y1 = y2; y2 = y;
    }

    dy = (y2 - y1) + 1;
    
    // fill all bits in the set register
    outpw(0x3CE, 0x0F00);

    // set the colour
    outpw(0x3CE, 0x01 | colour << 8);

    // set bit mask according to horizontal pixel
    outpw(0x3CE, 0x08 | (0x80 >> (x & 0x07)) << 8);

    for(y = 0; y < dy; y++) {
        _ = *ptr;
        *ptr = _;
        ptr += 80;
    };

    // cleanup
    outpw(0x3CE, 0x00);
    outpw(0x3CE, 0x01);
    
    //outpw(0x3C4, 0x0F02);
    outpw(0x3CE, 0xFF08);
}

void box(int x1, int y1, int x2, int y2, unsigned char colour) {
    hline(x1, x2, y1, colour);
    hline(x1, x2, y2, colour);
    vline(x1, y1, y2, colour);
    vline(x2, y1, y2, colour);
}

void box_filled(int x1, int y1, int x2, int y2, unsigned char colour) {
    int y;
    for(y = y1; y <= y2; y++) {
        hline(x1, x2, y, colour);
    }
}

void box_clipped(int x1, int y1, int x2, int y2, unsigned char colour) {
    int y;

    if(x1 <= 120) x1 = 121;
    if(x2 >= 464) x2 = 463;
    if(y1 <= 60) y1 = 61;
    if(y2 >= 290) y2 = 289;

    for(y = y1; y <= y2; y++) {
        hline(x1, x2, y, colour);
    }
}

void put_with_function(int x, int y, int function, const unsigned char __far *src) {
    unsigned int w_bits, h, row_size, w_bytes, num_screen_bytes;
    const unsigned char __far *ptr;
    unsigned char lmask, rmask;
    int p, row, middle_bytes, i;
    int shift, inv_shift;
    volatile register unsigned char _; // for reading data into latches

    // precalc needed values
    w_bits = *(unsigned int __far *)&src[0];
    h = *(unsigned int __far *)&src[2];
    shift = x % 8;
    inv_shift = 8 - shift;
    w_bytes = (w_bits + 7) / 8;
    row_size = w_bytes * 4;
    ptr = src + 4;
    num_screen_bytes = (shift + w_bits + 7) / 8;
    middle_bytes = num_screen_bytes - 2;

    lmask = 0xFF >> shift;
    rmask = 0xFF << (8 - ((x + w_bits) % 8));

    // Write mode 0
    outpw(0x3CE, 0x0005); 

    // Set function
    outpw(0x3CE, function); 

    // bit mask register
    outp(0x3CE, 0x0008);

    for (p = 0; p < 4; p++) {
        unsigned char __far *plane_vga_start = &vga[(y * 80) + (x / 8)];
        const unsigned char __far *plane_src_start = ptr + (p * w_bytes);
        
        outpw(0x3C4, 0x02 | (1 << p) << 8);

        // always assume less happy path - need to handle all the weird edge cases
        for(row = 0; row < h; row++) {
            const register unsigned char __far *src_ptr = plane_src_start;
            register unsigned char __far *dst_ptr = plane_vga_start;
            register unsigned char current_byte, prev_bits;

            // left edge
            outp(0x3CF, lmask); // set the mask bits for the left edge
            current_byte = *src_ptr++;
            _ = *dst_ptr; // need to latch so EGA has the existing value in place
            *dst_ptr++ = (current_byte >> shift);

            // If we don't consume all the bits we need to carry them to the next byte
            prev_bits = current_byte << inv_shift;

            // middle
            if (middle_bytes > 0) {
                outp(0x3CF, 0xFF);

                for (i = 0; i < middle_bytes; i++) {
                    current_byte = *src_ptr++;

                    _ = *dst_ptr; // need to latch in middle for this variant

                    // use previous unused bits + part of current byte
                    *dst_ptr++ = prev_bits | (current_byte >> shift);

                    // carry unused bits
                    prev_bits = current_byte << inv_shift;
                }
            }

            // right edge
            if (num_screen_bytes > 1) {
                outp(0x3CF, rmask);

                current_byte = *src_ptr;

                _ = *dst_ptr; // again we need to latch, to keep existing values
                *dst_ptr = prev_bits | (current_byte >> shift);
            }

            // Move to next row
            plane_vga_start += 80;
            plane_src_start += row_size;
        }
    }
    
    // reset to default state
    outpw(0x3CE, 0x0003);
    outpw(0x3CE, 0xFF08);
    outpw(0x3C4, 0x0F02);
}

void put_and(int x, int y, const unsigned char __far *src) {
    put_with_function(x, y, 0x0803, src);
}

void put_xor(int x, int y, const unsigned char __far *src) {
    put_with_function(x, y, 0x1803, src);
}

void put(int x, int y, const unsigned char __far *src) {
    unsigned int w_bits, h, row_size, w_bytes, num_screen_bytes;
    const unsigned char __far *ptr;
    unsigned char lmask, rmask;
    int p, row, middle_bytes, i;
    int shift, inv_shift;
    volatile register unsigned char _; // for reading data into latches

    // precalc needed values
    w_bits = *(unsigned int __far *)&src[0];
    h = *(unsigned int __far *)&src[2];
    shift = x % 8;
    inv_shift = 8 - shift;
    w_bytes = (w_bits + 7) / 8;
    row_size = w_bytes * 4;
    ptr = src + 4;
    num_screen_bytes = (shift + w_bits + 7) / 8;
    middle_bytes = num_screen_bytes - 2;

    lmask = 0xFF >> shift;
    rmask = 0xFF << (8 - ((x + w_bits) % 8));

    // Write mode 0
    outpw(0x3CE, 0x0005); 

    // bit mask register
    outp(0x3CE, 0x0008);

    for (p = 0; p < 4; p++) {
        unsigned char __far *plane_vga_start = &vga[(y * 80) + (x / 8)];
        const unsigned char __far *plane_src_start = ptr + (p * w_bytes);
        
        outpw(0x3C4, 0x02 | (1 << p) << 8);

        // fast output of byte-aligned sprite
        if (shift == 0) {
            outp(0x3CF, 0xFF);
            for (row = 0; row < h; row++) {
                _fmemcpy(plane_vga_start, plane_src_start, w_bytes);
                plane_vga_start += 80;
                plane_src_start += row_size;
            }
        } else {
            // less happy path - need to handle all the weird edge cases
            for(row = 0; row < h; row++) {
                const register unsigned char __far *src_ptr = plane_src_start;
                register unsigned char __far *dst_ptr = plane_vga_start;
                register unsigned char current_byte, prev_bits;

                // left edge
                outp(0x3CF, lmask); // set the mask bits for the left edge
                current_byte = *src_ptr++;
                _ = *dst_ptr; // need to latch so EGA has the existing value in place
                *dst_ptr++ = (current_byte >> shift);

                // If we don't consume all the bits we need to carry them to the next byte
                prev_bits = current_byte << inv_shift;

                // middle
                if (middle_bytes > 0) {
                    outp(0x3CF, 0xFF);

                    for (i = 0; i < middle_bytes; i++) {
                        current_byte = *src_ptr++;
                        // use previous unused bits + part of current byte
                        *dst_ptr++ = prev_bits | (current_byte >> shift);

                        // carry unused bits
                        prev_bits = current_byte << inv_shift;
                    }
                }

                // right edge
                if (num_screen_bytes > 1) {
                    outp(0x3CF, rmask);

                    current_byte = *src_ptr;
                    _ = *dst_ptr; // again we need to latch, to keep existing values
                    *dst_ptr = prev_bits | (current_byte >> shift);
                }

                // Move to next row
                plane_vga_start += 80;
                plane_src_start += row_size;
            }
        }
    }
    
    // reset to default state
    outp(0x3CF, 0x00FF);
    outpw(0x3C4, 0x0F02);
}

void put_clipped(int x, int y, const unsigned char __far *src) {
    unsigned int w_bits, h, row_size, w_bytes, num_screen_bytes;
    const unsigned char __far *ptr;
    unsigned char lmask, rmask;
    int p, row, middle_bytes, i;
    int shift, inv_shift;
    int skip = 0, skip_middle = 0;
    int skip_end = 0;
    volatile unsigned char _; // for reading data into latches

    // precalc needed values
    w_bits = *(unsigned int __far *)&src[0];
    h = *(unsigned int __far *)&src[2];
    shift = x % 8;
    inv_shift = 8 - shift;
    w_bytes = (w_bits + 7) / 8;
    row_size = w_bytes * 4;
    ptr = src + 4;
    num_screen_bytes = (shift + w_bits + 7) / 8;
    middle_bytes = num_screen_bytes - 2;

    lmask = 0xFF >> shift;
    rmask = 0xFF << (8 - ((x + w_bits) % 8));
    if ((x + w_bits) % 8 == 0) rmask = 0xFF;

    if(x < 120) {
        skip = (127 - x) / 8;
        if(skip > 1) {
            skip_middle = skip - 1;
            middle_bytes -= skip_middle;
        }

        // nothing horizontal to draw
        if(skip >= w_bytes) return;
    }

    if( x + w_bits > 464) {
        skip_end = (x+w_bits+7-464)/8;
        if(skip_end > 1) {
            middle_bytes -= skip_end - 1;
        }
    }

    // Write mode 0
    outpw(0x3CE, 0x0005); 

    // bit mask register
    outp(0x3CE, 0x0008);

    for (p = 0; p < 4; p++) {
        unsigned char __far *plane_vga_start = &vga[(y * 80) + (x / 8)];
        const unsigned char __far *plane_src_start = ptr + (p * w_bytes);
        
        outpw(0x3C4, 0x02 | (1 << p) << 8);

        // fast output of byte-aligned sprites
        if (shift == 0) {
            outp(0x3CF, 0xFF);
            for (row = 0; row < h; row++) {
                if(row + y <= 60 || row + y >= 290) {
                    plane_vga_start += 80;
                    plane_src_start += row_size;
                    continue;
                }

                _fmemcpy(plane_vga_start+skip, plane_src_start+skip, w_bytes-(skip+skip_end));
                plane_vga_start += 80;
                plane_src_start += row_size;
            }
        } else {
            for (row = 0; row < h; row++) {
                const register unsigned char __far *src_ptr = plane_src_start;
                register unsigned char __far *dst_ptr = plane_vga_start;
                register unsigned char current_byte, prev_bits;

                if(row + y <= 60 || row + y >= 290) {
                    plane_vga_start += 80;
                    plane_src_start += row_size;
                    continue;
                }

                if(skip == 0) {
                    // left edge
                    outp(0x3CF, lmask);
                    current_byte = *src_ptr++;
                    _ = *dst_ptr; 
                    *dst_ptr++ = (current_byte >> shift);
                } else {
                    current_byte = *(src_ptr + (skip - 1));
                    dst_ptr += skip;
                    src_ptr += skip;
                }

                prev_bits = current_byte << inv_shift;
                
                // middle
                if (middle_bytes > 0) {
                    outp(0x3CF, 0xFF);

                    for (i = 0; i < middle_bytes; i++) {
                        current_byte = *src_ptr++;
                        *dst_ptr++ = prev_bits | (current_byte >> shift);
                        prev_bits = current_byte << inv_shift;
                    }
                }

                // right edge
                if (num_screen_bytes > 1 && skip_end == 0) {
                    outp(0x3CF, rmask);
                    current_byte = *src_ptr;

                    _ = *dst_ptr;
                    *dst_ptr = prev_bits | (current_byte >> shift);
                }

                plane_vga_start += 80;
                plane_src_start += row_size;
            }
        }
    }
    
    outp(0x3CF, 0x00FF);
    outpw(0x3C4, 0x0F02);
}

char inkey() {
    int ch;

    if(!kbhit()) {
        return 0;
    }

    ch = getch();

    if(ch == 0 || ch == 0xE0) {
        ch = getch();

        // convert arrow keys to WASD
        switch(ch) {
            case 'H':
                return 'W';
            case 'P':
                return 'S';
            case 'K':
                return 'A';
            case 'M':
                return 'D';
            default:
                return 0;
        }
    } 

    return (char)ch;
}

void get_input(char *buf) {
    int i = 0;
    int ch;

    while (1) {
        ch = getch();

        // return is the end of input - null terminate and return
        if (ch == '\r') {
            buf[i] = '\0';
            return;
        } 
        // backspace deletes the last input character
        else if (ch == '\b') {
            if (i > 0) {
                i--;

                print_char('\b');
                print_char(' ');
                print_char('\b');
            }
        } 
        // skip any extended keys
        else if (ch == 0 || ch == 0xE0) {
            getch();
        }
        else if (ch >= 32 && ch <= 126) {
            if (i < 79) {
                buf[i++] = (char)ch;
                print_char((char)ch);
            }
        }
    }
}

float get_timer() {
    struct dostime_t t;
    _dos_gettime(&t);
    return (t.hour * 3600.0f) + (t.minute * 60.0f) + t.second + (t.hsecond / 100.0f);
}
