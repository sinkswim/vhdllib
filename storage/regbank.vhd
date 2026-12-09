library ieee;
use ieee.std_logic_1164.all;

entity regbank is
  generic(
    nregs : natural := 16;
    bits : natural := 8
    );
  port(
    D : in std_logic_vector(nregs*bits-1 downto 0);
    clk, rst : in std_logic;
    Q : out std_logic_vector(nregs*bits-1 downto 0)
  );
end regbank;

architecture gen of regbank is
  component reg is
    generic(n : natural := 8);
    port(
      D : in std_logic_vector(n-1 downto 0);
      ld : in std_logic;
      clk, rst : in std_logic;
      Q : out std_logic_vector(n-1 downto 0)
    );
  end component;
begin
  reg_gen: for i in 0 to nregs-1 generate
    reg_i: reg generic map (bits) port map (
      D((i*bits+bits-1) downto i*bits),
      '1',
      clk,
      rst,
      Q((i*bits+bits-1) downto i*bits)
    );
  end generate reg_gen;
end gen;
