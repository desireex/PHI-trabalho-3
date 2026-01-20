#include <stdio.h>
#include "system.h"
#include "io.h"
#include "unistd.h"

int main(void)
{
    printf("Pisca LED iniciado\n");

    while (1)
    {
        /* Liga o LED /
        IOWR(PIO_0_BASE, 0, 1);
        usleep(500000);  // 500 ms

        / Desliga o LED */
        IOWR(PIO_0_BASE, 0, 0);
        usleep(500000);  // 500 ms
    }
}