library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity AXI_Filter_v1_0 is
  generic (
    -- Users to add parameters here
    --! Número de etapas del filtro.
    G_TAPS : integer := 128;
    --! Tipo de filtro.
    G_TYPE : string  := "FIR";
    -- User parameters ends
    -- Do not modify the parameters beyond this line
    -- Parameters of Axi Slave Bus Interface S_AXI
    C_S_AXI_DATA_WIDTH : integer := 32;
    C_S_AXI_ADDR_WIDTH : integer := 4;

    -- Parameters of Axi Slave Bus Interface S_AXIS_Filtro
    C_S_AXIS_FILTRO_TDATA_WIDTH : integer := 32;

    -- Parameters of Axi Master Bus Interface M_AXIS_Filtro
    C_M_AXIS_FILTRO_TDATA_WIDTH : integer := 32;
    C_M_AXIS_FILTRO_START_COUNT : integer := 32
  );
  port (
    -- Users to add ports here

    -- User ports ends
    -- Do not modify the ports beyond this line
    --! @virtualbus S_AXI Ports of Axi Slave Bus Interface S_AXI
    s_axi_aclk    : in std_logic;
    s_axi_aresetn : in std_logic;
    s_axi_awaddr  : in std_logic_vector(C_S_AXI_ADDR_WIDTH - 1 downto 0);
    s_axi_awprot  : in std_logic_vector(2 downto 0);
    s_axi_awvalid : in std_logic;
    s_axi_awready : out std_logic;
    s_axi_wdata   : in std_logic_vector(C_S_AXI_DATA_WIDTH - 1 downto 0);
    s_axi_wstrb   : in std_logic_vector((C_S_AXI_DATA_WIDTH/8) - 1 downto 0);
    s_axi_wvalid  : in std_logic;
    s_axi_wready  : out std_logic;
    s_axi_bresp   : out std_logic_vector(1 downto 0);
    s_axi_bvalid  : out std_logic;
    s_axi_bready  : in std_logic;
    s_axi_araddr  : in std_logic_vector(C_S_AXI_ADDR_WIDTH - 1 downto 0);
    s_axi_arprot  : in std_logic_vector(2 downto 0);
    s_axi_arvalid : in std_logic;
    s_axi_arready : out std_logic;
    s_axi_rdata   : out std_logic_vector(C_S_AXI_DATA_WIDTH - 1 downto 0);
    s_axi_rresp   : out std_logic_vector(1 downto 0);
    s_axi_rvalid  : out std_logic;
    s_axi_rready  : in std_logic;
    --! @end

    --! @virtualbus S_AXIS_Filtro Ports of Axi Slave Bus Interface S_AXIS_Filtro
    s_axis_filtro_aclk    : in std_logic;
    s_axis_filtro_aresetn : in std_logic;
    s_axis_filtro_tready  : out std_logic;
    s_axis_filtro_tdata   : in std_logic_vector(C_S_AXIS_FILTRO_TDATA_WIDTH - 1 downto 0);
    s_axis_filtro_tstrb   : in std_logic_vector((C_S_AXIS_FILTRO_TDATA_WIDTH/8) - 1 downto 0);
    s_axis_filtro_tlast   : in std_logic;
    s_axis_filtro_tvalid  : in std_logic;
    --! @end

    --! @virtualbus M_AXIS_Filtro @dir out Ports of Axi Master Bus Interface M_AXIS_Filtro
    m_axis_filtro_aclk    : in std_logic;
    m_axis_filtro_aresetn : in std_logic;
    m_axis_filtro_tvalid  : out std_logic;
    m_axis_filtro_tdata   : out std_logic_vector(C_M_AXIS_FILTRO_TDATA_WIDTH - 1 downto 0);
    m_axis_filtro_tstrb   : out std_logic_vector((C_M_AXIS_FILTRO_TDATA_WIDTH/8) - 1 downto 0);
    m_axis_filtro_tlast   : out std_logic;
    m_axis_filtro_tready  : in std_logic
    --! @end
  );
end AXI_Filter_v1_0;

architecture arch_imp of AXI_Filter_v1_0 is

  -- Component AXI_Filter_v1_0_S_AXI
  component AXI_Filter_v1_0_S_AXI
    generic (
      C_S_AXI_DATA_WIDTH : integer;
      C_S_AXI_ADDR_WIDTH : integer
    );
    port (
      EN_O            : out std_logic;
      NEW_COEFF_O     : out std_logic;
      COEFF_INDEX_O   : out std_logic_vector(15 downto 0);
      COEFF_O         : out std_logic_vector(7 downto 0);
      BYPASS_FILTER_O : out std_logic;
      S_AXI_ACLK_I    : in std_logic;
      S_AXI_ARESETN_I : in std_logic;
      S_AXI_AWADDR_I  : in std_logic_vector(C_S_AXI_ADDR_WIDTH - 1 downto 0);
      S_AXI_AWPROT_I  : in std_logic_vector(2 downto 0);
      S_AXI_AWVALID_I : in std_logic;
      S_AXI_AWREADY_O : out std_logic;
      S_AXI_WDATA_I   : in std_logic_vector(C_S_AXI_DATA_WIDTH - 1 downto 0);
      S_AXI_WSTRB_I   : in std_logic_vector((C_S_AXI_DATA_WIDTH/8) - 1 downto 0);
      S_AXI_WVALID_I  : in std_logic;
      S_AXI_WREADY_O  : out std_logic;
      S_AXI_BRESP_O   : out std_logic_vector(1 downto 0);
      S_AXI_BVALID_O  : out std_logic;
      S_AXI_BREADY_I  : in std_logic;
      S_AXI_ARADDR_I  : in std_logic_vector(C_S_AXI_ADDR_WIDTH - 1 downto 0);
      S_AXI_ARPROT_I  : in std_logic_vector(2 downto 0);
      S_AXI_ARVALID_I : in std_logic;
      S_AXI_ARREADY_O : out std_logic;
      S_AXI_RDATA_O   : out std_logic_vector(C_S_AXI_DATA_WIDTH - 1 downto 0);
      S_AXI_RRESP_O   : out std_logic_vector(1 downto 0);
      S_AXI_RVALID_O  : out std_logic;
      S_AXI_RREADY_I  : in std_logic
    );
  end component;

  -- Component Filter
  component Filter
    generic (
      G_TAPS  : integer;
      G_WIDTH : integer;
      G_TYPE  : string
    );
    port (
      CLK_I         : in std_logic;
      RST_N_I       : in std_logic;
      EN_I          : in std_logic;
      NEW_COEFF_I   : in std_logic;
      COEFF_I       : in std_logic_vector(7 downto 0);
      COEFF_INDEX_I : in std_logic_vector(15 downto 0);
      DATA_I        : in std_logic_vector(G_WIDTH - 1 downto 0);
      READ_O        : out std_logic;
      DATA_O        : out std_logic_vector(G_WIDTH - 1 downto 0);
      WRITE_O       : lut std_logic
    );
  end component;

  -- Component AXI_Filter_v1_0_M_AXIS_Filtro
  component AXI_Filter_v1_0_M_AXIS_Filtro
    generic (
      C_M_AXIS_TDATA_WIDTH : integer;
      C_M_START_COUNT      : integer
    );
    port (
      M_AXIS_ACLK_I    : in std_logic;
      M_AXIS_ARESETN_I : in std_logic;
      M_AXIS_TVALID_O  : out std_logic;
      M_AXIS_TDATA_O   : out std_logic_vector(C_M_AXIS_TDATA_WIDTH - 1 downto 0);
      M_AXIS_TSTRB_O   : out std_logic_vector((C_M_AXIS_TDATA_WIDTH/8) - 1 downto 0);
      M_AXIS_TLAST_O   : out std_logic;
      M_AXIS_TREADY_I  : in std_logic
    );
  end component;

  -- Component AXI_Filter_v1_0_S_AXIS_Filtro
  component AXI_Filter_v1_0_S_AXIS_Filtro
    generic (
      C_S_AXIS_TDATA_WIDTH : integer
    );
    port (
      S_AXIS_ACLK_I    : in std_logic;
      S_AXIS_ARESETN_I : in std_logic;
      S_AXIS_TREADY_O  : out std_logic;
      S_AXIS_TDATA_I   : in std_logic_vector(C_S_AXIS_TDATA_WIDTH - 1 downto 0);
      S_AXIS_TSTRB_I   : in std_logic_vector((C_S_AXIS_TDATA_WIDTH/8) - 1 downto 0);
      S_AXIS_TLAST_I   : in std_logic;
      S_AXIS_TVALID_I  : in std_logic
    );
  end component;

  --! Conexión del nuevo indice del filtro.
  signal s_coeff_index : std_logic_vector(15 downto 0);
  --! Conexión de la habilitación del filtro.
  signal s_en : std_logic;
  --! Nuevo valor del coeficiente.
  signal s_coeff : std_logic_vector(7 downto 0);
  --! Conexión de la opción de saltarse el filtro.
  signal s_bypass : std_logic;
  --! Dato de entrada por el AXI stream.
  signal data_i : std_logic_vector(C_S_AXIS_FILTRO_TDATA_WIDTH - 1 downto 0);
  --! Indicador de nuevo coeficiente.
  signal s_new_coeff : std_logic;
  --! Dato de salida por el AXI Stream.
  signal data_o : std_logic_vector(C_M_AXIS_FILTRO_TDATA_WIDTH - 1 downto 0);

begin

  -- Instantiation of Axi Bus Interface S_AXI
  AXI_Filter_v1_0_S_AXI_inst : AXI_Filter_v1_0_S_AXI
  generic map(
    C_S_AXI_DATA_WIDTH => C_S_AXI_DATA_WIDTH,
    C_S_AXI_ADDR_WIDTH => C_S_AXI_ADDR_WIDTH
  )
  port map
  (
    EN_O            => s_en,
    NEW_COEFF_O     => s_new_coeff,
    COEFF_INDEX_O   => s_coeff_index,
    COEFF_O         => s_coeff,
    BYPASS_FILTER_O => s_bypass,
    S_AXI_ACLK_I    => s_axi_aclk,
    S_AXI_ARESETN_I => s_axi_aresetn,
    S_AXI_AWADDR_I  => s_axi_awaddr,
    S_AXI_AWPROT_I  => s_axi_awprot,
    S_AXI_AWVALID_I => s_axi_awvalid,
    S_AXI_AWREADY_O => s_axi_awready,
    S_AXI_WDATA_I   => s_axi_wdata,
    S_AXI_WSTRB_I   => s_axi_wstrb,
    S_AXI_WVALID_I  => s_axi_wvalid,
    S_AXI_WREADY_O  => s_axi_wready,
    S_AXI_BRESP_O   => s_axi_bresp,
    S_AXI_BVALID_O  => s_axi_bvalid,
    S_AXI_BREADY_I  => s_axi_bready,
    S_AXI_ARADDR_I  => s_axi_araddr,
    S_AXI_ARPROT_I  => s_axi_arprot,
    S_AXI_ARVALID_I => s_axi_arvalid,
    S_AXI_ARREADY_O => s_axi_arready,
    S_AXI_RDATA_O   => s_axi_rdata,
    S_AXI_RRESP_O   => s_axi_rresp,
    S_AXI_RVALID_O  => s_axi_rvalid,
    S_AXI_RREADY_I  => s_axi_rready
  );

  -- Instantiation of Axi Bus Interface S_AXIS_Filtro
  AXI_Filter_v1_0_S_AXIS_Filtro_inst : AXI_Filter_v1_0_S_AXIS_Filtro
  generic map(
    C_S_AXIS_TDATA_WIDTH => C_S_AXIS_FILTRO_TDATA_WIDTH
  )
  port map
  (
    S_AXIS_ACLK_I    => s_axis_filtro_aclk,
    S_AXIS_ARESETN_I => s_axis_filtro_aresetn,
    S_AXIS_TREADY_O  => s_axis_filtro_tready,
    S_AXIS_TDATA_I   => s_axis_filtro_tdata,
    S_AXIS_TSTRB_I   => s_axis_filtro_tstrb,
    S_AXIS_TLAST_I   => s_axis_filtro_tlast,
    S_AXIS_TVALID_I  => s_axis_filtro_tvalid
  );

  -- Instantiation of Axi Bus Interface M_AXIS_Filtro
  AXI_Filter_v1_0_M_AXIS_Filtro_inst : AXI_Filter_v1_0_M_AXIS_Filtro
  generic map(
    C_M_AXIS_TDATA_WIDTH => C_M_AXIS_FILTRO_TDATA_WIDTH,
    C_M_START_COUNT      => C_M_AXIS_FILTRO_START_COUNT
  )
  port map
  (
    M_AXIS_ACLK_I    => m_axis_filtro_aclk,
    M_AXIS_ARESETN_I => m_axis_filtro_aresetn,
    M_AXIS_TVALID_O  => m_axis_filtro_tvalid,
    M_AXIS_TDATA_O   => m_axis_filtro_tdata,
    M_AXIS_TSTRB_O   => m_axis_filtro_tstrb,
    M_AXIS_TLAST_O   => m_axis_filtro_tlast,
    M_AXIS_TREADY_I  => m_axis_filtro_tready
  );

  -- Add user logic here

  AXI_Filter_inst : Filter
  generic map(
    G_TAPS  => G_TAPS,
    G_WIDTH => C_S_AXIS_FILTRO_TDATA_WIDTH,
    G_TYPE  => G_TYPE
  )
  port map
  (
    CLK_I         => s_axis_filtro_aclk,
    RST_N_I       => s_axi_aresetn,
    EN_I          => s_en,
    COEFF_I       => s_coeff,
    COEFF_INDEX_I => s_coeff_index,
    DATA_I        => DATA_I,
    READ_O        => READ_O,
    DATA_O        => DATA_O,
    WRITE_O       => WRITE_O
  );

  -- User logic ends

end arch_imp;
