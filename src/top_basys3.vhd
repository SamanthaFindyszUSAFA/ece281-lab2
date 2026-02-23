--+----------------------------------------------------------------------------
--| 
--| DESCRIPTION   : This file implements the top level module for a BASYS 
--|
--|     Ripple-Carry Adder: S = A + B
--|
--|     Our **user** will input the following:
--|
--|     - $C_{in}$ on switch 0
--|     - $A$ on switches 4-1
--|     - $B$ on switches 15-12
--|
--|     Our **user** will expect the following outputs:
--|
--|     - $Sum$ on LED 3-0
--|     - $C_{out} on LED 15
--|
--+----------------------------------------------------------------------------
--|
--| NAMING CONVENSIONS :
--|
--|    xb_<port name>           = off-chip bidirectional port ( _pads file )
--|    xi_<port name>           = off-chip input port         ( _pads file )
--|    xo_<port name>           = off-chip output port        ( _pads file )
--|    b_<port name>            = on-chip bidirectional port
--|    i_<port name>            = on-chip input port
--|    o_<port name>            = on-chip output port
--|    c_<signal name>          = combinatorial signal
--|    f_<signal name>          = synchronous signal
--|    ff_<signal name>         = pipeline stage (ff_, fff_, etc.)
--|    <signal name>_n          = active low signal
--|    w_<signal name>          = top level wiring signal
--|    g_<generic name>         = generic
--|    k_<constant name>        = constant
--|    v_<variable name>        = variable
--|    sm_<state machine type>  = state machine type definition
--|    s_<signal name>          = state name
--|
--+----------------------------------------------------------------------------

library ieee;
  use ieee.std_logic_1164.all;
  use ieee.numeric_std.all;


entity top_basys3 is
	Port(
		-- Switches
		sw		:	in  std_logic_vector(3 downto 0);
		
		-- button c
		btnC : in std_logic;
		
		-- segments
		seg	    :	out	std_logic_vector(6 downto 0);
		
		an      :   out std_logic_vector(3 downto 0)
		
	);
end top_basys3;

architecture top_basys3_arch of top_basys3 is 
	
    -- declare the component of your top-level design
    component sevenseg_decoder is 
    port (
        i_Hex : in STD_LOGIC_VECTOR (3 downto 0); 
        o_seg_n : out STD_LOGIC_VECTOR (6 downto 0)
    );
    end component sevenseg_decoder;
    -- declare any signals you will need
          
  
begin
	-- PORT MAPS --------------------
    sevenseg_decoder_inst: sevenseg_decoder
    port map(
         i_Hex(0) => sw(0),
         i_Hex(1) => sw(1),
         i_Hex(2) => sw(2),
         i_Hex(3) => sw(3),
        
        o_seg_n(0) => seg(6),
        o_seg_n(1) => seg(5),
        o_seg_n(2) => seg(4),
        o_seg_n(3) => seg(3),
        o_seg_n(4) => seg(2),
        o_seg_n(5) => seg(1),
        o_seg_n(6) => seg(0)
    );
    
    an(0)   <= not btnC;
    an(1)   <= '1';
    an(2)   <= '1';
    an(3)   <= '1';
end top_basys3_arch;
