library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity downcounter is
  generic(n : natural := 16);
  port(
    clk, rst : in std_logic;
    cnt : in std_logic;
    val : out std_logic_vector(n-1 downto 0);
    tc : out std_logic
  );
end downcounter;

architecture beh of downcounter is
  signal internal : unsigned(n-1 downto 0);
  begin
    process(clk)
    begin
      if(clk ='1' and clk'event) then
        if(rst = '1') then
          internal <= (others => '1');
        elsif(cnt = '1') then
          internal <= internal - 1;
        end if;
      end if;
    end process;

    val <= std_logic_vector(internal);
    tc <= '1' when internal = to_unsigned(0, n) else '0';
end beh;

