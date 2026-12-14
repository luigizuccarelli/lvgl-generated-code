CC ?= gcc
LVGL_PATH := $(HOME)/Projects/lvgl

# Include LVGL source lists
include $(LVGL_PATH)/lvgl.mk

# Add app and generated UI sources (corrected filename: tinyui_ui.c)
CSRCS += main.c
CSRCS += output/tinyui_ui.c

# Include paths
CFLAGS += -DLV_CONF_INCLUDE_SIMPLE -I. -I$(LVGL_PATH) -Ioutput -O2
LDFLAGS += -lSDL2 -lm

OBJS = $(CSRCS:.c=.o)
BIN = app

all: $(BIN)

$(BIN): $(OBJS)
	$(CC) -o $@ $^ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(BIN)

