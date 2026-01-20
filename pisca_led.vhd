library ieee;
use ieee.std_logic_1164.all;

entity Hardware is
    port (
        
		  
        CLOCK_50 : in std_logic;                    
        KEY      : in std_logic_vector(0 downto 0); 
        
        
        LEDR     : out std_logic_vector(7 downto 0); 
        
        
        UART_RX  : in std_logic;  
        UART_TX  : out std_logic; 
        

        SPI_MISO : in std_logic;
        SPI_MOSI : out std_logic;
        SPI_SCLK : out std_logic;
        SPI_CS_N : out std_logic
    );
end entity Hardware;

architecture rtl of Hardware is

    
    component hardware is
        port (
            clk_clk                                       : in  std_logic := 'X'; 
            reset_reset_n                                 : in  std_logic := 'X'; 
            pio_0_external_connection_export              : out std_logic_vector(7 downto 0);
            uart_0_external_connection_rxd                : in  std_logic := 'X'; 
            uart_0_external_connection_txd                : out std_logic; 
            spi_0_external_MISO                           : in  std_logic := 'X'; 
            spi_0_external_MOSI                           : out std_logic; 
            spi_0_external_SCLK                           : out std_logic; 
            spi_0_external_SS_n                           : out std_logic;
            nios2_gen2_0_custom_instruction_master_readra : out std_logic -- Estranho, mas vamos deixar aberto
        );
    end component hardware;

begin


    u0 : component hardware
        port map (
            
            clk_clk                                       => CLOCK_50,
            reset_reset_n                                 => KEY(0), 
            
            
            pio_0_external_connection_export              => LEDR,
            
            
            uart_0_external_connection_rxd                => UART_RX,
            uart_0_external_connection_txd                => UART_TX,
            
            
            spi_0_external_MISO                           => SPI_MISO,
            spi_0_external_MOSI                           => SPI_MOSI,
            spi_0_external_SCLK                           => SPI_SCLK,
            spi_0_external_SS_n                           => SPI_CS_N,
            
            
            nios2_gen2_0_custom_instruction_master_readra => open 
        );

end architecture;