-- MUX 21 generic, lab 1
library IEEE;
use IEEE.std_logic_1164.all; 	
use ieee.numeric_std.all;

entity MUX21 is
	generic (NBIT : integer := 8;
                 DLY  : time    := 1 ns);
	Port (	A:	In	std_logic_vector(NBIT-1 downto 0);
		B:	In	std_logic_vector(NBIT-1 downto 0);
		S:	In	std_logic;
		Y:	Out	std_logic_vector(NBIT-1 downto 0)
		);
end MUX21;




architecture BEHAVIORAL_1 of MUX21 is

begin
	Y <= A after DLY when S='1' else B after DLY;

end BEHAVIORAL_1;





architecture STRUCTURAL of MUX21 is
begin
	gen_mux21: for i in 0 to NBIT-1 generate
		Y(i) <= A(i) when S = '1' else B(i);
	end generate gen_mux21;
end STRUCTURAL;


configuration CFG_MUX21_BEHAVIORAL_1_GEN of MUX21 is
	for BEHAVIORAL_1
	end for;
end CFG_MUX21_BEHAVIORAL_1_GEN;


configuration CFG_MUX21_STRUCTURAL_GEN of MUX21 is
	for STRUCTURAL
	end for;
end CFG_MUX21_STRUCTURAL_GEN;
