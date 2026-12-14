#include "lvgl.h"
#include "tinyui_ui.h"
#include <unistd.h>

int main(void) {
    /* 1. Initialize LVGL */
    lv_init();

    /* 2. Create a simulated TFT window & mouse/touch input via SDL2 */
    lv_display_t * disp = lv_sdl_window_create(750, 550);
    lv_indev_t * mouse = lv_sdl_mouse_create();

    /* 3. Call your generated UI entry function (check tiny_ui.h for exact name) */
    tinyui_ui_init(); 

    /* 4. Main UI loop */
    while (1) {
        uint32_t time_till_next = lv_timer_handler();
        usleep(time_till_next * 1000);
    }

    return 0;
}
