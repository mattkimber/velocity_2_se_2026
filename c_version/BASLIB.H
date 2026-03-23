#ifndef BASLIB
#define BASLIB

void screen9(void);
void screen0(void);
void set_visual_page(int);
void pcopy();

void cls(void);
void cls_page(int);

void locate(unsigned char, unsigned char);
void print_char(char);
void colour(unsigned char);
void print(const char *, ...);

void bload(const char *, unsigned char __far *);
void put(int, int, const unsigned char __far *);
void put_and(int, int, const unsigned char __far *);
void put_xor(int, int, const unsigned char __far *);


void put_clipped(int, int, const unsigned char __far *);
void box_clipped(int, int, int, int, unsigned char);

void pset(int, int, unsigned char);
unsigned char get_point(int, int);

void hline(int, int, int, unsigned char);
void vline(int, int, int, unsigned char);

void box(int, int, int, int, unsigned char);
void box_filled(int, int, int, int, unsigned char);

unsigned char __far *get_bios_font();

char inkey();
void get_input(char *);
float get_timer();

#endif
