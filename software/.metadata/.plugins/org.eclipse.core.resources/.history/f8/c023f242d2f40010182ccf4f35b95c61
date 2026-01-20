#include <stdio.h>
#include "system.h"
#include "altera_avalon_pio_regs.h"
#include "altera_avalon_timer_regs.h"
#include "sys/alt_irq.h"
#include "alt_types.h"

// --- Variáveis Globais (Volatile é obrigatório para interrupção) ---
volatile int led_mask = 1;      // Começa com o primeiro LED aceso
volatile int direction = 0;     // 0 = Esquerda, 1 = Direita

// --- Função de Interrupção (ISR) ---
// Essa função é chamada automaticamente pelo Hardware quando o Timer estoura
static void timer_isr(void *context, alt_u32 id)
{
    // 1. LIMPAR O FLAG DO TIMER (Obrigatório, senão trava aqui pra sempre)
    IOWR_ALTERA_AVALON_TIMER_STATUS(TIMER_0_BASE, 0);

    // 2. Escrever o valor atual nos LEDs
    IOWR_ALTERA_AVALON_PIO_DATA(LEDS_PIO_BASE, led_mask);

    // 3. Lógica do efeito "Vai e Vem" (Larson Scanner)
    if (direction == 0) {
        led_mask = led_mask << 1;   // Desloca bit para a esquerda
        if (led_mask == 0x80) {     // Se chegou no último LED (bit 7)
            direction = 1;          // Muda direção
        }
    } else {
        led_mask = led_mask >> 1;   // Desloca bit para a direita
        if (led_mask == 0x01) {     // Se chegou no primeiro LED (bit 0)
            direction = 0;          // Muda direção
        }
    }
}

// --- Função Principal ---
int main()
{
    printf("--- Inicio do Sistema Nios II ---\n");
    printf("Os LEDs devem estar correndo sozinhos agora.\n");

    // 1. Registrar a Interrupção
    // TIMER_0_IRQ: O número da interrupção definido no Qsys
    // timer_isr: O nome da nossa função lá em cima
    alt_irq_register(TIMER_0_IRQ, NULL, (void*)timer_isr);

    // 2. Configurar e Iniciar o Timer
    // Resetar o timer garantindo que ele pare primeiro
    IOWR_ALTERA_AVALON_TIMER_CONTROL(TIMER_0_BASE, ALTERA_AVALON_TIMER_CONTROL_STOP_MSK);

    // Configurar para: START (Iniciar), CONT (Continuar sempre), ITO (Gerar Interrupção)
    IOWR_ALTERA_AVALON_TIMER_CONTROL(TIMER_0_BASE,
        ALTERA_AVALON_TIMER_CONTROL_START_MSK |
        ALTERA_AVALON_TIMER_CONTROL_CONT_MSK  |
        ALTERA_AVALON_TIMER_CONTROL_ITO_MSK);

    // 3. Loop Infinito
    // O processador fica livre aqui. A mágica acontece na ISR.
    while(1) {
        // Você pode colocar código aqui para ler a UART ou o SPI
        // sem atrapalhar os LEDs.
    }

    return 0;
}