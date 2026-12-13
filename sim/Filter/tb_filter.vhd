
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Filter_tb is
end;

architecture bench of Filter_tb is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  constant G_TAPS : integer := 128;
  constant G_WIDTH : integer := 10;
  constant G_TYPE : string := "FIR";
  -- Ports
  signal CLK_I : std_logic;
  signal RST_N_I : std_logic;
  signal EN_I : std_logic;
  signal NEW_COEFF_I : std_logic;
  signal COEFF_I : std_logic_vector(7 downto 0);
  signal COEFF_INDEX_I : std_logic_vector(15 downto 0);
  signal DATA_I : std_logic_vector(G_WIDTH - 1 downto 0);
  signal READ_O : std_logic;
  signal DATA_O : std_logic_vector(G_WIDTH - 1 downto 0);
  signal WRITE_O : std_logic;
begin

  Filter_inst : entity work.Filter
  generic map (
    G_TAPS => G_TAPS,
    G_WIDTH => G_WIDTH,
    G_TYPE => G_TYPE
  )
  port map (
    CLK_I => CLK_I,
    RST_N_I => RST_N_I,
    EN_I => EN_I,
    NEW_COEFF_I => NEW_COEFF_I,
    COEFF_I => COEFF_I,
    COEFF_INDEX_I => COEFF_INDEX_I,
    DATA_I => DATA_I,
    READ_O => READ_O,
    DATA_O => DATA_O,
    WRITE_O => WRITE_O
  );
-- clk <= not clk after clk_period/2;

end;