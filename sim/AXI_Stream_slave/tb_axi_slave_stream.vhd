
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity AXI_Filter_v1_0_S_AXIS_Filtro_tb is
end;

architecture bench of AXI_Filter_v1_0_S_AXIS_Filtro_tb is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  constant C_S_AXIS_TDATA_WIDTH : integer := 32;
  -- Ports
  signal S_AXIS_ACLK_I : std_logic;
  signal S_AXIS_ARESETN_I : std_logic;
  signal S_AXIS_TREADY_O : std_logic;
  signal S_AXIS_TDATA_I : std_logic_vector(C_S_AXIS_TDATA_WIDTH - 1 downto 0);
  signal S_AXIS_TSTRB_I : std_logic_vector((C_S_AXIS_TDATA_WIDTH/8) - 1 downto 0);
  signal S_AXIS_TLAST_I : std_logic;
  signal S_AXIS_TVALID_I : std_logic;
begin

  AXI_Filter_v1_0_S_AXIS_Filtro_inst : entity work.AXI_Filter_v1_0_S_AXIS_Filtro
  generic map (
    C_S_AXIS_TDATA_WIDTH => C_S_AXIS_TDATA_WIDTH
  )
  port map (
    S_AXIS_ACLK_I => S_AXIS_ACLK_I,
    S_AXIS_ARESETN_I => S_AXIS_ARESETN_I,
    S_AXIS_TREADY_O => S_AXIS_TREADY_O,
    S_AXIS_TDATA_I => S_AXIS_TDATA_I,
    S_AXIS_TSTRB_I => S_AXIS_TSTRB_I,
    S_AXIS_TLAST_I => S_AXIS_TLAST_I,
    S_AXIS_TVALID_I => S_AXIS_TVALID_I
  );
-- clk <= not clk after clk_period/2;

end;