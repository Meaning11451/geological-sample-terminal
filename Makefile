# 地质样品运输监控终端 (课题二) 构建文件
# 板端交叉编译示例: make CROSS_COMPILE=arm-linux-gnueabihf-
CROSS_COMPILE ?=
CC := $(CROSS_COMPILE)gcc
CFLAGS := -O2 -Wall -pthread
TARGET := keti2
SRCS := main.c gps_report.c net_client.c

all: $(TARGET)

$(TARGET): $(SRCS) keti2.h net_client.h gprs_uart_show.h
	$(CC) $(CFLAGS) -o $@ $(SRCS)

clean:
	rm -f $(TARGET)

.PHONY: all clean
