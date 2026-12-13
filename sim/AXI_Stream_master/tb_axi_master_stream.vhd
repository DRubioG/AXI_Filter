
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity AXI_Filter_v1_0_M_AXIS_Filtro_tb is
end;

architecture bench of AXI_Filter_v1_0_M_AXIS_Filtro_tb is
  -- Clock period
  constant clk_period : time := 5 ns;
  -- Generics
  constant C_M_AXIS_TDATA_WIDTH : integer := 32;
  constant C_M_START_COUNT : integer := 32;
  -- Ports
  signal M_AXIS_ACLK_I : std_logic;
  signal M_AXIS_ARESETN_I : std_logic;
  signal M_AXIS_TVALID_O : std_logic;
  signal M_AXIS_TDATA_O : std_logic_vector(C_M_AXIS_TDATA_WIDTH-1 downto 0);
  signal M_AXIS_TSTRB_O : std_logic_vector((C_M_AXIS_TDATA_WIDTH/8)-1 downto 0);
  signal M_AXIS_TLAST_O : std_logic;
  signal M_AXIS_TREADY_I : std_logic;
begin

  AXI_Filter_v1_0_M_AXIS_Filtro_inst : entity work.AXI_Filter_v1_0_M_AXIS_Filtro
  generic map (
    C_M_AXIS_TDATA_WIDTH => C_M_AXIS_TDATA_WIDTH,
    C_M_START_COUNT => C_M_START_COUNT
  )
  port map (
    M_AXIS_ACLK_I => M_AXIS_ACLK_I,
    M_AXIS_ARESETN_I => M_AXIS_ARESETN_I,
    M_AXIS_TVALID_O => M_AXIS_TVALID_O,
    M_AXIS_TDATA_O => M_AXIS_TDATA_O,
    M_AXIS_TSTRB_O => M_AXIS_TSTRB_O,
    M_AXIS_TLAST_O => M_AXIS_TLAST_O,
    M_AXIS_TREADY_I => M_AXIS_TREADY_I
  );
-- clk <= not clk after clk_period/2;

end;