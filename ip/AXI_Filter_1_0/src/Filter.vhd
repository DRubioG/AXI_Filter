library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity Filter is
  generic (
    --! Número de etapas del filtro.
    G_TAPS  : integer := 128;
    --! Ancho de los datos de entrada del filtro.
    G_WIDTH : integer := 10;
    --! Tipo de filtro a implementar.
    G_TYPE  : string  := "FIR"
  );
  port (
    --! Reloj de entrada del módulo.
    CLK_I         : in std_logic;
    --! Reset de entrada del módulo. Activo a nivel bajo.
    RST_N_I       : in std_logic;
    --! Habilitación del módulo. Activo a nivel alto.
    EN_I          : in std_logic;
    
    -- Coeficientes provenientes del AXI Lite
    --! Indicador de nuevo valor del coeficiente.
    NEW_COEFF_I : in std_logic;
    --! Valor de entrada del coeficiente.
    COEFF_I       : in std_logic_vector(7 downto 0);
    --! Valor del índice del coeficiente.
    COEFF_INDEX_I : in std_logic_vector(15 downto 0);

    -- Puertos del filtro
    -- Datos de entrada del filtro por AXI Stream.
    --! Dato de entrada para el filtro.
    DATA_I        : in std_logic_vector(G_WIDTH - 1 downto 0);
    --! Indicación lectura del dato al FIFO. Activo a nivel alto.
    READ_O        : out std_logic;

    -- Datos de salida del filtro por AXI Stream.
    --! Dato de salida del filtro.
    DATA_O        : out std_logic_vector(G_WIDTH - 1 downto 0);
    --! Indicación de escritura de dato en el filtro. Activo a nivel alto.
    WRITE_O       : out std_logic
  );
end entity Filter;

architecture rtl of Filter is

  --! Tipo para definir los datos a guardar.
  type t_ram is array (0 to G_TAPS - 1) of std_logic_vector(COEFF_I'range);
  --! Memoria a guardar por datos.
  signal ram : t_ram;

begin
    

end architecture;