#include <conio.h>
#include <ctype.h>
#include <malloc.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#include "baslib.h"

#define TRACK_TILE_SIZE 1952

const float SCALE_FACTOR = 5.0;
const int BORDER_COLOUR = 0;
const float PI = 3.14159265355;

const char KEY_ACTION_QUIT = 1;
const char KEY_ACTION_UP = 2;
const char KEY_ACTION_DOWN = 3;
const char KEY_ACTION_LEFT = 4;
const char KEY_ACTION_RIGHT = 5;

static int no_of_tracks;

static int cx, cy, cz;

static unsigned char __far spr_num_time[700];

static unsigned char __far spr_num_seconds[1200];
static unsigned char __far spr_num_speed[1200];
static unsigned char __far spr_num_damage[1200];

static unsigned char __far spr_compass_n[700];
static unsigned char __far spr_compass_nw[700];
static unsigned char __far spr_compass_ne[700];
static unsigned char __far spr_compass_e[700];
static unsigned char __far spr_compass_w[700];
static unsigned char __far spr_compass_s[700];
static unsigned char __far spr_compass_sw[700];
static unsigned char __far spr_compass_se[700];

static unsigned char __far spr_num_1[400];
static unsigned char __far spr_num_2[400];
static unsigned char __far spr_num_3[400];
static unsigned char __far spr_num_4[400];
static unsigned char __far spr_num_5[400];
static unsigned char __far spr_num_6[400];
static unsigned char __far spr_num_7[400];
static unsigned char __far spr_num_8[400];
static unsigned char __far spr_num_9[400];
static unsigned char __far spr_num_0[400];
static unsigned char __far spr_num_pc[400];
static unsigned char __far spr_num_fs[400];

static unsigned char __far spr_car_0[400];
static unsigned char __far spr_car_45[400];
static unsigned char __far spr_car_90[400];
static unsigned char __far spr_car_135[400];
static unsigned char __far spr_car_180[400];
static unsigned char __far spr_car_225[400];
static unsigned char __far spr_car_270[400];
static unsigned char __far spr_car_315[400];

static unsigned char __far spr_car_temp[441];

static unsigned char __far spr_mask_0[400];
static unsigned char __far spr_mask_45[400];
static unsigned char __far spr_mask_90[400];
static unsigned char __far spr_mask_135[400];
static unsigned char __far spr_mask_180[400];
static unsigned char __far spr_mask_225[400];
static unsigned char __far spr_mask_270[400];
static unsigned char __far spr_mask_315[400];

static unsigned char __far spr_tile[TRACK_TILE_SIZE];
static unsigned char far *spr_tile_map[59];

static int car_colour;

static float a, b, c;
static int d;
static float e;

static int i, j;

static int checkpoints[11][3];

static int start[2];
static int finish[2];

static int track_data[81][81];

static float fps;
static float time_taken;
static float start_time;
static float damage;

static int temp;
static char temp_string[80];

static double tc;

static int x, y, x2, y2;
static int x_accel, y_accel;
static float speed;
static int angle;
static int crash;
static int car;
static int invincible;
static int bounce;
static float turn_decay;
static int previous_angle;
static double skid_check;
static float skid_x, skid_y;

static char car_name[80];
static char car_file[80];

static int stored_x, stored_y;

static float skid_threshold;
static int skid_size, skid_decay;
static int max_speed;
static int grass_speed;
static float grass_damage;
static float flood_damage;
static float building_damage;
static float mud_damage;
static float repair_speed;
static float acceleration;
static float braking;

static int family, model;
static char family_name[80];
static char player_name[80];

static char track_file_name[80];
static char track_name[80];

static int in_progress;

static int sprite_jump;
static int jump_decay;

static float old_pc_speed_max, old_pc_speed_max_dam, old_damage;


void load_track_tiles() {
    char buf[80];

    locate(16, 10);

    for(i = 0; i < 59; i++) {
        print(".");
        spr_tile_map[i] = _fmalloc(TRACK_TILE_SIZE);

        sprintf(buf, "TILES2/Track_%d.TL", i+1);
        bload(buf, spr_tile_map[i]);
    }
}



void ct(const char * text, int row) {
    locate(row, 40 - strlen(text) / 2);
    print(text);
}

int get_no_of_tracks() {
    int result = 0;
    FILE *file;
    char line[80];

    file = fopen("TRACKS/Tracks.txt", "r");
    while(fgets(line, sizeof(line), file)) {
        if(line[0] != ' ' && line[0] != '\n' && line[0] != 0) {
            result++;
        }
    }

    return result;
}

void set_family_name() {
    switch(family) {
        case 1:
            strcpy(family_name, "Sports car");
        break;
        case 2:
            strcpy(family_name, "Super car");
        break;
        case 3:
            strcpy(family_name, "Saloon car");
        break;
        case 4:
            strcpy(family_name, "Small truck");
        break;
        case 5:
            strcpy(family_name, "Large truck");
        break;
        case 6:
            strcpy(family_name, "Jeep/pickup");
        break;
    }
}

void set_car_data() {
    car_colour = 5;

    switch(car) {
        case 11:
            strcpy(car_name, "M5");
            max_speed = 30;
            grass_speed = 15;
            grass_damage = .15;
            flood_damage = .3;
            mud_damage = .01;
            building_damage = 15;
            repair_speed = .5;
            acceleration = 2;
            braking = 2.5;
            skid_threshold = 13;
            skid_size = 3;
            skid_decay = 2;
            strcpy(car_file, "Sal");
            car_colour = 4;
        break;

        case 12:
            strcpy(car_name, "Virage");
            max_speed = 33;
            grass_speed = 12;
            grass_damage = .19;
            flood_damage = .39;
            mud_damage = .02;
            building_damage = 19;
            repair_speed = .3;
            acceleration = 3;
            braking = 3.4;
            skid_threshold = 17;
            skid_size = 2.5;
            skid_decay = 2;
            strcpy(car_file, "Sal");
            car_colour = 7;
        break;

        case 13:
            strcpy(car_name, "Capri 3.0S");
            max_speed = 26;
            grass_speed = 22;
            grass_damage = .11;
            flood_damage = .2;
            mud_damage = .01;
            building_damage = 13;
            repair_speed = 2;
            acceleration = 1.6;
            braking = 1.1;
            skid_threshold = 11;
            skid_size = 3.6;
            skid_decay = 1.7;
            strcpy(car_file, "Sal");
            car_colour = 2;
        break;

        case 14:
            strcpy(car_name, "XJS");
            max_speed = 29;
            grass_speed = 13;
            grass_damage = .2;
            flood_damage = .5;
            mud_damage = .04;
            building_damage = 23;
            repair_speed = .3;
            acceleration = 1.8;
            braking = 1.6;
            skid_threshold = 22;
            skid_size = 1;
            skid_decay = 2.7;
            strcpy(car_file, "Sal");
            car_colour = 1;
        break;

        case 15:
            strcpy(car_name, "Charger SE");
            max_speed = 34;
            grass_speed = 24;
            grass_damage = .11;
            flood_damage = .2;
            mud_damage = .01;
            building_damage = 13;
            repair_speed = .4;
            acceleration = 4;
            braking = 1.6;
            skid_threshold = 10;
            skid_size = 4;
            skid_decay = 1.6;
            strcpy(car_file, "Sal");
            car_colour = 6;
        break;

        case 16:
            strcpy(car_name, "Cosworth");
            max_speed = 29;
            grass_speed = 27;
            grass_damage = .09;
            flood_damage = .19;
            mud_damage = .01;
            building_damage = 14;
            repair_speed = .6;
            acceleration = 5;
            braking = 1.7;
            skid_threshold = 12;
            skid_size = 5;
            skid_decay = 2;
            strcpy(car_file, "Sal");
            car_colour = 7;
        break;

        case 21:
            strcpy(car_name, "Diablo");
            max_speed = 41;
            grass_speed = 13;
            grass_damage = .35;
            flood_damage = .8;
            mud_damage = .05;
            building_damage = 35;
            repair_speed = .2;
            acceleration = 3;
            braking = 4;

            skid_threshold = 22;
            skid_size = 2;
            skid_decay = 4;
            strcpy(car_file, "Sup");
            car_colour = 6;
        break;

        case 22:
            strcpy(car_name, "F1");
            max_speed = 46;
            grass_speed = 10;
            grass_damage = .55;
            flood_damage = 1.9;
            mud_damage = .09;
            building_damage = 29;
            repair_speed = .1;
            acceleration = 4.2;
            braking = 5;

            skid_threshold = 28;
            skid_size = 3;
            skid_decay = 5;
            strcpy(car_file, "Sup");
            car_colour = 1;
        break;

        case 23:
            strcpy(car_name, "959");
            max_speed = 39;
            grass_speed = 28;
            grass_damage = .23;
            flood_damage = .7;
            mud_damage = .03;
            building_damage = 35;
            repair_speed = .05;
            acceleration = 2.9;
            braking = 3.8;

            skid_threshold = 34;
            skid_size = 1;
            skid_decay = 6;
            strcpy(car_file, "Sup");
            car_colour = 7;
        break;

        case 24:
            strcpy(car_name, "911 Turbo");
            max_speed = 35;
            grass_speed = 34;
            grass_damage = .06;
            flood_damage = .2;
            mud_damage = .01;
            building_damage = 28;
            repair_speed = .4;
            acceleration = 2.5;
            braking = 3;

            skid_threshold = 19;
            skid_size = 3;
            skid_decay = 3;
            strcpy(car_file, "Sup");
            car_colour = 4;
        break;

        case 25:
            strcpy(car_name, "XJ220");
            max_speed = 43;
            grass_speed = 11;
            grass_damage = .55;
            flood_damage = 1.3;
            mud_damage = .09;
            building_damage = 45;
            repair_speed = .1;
            acceleration = 4.2;
            braking = 5;

            skid_threshold = 32;
            skid_size = 2;
            skid_decay = 8;
            strcpy(car_file, "Sup");
            car_colour = 7;
        break;

        case 26:
            strcpy(car_name, "512TR");
            max_speed = 38;
            grass_speed = 10;
            grass_damage = .65;
            flood_damage = 1.9;
            mud_damage = .1;
            building_damage = 55;
            repair_speed = .2;
            acceleration = 5;
            braking = 3;

            skid_threshold = 30;
            skid_size = 1.5;
            skid_decay = 7;
            strcpy(car_file, "Sup");
            car_colour = 4;
        break;

        case 31:
            strcpy(car_name, "Senator");
            max_speed = 27;
            grass_speed = 17;
            grass_damage = .12;
            flood_damage = .25;
            mud_damage = .01;
            building_damage = 14;
            repair_speed = 1;
            acceleration = 1.3;
            braking = 1.6;

            skid_threshold = 15;
            skid_size = 4;
            skid_decay = 1.5;
            strcpy(car_file, "Sal");
            car_colour = 1;
        break;

        case 32:
            strcpy(car_name, "Granada");
            max_speed = 25;
            grass_speed = 24;
            grass_damage = .06;
            flood_damage = .18;
            mud_damage = .005;
            building_damage = 11;
            repair_speed = 2;
            acceleration = 1.4;
            braking = .9;

            skid_threshold = 13;
            skid_size = 5;
            skid_decay = 1.54;
            strcpy(car_file, "Sal");
            car_colour = 2;
        break;

        case 33:
            strcpy(car_name, "Belvedere GTX440");
            max_speed = 29;
            grass_speed = 18;
            grass_damage = .11;
            flood_damage = .21;
            mud_damage = .01;
            building_damage = 12;
            repair_speed = .6;
            acceleration = 2;
            braking = .7;

            skid_threshold = 11;
            skid_size = 6;
            skid_decay = 1.6;
            strcpy(car_file, "Sal");
            car_colour = 7;
        break;

        case 34:
            strcpy(car_name, "Silver Ghost");
            max_speed = 24;
            grass_speed = 22;
            grass_damage = .09;
            flood_damage = .17;
            mud_damage = .01;
            building_damage = 9;
            repair_speed = .5;
            acceleration = 1.2;
            braking = 1.6;

            skid_threshold = 14;
            skid_size = 4;
            skid_decay = 1.2;
            strcpy(car_file, "Sal");
            car_colour = 4;
        break;

        case 35:
            strcpy(car_name, "Omega");
            max_speed = 26;
            grass_speed = 16;
            grass_damage = .14;
            flood_damage = .27;
            mud_damage = .011;
            building_damage = 13;
            repair_speed = .9;
            acceleration = 1.4;
            braking = 2.2;

            skid_threshold = 16;
            skid_size = 3;
            skid_decay = 1.6;
            strcpy(car_file, "Sal");
            car_colour = 6;
        break;

        case 36:
            strcpy(car_name, "XJ6");
            max_speed = 28;
            grass_speed = 15;
            grass_damage = .19;
            flood_damage = .3;
            mud_damage = .025;
            building_damage = 19;
            repair_speed = .7;
            acceleration = 1.3;
            braking = 1.8;

            skid_threshold = 18;
            skid_size = 2;
            skid_decay = 1.3;
            strcpy(car_file, "Sal");
            car_colour = 1;
        break;

        case 41:
            strcpy(car_name, "Cargo");
            max_speed = 19;
            grass_speed = 16;
            grass_damage = .05;
            flood_damage = .14;
            mud_damage = .001;
            building_damage = 9;
            repair_speed = .2;
            acceleration = .7;
            braking = .8;

            skid_threshold = 6;
            skid_size = 2;
            skid_decay = 1.2;
            strcpy(car_file, "Trk");
            car_colour = 7;
        break;

        case 42:
            strcpy(car_name, "D.A.F");
            max_speed = 18;
            grass_speed = 17;
            grass_damage = .04;
            flood_damage = .13;
            mud_damage = .001;
            building_damage = 8;
            repair_speed = .23;
            acceleration = .65;
            braking = .7;

            skid_threshold = 6;
            skid_size = 2;
            skid_decay = 1.3;
            strcpy(car_file, "Trk");
            car_colour = 4;
        break;

        case 43:
            strcpy(car_name, "M.A.N");
            max_speed = 21;
            grass_speed = 17;
            grass_damage = .07;
            flood_damage = .18;
            mud_damage = .003;
            building_damage = 10;
            repair_speed = .19;
            acceleration = .9;
            braking = .9;

            skid_threshold = 8;
            skid_size = 2;
            skid_decay = 1.5;
            strcpy(car_file, "Trk");
            car_colour = 5;
        break;

        case 44:
            strcpy(car_name, "Renault");
            max_speed = 20;
            grass_speed = 12;
            grass_damage = .1;
            flood_damage = .19;
            mud_damage = .004;
            building_damage = 15;
            repair_speed = .1;
            acceleration = 1;
            braking = 1.1;

            skid_threshold = 10;
            skid_size = 3;
            skid_decay = 1.7;
            strcpy(car_file, "Trk");
            car_colour = 1;
        break;

        case 45:
            strcpy(car_name, "Foden");
            max_speed = 18;
            grass_speed = 18;
            grass_damage = .02;
            flood_damage = .11;
            mud_damage = .001;
            building_damage = 6;
            repair_speed = .6;
            acceleration = .5;
            braking = .1;

            skid_threshold = 6;
            skid_size = 2;
            skid_decay = 1.1;
            strcpy(car_file, "Trk");
            car_colour = 6;
        break;

        case 46:
            strcpy(car_name, "AEC");
            max_speed = 19;
            grass_speed = 19;
            grass_damage = .03;
            flood_damage = .14;
            mud_damage = .002;
            building_damage = 7;
            repair_speed = .7;
            acceleration = .8;
            braking = .2;

            skid_threshold = 6;
            skid_size = 1.9;
            skid_decay = 1.15;
            strcpy(car_file, "Trk");
            car_colour = 1;
        break;

        case 51:
            strcpy(car_name, "Kenworth");
            max_speed = 17;
            grass_speed = 16;
            grass_damage = 0;
            flood_damage = 0;
            mud_damage = 0;
            building_damage = 7;
            repair_speed = .05;
            acceleration = .4;
            braking = .5;

            skid_threshold = 5;
            skid_size = 1;
            skid_decay = 1.1;
            strcpy(car_file, "Trk");
            car_colour = 7;
        break;

        case 52:
            strcpy(car_name, "Peterbilt");
            max_speed = 19;
            grass_speed = 17;
            grass_damage = 0;
            flood_damage = 0;
            mud_damage = 0;
            building_damage = 8;
            repair_speed = .08;
            acceleration = .8;
            braking = .6;

            skid_threshold = 6;
            skid_size = 1;
            skid_decay = 1.2;
            strcpy(car_file, "Trk");
            car_colour = 1;
        break;

        case 53:
            strcpy(car_name, "GMC");
            max_speed = 17;
            grass_speed = 15;
            grass_damage = 0;
            flood_damage = 0;
            mud_damage = 0;
            building_damage = 5;
            repair_speed = .07;
            acceleration = .8;
            braking = .3;

            skid_threshold = 4;
            skid_size = 1.3;
            skid_decay = 1.2;
            strcpy(car_file, "Trk");
            car_colour = 6;
        break;

        case 54:
            strcpy(car_name, "Volvo");
            max_speed = 18;
            grass_speed = 14;
            grass_damage = 0;
            flood_damage = 0;
            mud_damage = 0;
            building_damage = 3;
            repair_speed = .11;
            acceleration = .3;
            braking = .2;

            skid_threshold = 3;
            skid_size = 1.4;
            skid_decay = 1.13;
            strcpy(car_file, "Trk");
            car_colour = 4;
        break;

        case 55:
            strcpy(car_name, "Scania");
            max_speed = 20;
            grass_speed = 15;
            grass_damage = 0;
            flood_damage = 0;
            mud_damage = 0;
            building_damage = 9;
            repair_speed = .03;
            acceleration = .7;
            braking = .14;

            skid_threshold = 6;
            skid_size = 1;
            skid_decay = 1.16;
            strcpy(car_file, "Trk");
            car_colour = 7;
        break;

        case 56:
            strcpy(car_name, "Ford");
            max_speed = 21;
            grass_speed = 14;
            grass_damage = 0;
            flood_damage = 0;
            mud_damage = 0;
            building_damage = 11;
            repair_speed = .04;
            acceleration = .9;
            braking = .11;

            skid_threshold = 7;
            skid_size = 1.1;
            skid_decay = 1.18;
            strcpy(car_file, "Trk");
            car_colour = 1;
        break;

        case 61:
            strcpy(car_name, "Silverado");
            max_speed = 24;
            grass_speed = 22;
            grass_damage = 0;
            flood_damage = .08;
            mud_damage = 0;
            building_damage = 16;
            repair_speed = .3;
            acceleration = 1.2;
            braking = 1.8;

            skid_threshold = 10;
            skid_size = 3;
            skid_decay = 1.4;
            car_colour = 7;

            strcpy(car_file, "Pup");
        break;

        case 62:
            strcpy(car_name, "Hilux");
            max_speed = 23;
            grass_speed = 21;
            grass_damage = 0;
            flood_damage = .09;
            mud_damage = 0;
            building_damage = 18;
            repair_speed = .4;
            acceleration = 1;
            braking = 2.1;

            skid_threshold = 12;
            skid_size = 3;
            skid_decay = 1.7;
            car_colour = 6;

            strcpy(car_file, "Pup");
        break;

        case 63:
            strcpy(car_name, "Grand Cherokee");
            max_speed = 25;
            grass_speed = 24;
            grass_damage = 0;
            flood_damage = .09;
            mud_damage = 0;
            building_damage = 19;
            repair_speed = .4;
            acceleration = 1.4;
            braking = 2.1;

            skid_threshold = 11;
            skid_size = 3;
            skid_decay = 1.6;
            strcpy(car_file, "Pup");
            car_colour = 1;
        break;

        case 64:
            strcpy(car_name, "B2000");
            max_speed = 21;
            grass_speed = 21;
            grass_damage = 0;
            flood_damage = .12;
            mud_damage = 0;
            building_damage = 21;
            repair_speed = 1.5;
            acceleration = 1.6;
            braking = 2.4;

            skid_threshold = 13;
            skid_size = 2.6;
            skid_decay = 1.6;
            strcpy(car_file, "Pup");
            car_colour = 2;
        break;

        case 65:
            strcpy(car_name, "'Flareside Chevy'");
            max_speed = 25;
            grass_speed = 21;
            grass_damage = 0;
            flood_damage = .13;
            mud_damage = 0;
            building_damage = 26;
            repair_speed = .25;
            acceleration = 2;
            braking = 1.6;

            skid_threshold = 13;
            skid_size = 4;
            skid_decay = 2;
            strcpy(car_file, "Pup");
            car_colour = 4;
        break;

        case 66:
            strcpy(car_name, "P100");
            max_speed = 25;
            grass_speed = 25;
            grass_damage = 0;
            flood_damage = .18;
            mud_damage = 0;
            building_damage = 19;
            repair_speed = 1.4;
            acceleration = 1.9;
            braking = .9;

            skid_threshold = 15;
            skid_size = 3;
            skid_decay = 2;
            strcpy(car_file, "Pup");
            car_colour = 5;
        break;
    }
}

void load_front_end_sprites() {
    bload("FRONTEND/TIME.FE", spr_num_time);
    bload("FRONTEND/SECONDS.FE", spr_num_seconds);

    bload("FRONTEND/NUM_1.FE", spr_num_1);
    bload("FRONTEND/NUM_2.FE", spr_num_2);
    bload("FRONTEND/NUM_3.FE", spr_num_3);
    bload("FRONTEND/NUM_4.FE", spr_num_4);
    bload("FRONTEND/NUM_5.FE", spr_num_5);
    bload("FRONTEND/NUM_6.FE", spr_num_6);
    bload("FRONTEND/NUM_7.FE", spr_num_7);
    bload("FRONTEND/NUM_8.FE", spr_num_8);
    bload("FRONTEND/NUM_9.FE", spr_num_9);
    bload("FRONTEND/NUM_0.FE", spr_num_0);
    bload("FRONTEND/NUM_FS.FE", spr_num_fs);
    bload("FRONTEND/NUM_PC.FE", spr_num_pc);

    bload("FRONTEND/SPEED.FE", spr_num_speed);
    bload("FRONTEND/DAMAGE.FE", spr_num_damage);

    bload("FRONTEND/COMP_N.FE", spr_compass_n);
    bload("FRONTEND/COMP_E.FE", spr_compass_e);
    bload("FRONTEND/COMP_S.FE", spr_compass_s);
    bload("FRONTEND/COMP_W.FE", spr_compass_w);
    bload("FRONTEND/COMP_NE.FE", spr_compass_ne);
    bload("FRONTEND/COMP_SE.FE", spr_compass_se);
    bload("FRONTEND/COMP_NW.FE", spr_compass_nw);
    bload("FRONTEND/COMP_SW.FE", spr_compass_sw);
}

void set_defaults() {
    srand((unsigned int)time(NULL));

    strcpy(player_name, "Player 1");
    strcpy(track_file_name, "Track1");
    car = 11;
    family = 1;
    model = 1;
    time_taken = 999.99;
    in_progress = 0;

    set_car_data();
    set_family_name();

    sprite_jump = 0;
}



void print_menu_options() {
    locate(1, 1);
    colour(15);
    print("VELOCITY   Special Edition");
    locate(1, 10);
    colour(14);
    print("2");
    locate(2, 1);
    colour(7);
    print("==========================");
    colour(11);
    locate(4, 1);
    print("N. ");
    colour(15);
    print("Player name (%s)       \n", player_name);
    
    colour(11);
    print("F. ");
    colour(15);
    print("Car family\n");
    colour(11);

    print("C. ");
    colour(15);
    print("Car type\n");
    colour(11);
    print("T. ");
    colour(15);
    print("Change Track\n\n");
    
    colour(11);
    print("G. ");
    colour(15);
    print("Go!\n\n");

    colour(11);
    print("Q. ");
    colour(15);
    print("Quit");

}

void print_spaces(int n) {
    int i;

    for(i = 0; i < n; i++) {
        print_char(' ');
    }
}

void print_menu_details() {
    int i, j;
    colour(15);
    locate(4, 40);
    print("Car Details");

    locate(6, 40);
    colour(10);
    print(family_name);
    colour(7);
    print(" / ");
    colour(14);
    print(car_name);

    print_spaces(20 - strlen(car_name));

    colour(7);
    locate(7, 40);
    print("Maximum Speed: %.0f     ", max_speed * SCALE_FACTOR);
    locate(8, 40);
    print("Acceleration: %.1f     ", acceleration);
    locate(9, 40);
    print("Average damage: %.2f", (grass_damage + flood_damage + mud_damage + building_damage) / 4);

    colour(15);
    locate(12, 40);
    print("Track Details");
    locate(13, 40);
    colour(9);
    print(track_name);

    print_spaces(40 - strlen(track_name));

}

void load_track_small() {
    FILE *file;
    char path[128];
    int x1 = 315, y1 = 200;
    int i, j;

    sprintf(path, "TRACKS/%s.NFO", track_file_name);
    file = fopen(path, "r");
    if (file) {
        fgets(track_name, 80, file);

        for(i = 0; i < 80; i++) {
            if(track_name[i] == '\n') track_name[i] = 0;
        }
        
        for (i = 0; i <= 10; i++) {
            fscanf(file, "%d %d", &checkpoints[i][0], &checkpoints[i][1]);
        }
    
        fscanf(file, "%d %d", &start[0], &start[1]);
        fscanf(file, "%d %d", &finish[0], &finish[1]);
        
        fclose(file);
    }

    sprintf(path, "TRACKS/%s.MAP", track_file_name);
    file = fopen(path, "rb");
    if (file) {
        box_filled(x1, y1, x1+80, y1+80, 2);

        for (i = 0; i <= 80; i++) {
            for (j = 0; j <= 80; j++) {
                short val;

                if (fread(&val, sizeof(short), 1, file) == 1) {
                    int c = -1;

                    track_data[i][j] = val;

                    if ((val > 0 && val < 13) || (val > 16 && val < 22)) c = 0;
                    else if (val > 12 && val < 17) c = 10;
                    else if (val > 22 && val < 29) c = 7;
                    else if (val > 28 && val < 33) c = 4;
                    else if (val > 33 && val < 44) c = 1;
                    else if (val > 43 && val < 54) c = 6;
                    else if (val > 53 && val < 58) c = 0;
                    else if (val > 57 && val < 60) c = 5;

                    if(c != -1) {
                        pset(i + x1, j + y1, c);
                    }

                }
            }
        }
        fclose(file);
    }

    pset(start[0] + x1, start[1] + y1, 11);
    pset(finish[0] + x1, finish[1] + y1, 15);

    for (i = 0; i <= 10; i++) {
        if (checkpoints[i][0] > 0 && checkpoints[i][1] > 0) {
            pset(checkpoints[i][0] + x1, checkpoints[i][1] + y1, 3);
        }
    }
}

void random_track() {
    int i;
    int new = temp;
    FILE *file;

    // add 1 as we always skip the first line
    while (new == temp) {
        new = (rand() % (no_of_tracks-1)) + 1;
    }

    temp = new;

    file = fopen("TRACKS/TRACKS.TXT", "r");
    if (file) {
        for(i = 0; i <= temp; i++) {
            if (fgets(temp_string, 80, file) == NULL) break;
        }
        
        
        if(temp_string[0] != ' ' && temp_string[0] != '\n' && temp_string[0] != 0) {
            if (strlen(temp_string) > 8) {
                temp_string[8] = '\0';
            }

            for (i = (int)strlen(temp_string) - 1; a >= 0; a--) {
                if (isspace(temp_string[i])) {
                    temp_string[i] = '\0';
                } else {
                    break;
                }
            }

            strcpy(track_file_name, temp_string);
        } else {
            strcpy(track_file_name, "TRACK1");
        }
        
        fclose(file);
    }
}

void planar_to_chunky(unsigned char __far *src, unsigned char __far *dest) {
    int x, y, b, w, h, offset, mask;
    int w_bytes;
    unsigned char p0, p1, p2, p3;
    unsigned char bit;
    
    w = *(unsigned int __far *)&src[0];    
    h = *(unsigned int __far *)&src[2];

    w_bytes = (w + 7) / 8;

    for(y = 0; y < h; y++) {
        offset = (y * w_bytes * 4);

        for(x = 0; x < w_bytes; x++) {

            p0 = src[4 + offset + x];
            p1 = src[4 + offset + w_bytes + x];
            p2 = src[4 + offset + (w_bytes*2) + x];
            p3 = src[4 + offset + (w_bytes*3) + x];

            for(b = 0; b < 8; b++) {
                int mask = 0x80 >> b;

                dest[(y*w)+(x*8)+b] = 
                    ((p0 & mask) ? 1 : 0) |
                    ((p1 & mask) ? 2 : 0) |
                    ((p2 & mask) ? 4 : 0) |
                    ((p3 & mask) ? 8 : 0);
            }
        }
    }
}

void chunky_to_planar(unsigned char __far *src, int w, int h, unsigned char __far *dest) {
    int x, y, b;
    int w_bytes;
    int offset;
    int row_start, row_end;
    unsigned char mask, c;

    w_bytes = (w+7) >> 3;

    // write sprite header
    *(unsigned int __far *)&dest[0] = w;
    *(unsigned int __far *)&dest[2] = h;

    for (y = 0; y < h; y++)
    {
        offset = 4 + (y * w_bytes * 4);

        for (x = 0; x < w_bytes; x++)
        {
            unsigned char p0 = 0;
            unsigned char p1 = 0;
            unsigned char p2 = 0;
            unsigned char p3 = 0;

            int pixelsInThisByte = 8;
            if (x == w_bytes - 1 && w % 8 != 0)
                pixelsInThisByte = w % 8;

            for (b = 0; b < 8; b++)
            {
                if((x*8) + b >= w) break;

                c = src[(y * w) + (x * 8) + b];
                mask = (unsigned char)(0x80 >> b);

                if (c & 1) p0 |= mask;
                if (c & 2) p1 |= mask;
                if (c & 4) p2 |= mask;
                if (c & 8) p3 |= mask;
            }

            dest[offset + x] = p0;
            dest[offset + (w_bytes) + x] = p1;
            dest[offset + (w_bytes * 2) + x] = p2;
            dest[offset + (w_bytes * 3) + x] = p3;
        }
    }
}

void paint_sprite(unsigned char __far *src, int w, int h) {
    int i, j;
    register unsigned char c;
    
    for (j = 0; j < h; j++) {
        for(i = 0; i < w; i++) {
            c = *src;
            if(c == 5) *src  = car_colour;
            else if(c == 13) *src = car_colour + 8;
            src++;
        }
    }
}

void mask_sprite(unsigned char __far *src, int w, int h) {
    int i, j;
    register unsigned char c;
    
    for (j = 0; j < h; j++) {
        for(i = 0; i < w; i++) {
            if(*src == 0) *src = 0x0F;
            else *src = 0;
            src++;
        }
    }
}

void rotate_sprite(unsigned char __far *src, int w, int h) {
    unsigned char *dest;
    int x, y;

    dest = malloc(w*h);

    for (y = 0; y < h; y++) {
        for (x = 0; x < w; x++) {
            dest[(x * h) + (h - 1 - y)] = src[(y * w) + x];
        }
    }

    _fmemcpy(src, dest, w*h);
    free(dest);
}

void load_car() {
    // This needs to load the car and create the 45-degree rotations
    sprintf(temp_string, "CARSPRT/%s_0.CAR", car_file);
    bload(temp_string, spr_car_0);

    planar_to_chunky(spr_car_0, spr_car_temp);
    paint_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_0);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_90);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_180);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_270);

    planar_to_chunky(spr_car_0, spr_car_temp);
    mask_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_0);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_90);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_180);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_270);

    sprintf(temp_string, "CARSPRT/%s_45.CAR", car_file);
    bload(temp_string, spr_car_45);

    planar_to_chunky(spr_car_45, spr_car_temp);
    paint_sprite(spr_car_temp, 21, 21);

    chunky_to_planar(spr_car_temp, 21, 21, spr_car_45);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_135);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_225);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_car_315);

    planar_to_chunky(spr_car_45, spr_car_temp);
    mask_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_45);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_135);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_225);

    rotate_sprite(spr_car_temp, 21, 21);
    chunky_to_planar(spr_car_temp, 21, 21, spr_mask_315);
}

inline int get_pc_speed_max() {
    return ((speed / (float)max_speed) * 100.0f) + 0.2f;
}

inline int get_pc_speed_max_dam() {
    return ((speed / (float)(max_speed - (damage / 6))) * 100.0f) + 0.2f;
}

void print_nums(int x, int y) {
    char ch;
    char *ptr;
    ptr = temp_string;

    while(1) {
        ch = *ptr++;
        if(ch == 0) break;

        switch(ch) {
            case ' ':
                box(x, y, x+20, y+20, 0);
                break;
            case '1':
                put(x, y, spr_num_1);
            break;
            case '2':
                put(x, y, spr_num_2);
            break;
            case '3':
                put(x, y, spr_num_3);
            break;
            case '4':
                put(x, y, spr_num_4);
            break;
            case '5':
                put(x, y, spr_num_5);
            break;
            case '6':
                put(x, y, spr_num_6);
            break;
            case '7':
                put(x, y, spr_num_7);
            break;
            case '8':
                put(x, y, spr_num_8);
            break;
            case '9':
                put(x, y, spr_num_9);
            break;
            case '0':
                put(x, y, spr_num_0);
            break;
            case '.':
                put(x, y, spr_num_fs);
            break;
            case '%':
                put(x, y, spr_num_pc);
            break;
        }

        x += 20;
    }
}

void print_integer(int x, int y, int value, int use_percent) {
    if(use_percent) {
        sprintf(temp_string, "%d%%", value);
    } else {
        sprintf(temp_string, "%d", value);
    }

    print_nums(x, y);
}

void print_float(int x, int y, float value) {
    sprintf(temp_string, "%.2f", value);

    // enforce max length
    temp_string[5] = 0;
    print_nums(x, y);
}

void draw_track() {
    int tile_number;
    int x_offset, y_offset;
    int i, j;
    int done = 0;

    for(i = 1; i <= 8; i++) {
        x_offset = (i * 60) - x2 + 20;

        if(x_offset >= 60 && x_offset < 464) {

            for(j = 1; j <= 5; j++) {
                y_offset = (j * 60) - y2;
                if(y_offset >= 0 && y_offset < 290) {

                    tile_number = track_data[i+x][j+y];

                    // use put/box instead of their clipped variants to closer
                    // mimic the QBASIC version
                    if(tile_number == 0) {
                        // the green green grass of home
                        box_clipped(x_offset, y_offset, x_offset + 60, y_offset + 60, 2);
                    } else {
                        put_clipped(x_offset, y_offset, spr_tile_map[tile_number - 1]);
                    }
                }
            }
        }
    }
}

void draw_border() {
    box(119, 60, 464, 290, 15);

    box(39, 139, 61, 241, 15);
    box(69, 139, 91, 241, 15);
    box(499, 139, 531, 241, 15);

    put(20, 80, spr_num_speed);
    put(480, 80, spr_num_damage);
    put(170, 310, spr_num_time);
    put(315, 310, spr_num_seconds);
}

void draw_vehicle() {

    switch(angle) {
        case 0:
            put_and(310, 165, spr_mask_0);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_0);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_0);
            break;
        case 45:
            put_and(310, 165, spr_mask_45);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_45);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_45);
            break;
        case 90:
            put_and(310, 165, spr_mask_90);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_90);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_90);
            break;
        case 135:
            put_and(310, 165, spr_mask_135);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_135);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_135);
            break;
        case 180:
            put_and(310, 165, spr_mask_180);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_180);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_180);
            break;
        case 225:
            put_and(310, 165, spr_mask_225);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_225);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_225);
            break;
        case 270:
            put_and(310, 165, spr_mask_270);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_270);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_270);
            break;
        case 315:
            put_and(310, 165, spr_mask_315);
            put_and(310 - sprite_jump, 165 - sprite_jump, spr_mask_315);
            put_xor(310 - sprite_jump, 165 - sprite_jump, spr_car_315);
            break;
    }
}

void check_surface() {
    int i;

    jump_decay--;
    if(sprite_jump > 100) sprite_jump = 100;
    if(sprite_jump == 0 && jump_decay < 0) jump_decay = 0;

    sprite_jump += jump_decay;
    if(sprite_jump <= 0) {
        invincible = 0;
        sprite_jump = 0;
    }

    if(bounce <= 6) {
        x_accel = stored_x / bounce;
        y_accel = stored_y / bounce;
        speed = 0;
        bounce++;
    }

    time_taken = get_timer() - start_time;

    if(invincible == 0) {
        int cur_tile = track_data[x+5][y+3];
        
        char surface = get_point(320, 175);

        if(surface == 2) {
            damage += grass_damage;
            if (speed > grass_speed) speed = grass_speed;
        } else {
            // special tile handling
            if (cur_tile > 33 && cur_tile <= 43) {
                locate(2,5);
                print("Splash! You drove into the water.");
                time_taken = 999.99; y_accel = 0; x_accel = 0;
                crash = -1; damage = 100; speed = 0;
            } else if (cur_tile > 28 && cur_tile <= 32) {
                damage += building_damage;
                if(bounce > 5) {
                    bounce = 1;
                    stored_x = -x_accel;
                    stored_y = -y_accel;
                }
            } else if (cur_tile > 57 && cur_tile <= 59) {
                if(speed > 0) damage -= repair_speed;
                else if(speed == 0) damage -= (repair_speed * 5);

                if(damage < 0) damage = 0;
            } else if (cur_tile > 43 && cur_tile <= 53) {
                damage += mud_damage;
                x_accel += ((rand() % 4) - 2);
                y_accel += ((rand() % 4) - 2);
            } else if (cur_tile > 22 && cur_tile <= 28) {
                locate(2,5);
                print("You crashed on the cliffs!");
                time_taken = 999.99; y_accel = 0; x_accel = 0;
                crash = -1; damage = 100; speed = 0;
            } else if (cur_tile > 12 && cur_tile <= 16) {
                jump_decay = (7 + (speed / 11));
                invincible = -1;
            }
        }

        if(damage >= 100) {
            if(damage > 100) {
                locate(2,5);
                print("Your car is wrecked!");
            }
            time_taken = 999.99; y_accel = 0; x_accel = 0;
            crash = -1; damage = 100; speed = 0;

            // print damage = 100 and speed = 0
            print_integer(480, 100, 100, -1);
            print_integer(20, 100, 0, 0);
            box_filled(20, 100, 100, 120, 0);

        }
    }

    for(i = 0; i <= 10; i++) {
        if(x + 5 == checkpoints[i][0] && y + 3 == checkpoints[i][1]) {
            checkpoints[i][2] = -1;
        }
    }

    if(x + 5 == finish[0] && y + 3 == finish[1]) {
        int temp = -1;
        for(i = 0; i <= 10; i++) {
            if((checkpoints[i][0] != 0 || checkpoints[i][1] != 0) && checkpoints[i][2] == 0) {
                temp = 0;
            }
        }
        
        if(temp == -1) {
            locate(2,5);
            colour(15);
            print("Briliant! You reached the finish!");
            x_accel = 0; y_accel = 0; crash = -1; damage = 0; speed = 0;
        }
    }
}

void move_player() {
    y2 += y_accel;
    
    if(y2 < 0) {
        y--;
        y2 += 59;
    }

    if(y2 > 59) {
        y++;
        y2 -= 59;
    }

    x2 += x_accel;
    
    if(x2 < 0) {
        x--;
        x2 += 59;
    }

    if(x2 > 59) {
        x++;
        x2 -= 59;
    }

    if(x > 74) {
        x = 74;
        x2 = 59;
    }

    if(x < 0) {
        x = 0;
        x2 = 0;
    }

    if(y > 74) {
        y = 74;
        y2 = 59;
    }

    if(y < 0) {
        y = 0;
        y2 = 0;
    }
}

void pause_me(float length) {
    float end = get_timer() + length;
    while(get_timer() < end);
}

void start_lights() {
    int i,j;

    for(i=0;i<5;i++) {
        box_filled(10,5,180,55,0);
        for(j=0; j <= (120 - (i*30)); j+=30) {
            box_filled(20 + j, 10, 40 + j, 50, 12);
        }

        pcopy();
        pause_me(0.2f);
    }

    for(i=0;i<5;i++) {
        box_filled(10,5,180,55,0);
        for(j=0; j <= (i*30); j+=30) {
            box_filled(20 + j, 10, 40 + j, 50, 14);
        }

        pcopy();
        pause_me(0.2f);
    }

    pause_me(0.3f);

    for(j = 0; j<=120; j+=30) {
        box_filled(20+j, 10, 40+j, 50, 10);
    }

    pcopy();
    pause_me(0.1f);
    
    box_filled(10,5,180,55,0);
}

void make_skid() {
    if(speed > skid_threshold) {
        turn_decay = (speed - skid_threshold) * skid_size;
    }
}

void use_input(char ch) {
    float cur_time = get_timer();

    if(sprite_jump == 0) {
        if(bounce > 5) {
            if(ch == 'W') {
                speed += acceleration;
                if(speed > (max_speed - (damage / 6))) {
                    speed = (max_speed - (damage / 6));
                }
            } else if(ch == 'S') {
                speed -= braking;
                if(speed < 0) speed = 0;
            }
        }

        if(ch == 'D') {
            if(cur_time - skid_check > .15f) {
                previous_angle = angle;
                skid_check = cur_time;
            }

            angle += 45;
            if(angle > 315) angle = 0;
            make_skid();
        } else if(ch == 'A') {
            if(cur_time - skid_check > .15f) {
                previous_angle = angle;
                skid_check = cur_time;
            }

            angle -= 45;
            if(angle < 0) angle = 315;
            make_skid();
        }
    }

    switch(angle) {
        case 0:
            y_accel = -speed;
            x_accel = 0;
            break;
        case 45:
            y_accel = -speed / 2;
            x_accel = speed / 2;
            break;
        case 90:
            y_accel = 0;
            x_accel = speed;
            break;
        case 135:
            y_accel = speed / 2;
            x_accel = speed / 2;
            break;
        case 180:
            y_accel = speed;
            x_accel = 0;
            break;
        case 225:
            y_accel = speed / 2;
            x_accel = -speed / 2;
            break;
        case 270:
            y_accel = 0;
            x_accel = -speed;
            break;
        case 315:
            y_accel = -speed / 2;
            x_accel = -speed / 2;
            break;
    }

    if((int)turn_decay > 0) {
        switch(previous_angle) {
            case 0:
                skid_y = -turn_decay; skid_x = 0;
                break;
            case 45:
                skid_y = -turn_decay / 2; skid_x = turn_decay / 2;
                break;
            case 90:
                skid_y = 0; skid_x = turn_decay;
                break;
            case 135:
                skid_y = turn_decay / 2; skid_x = turn_decay / 2;
                break;
            case 180:
                skid_y = turn_decay; skid_x = 0;
                break;
            case 225:
                skid_y = turn_decay / 2; skid_x = -turn_decay / 2;
                break;
            case 270:
                skid_y = 0; skid_x = -turn_decay;
                break;
            case 315:
                skid_y = -turn_decay / 2; skid_x = -turn_decay / 2;
                break;
        }

        turn_decay = turn_decay / skid_decay;
    }

    if(turn_decay <= 0) {
        turn_decay = 0; skid_x = 0; skid_y = 0;
    }

    if(speed > (skid_threshold / 2)) {
        x_accel = x_accel + skid_x;
        y_accel = y_accel + skid_y;
    }
}


void print_dash() {
    if(crash == 0) {
        box_filled(20, 100, 80, 120, 0);
        print_integer(20, 100, (int)(speed * SCALE_FACTOR), 0);

        print_integer(480, 100, (int)damage, -1);
    }

    
    hline(40, 60, 240 - old_pc_speed_max, 0);
    hline(70, 90, 240 - old_pc_speed_max_dam, 0);
    hline(500, 530, 240 - old_damage, 0);

    hline(40, 60, 240 - get_pc_speed_max(), 9);
    hline(70, 90, 240 - get_pc_speed_max_dam(), 9);
    hline(500, 530, 240 - damage, 9);
    
    old_pc_speed_max = get_pc_speed_max();
    old_pc_speed_max_dam = get_pc_speed_max_dam();
    old_damage = damage;


    switch(angle) {
        case 0:
            put(120,300,spr_compass_n);
            break;
        case 45:
            put(120,300,spr_compass_ne);
            break;
        case 90:
            put(120,300,spr_compass_e);
            break;
        case 135:
            put(120,300,spr_compass_se);
            break;
        case 180:
            put(120,300,spr_compass_s);
            break;
        case 215:
            put(120,300,spr_compass_sw);
            break;
        case 270:
            put(120,300,spr_compass_w);
            break;
        case 315:
            put(120,300,spr_compass_nw);
            break;
    }

    print_float(210, 310, time_taken);
}

void run_game() {
    char ch;
    int frames = 0;
    float t_start;
    float t_now;
    float fps;

    draw_track();
    draw_border();
    draw_vehicle();

    pcopy();

    start_lights();

    t_start = get_timer();
    start_time = t_start;

    while(ch != 27 && ch != 'Q') {
        ch = toupper(inkey());

        frames++;

        if(crash == 0 && frames == 30) {
            t_now = get_timer();
            fps = (float)frames / (t_now - t_start);

            locate(1, 76);
            colour(12);
            print("FPS:");
            locate(2, 76);
            print("%.1f ", fps);

            t_start = t_now;
            frames = 0;
        }

        if (crash == 0) {
            draw_track();
            // uncomment if using put() rather than put_clipped() in
            // draw_track()
            //draw_border();
        }

        print_dash();
        use_input(ch);
       
        if (crash == 0) {
            check_surface();
            draw_vehicle();
        } else {
            speed = 0;
            angle = 0;

            // any key will quit at this point
            if(ch != 0) {
                ch = 27;
            }
        }

        if (damage == 100) {
            // no explosion implemented
        }

        // this is probably faster to page flip in the C version
        // but let's keep parity with BASIC
        pcopy();

        move_player();
    }
}

void reset_and_run_game() {
    int i;

    cls();
    cls_page(1);
    set_visual_page(1);

    bounce = 6;
    invincible = 0;

    x2 = 30;
    y2 = 30;
    
    crash = 0;
    speed = 0;
    angle = 0;
    damage = 0;
    skid_x = 0;
    skid_y = 0;
    turn_decay = 0;

    load_car();
    
    // read_track_data is not needed as load_track_small already did it!
    //read_track_data();

    for(i = 0; i <= 10; i++) {
        checkpoints[i][2] = 0;
    }

    x = start[0] - 5;
    y = start[1] - 3;

    skid_check = get_timer();
    run_game();
    
    cls();
    set_visual_page(0);
}

void main_menu() {
    int i;
    char k;

    // brute clear kb buffer
    for(i = 0; i < 20; i++) {
        inkey();
    }

    cls();

    print_menu_options();
    print_menu_details();
    load_track_small();
    print_menu_details();

    while(k != 27 && k != 'Q') {
        k = toupper(getch());

        switch(k) {
            case 'T':
                random_track();
                strcpy(track_name, "...");
                print_menu_details();
                load_track_small();
                print_menu_details();
            break;
            case 'N':
                colour(7);
                locate(4,1);
                print("%39s", "");
                locate(4,1);
                print("What is your name? ");
                colour(12);
                get_input(player_name);
                print_menu_options();
                print_menu_details();
            break;
            case 'F':
                family++;
                if(family > 6) family = 1;
                model = 1;
                set_family_name();
                car = (family * 10) + model;
                set_car_data();
                print_menu_details();
            break;
            case 'C':
                model++;
                if(model > 6) model = 1;
                car = (family * 10) + model;
                set_car_data();
                print_menu_details();
            break;
            case 'G':
                reset_and_run_game();

                // post-game cleanup
                cls();

                print_menu_options();
                print_menu_details();
                load_track_small();
                print_menu_details();
            break;
        }
    }
}

int main() {
    screen9();
    cls();

    ct("Please wait... initialising program", 12);

    load_track_tiles();
    load_front_end_sprites();

    no_of_tracks = get_no_of_tracks();

    set_defaults();

    main_menu();

    screen0();

    return 0;
}
