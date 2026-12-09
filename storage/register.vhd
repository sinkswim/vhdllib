library ieee;
use ieee.std_logic_1164.all;

entity reg is
  generic(n : natural := 8);
  port(
    D : in std_logic_vector(n-1 downto 0);
    ld : in std_logic;
    clk, rst : in std_logic;
    Q : out std_logic_vector(n-1 downto 0)
  );
end reg;

-- synchronous reset
architecture beh of reg is
  signal R : std_logic_vector(n-1 downto 0);
begin
  process(clk)
  begin
    if(clk = '1' and clk'event) then
      if(rst = '1') then
        R <= (others => '0');
      elsif(ld = '1') then
        R <= D;
      end if;
    end if;
  end process;
  Q <= R;
end beh;

architecture gen of reg is
  component dflop is
    port(
      D : in std_logic;
      clk, rst : in std_logic;
      Q : out std_logic
    );
  end component;
begin
  bit_gen: for bit_index in 0 to n-1 generate
    dff : dflop port map (D(bit_index), clk, rst, Q(bit_index));   -- choose beh1 or beh2
  end generate bit_gen;
end gen;
