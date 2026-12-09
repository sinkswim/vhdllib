-- stackable ripple carry adder (first stage is a full adder)
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity xripplecadd is
  generic(n : natural := 8);
  port(
    A : in std_logic_vector(n-1 downto 0);
    B : in std_logic_vector(n-1 downto 0);
    S : out std_logic_vector(n-1 downto 0);
    cout : out std_logic
  );
end xripplecadd;

architecture struct of xripplecadd is

  component halfadd is
    port(
      a, b : in std_logic;
      s, cout : out std_logic
    );
  end component;

  component fulladd is
    port(
      a, b, cin : in std_logic;
      s, cout : out std_logic
    );
  end component;

  signal carries : std_logic_vector(n-2 downto 0);
  begin
    stage_gen: for i in 0 to n-2 generate
      fa: fulladd port map (A(i), B(i), carries(i), S(i), carries(i+1));
    end generate stage_gen;
    last : fulladd port map (A(n-1), B(n-1), carries(n-1), S(n-1), cout);
end struct;

architecture beh of xripplecadd is
begin
    process(A, B)
      variable vA : std_logic_vector(n downto 0);
      variable vB : std_logic_vector(n downto 0);
      variable vS : std_logic_vector(n downto 0);
    begin
      vA := '0'&A;
      vB := '0'&B;
      vS := vA + vB;
      cout <= vS(n);
      S <= vS(n-1 downto 0);
    end process;

end beh;
