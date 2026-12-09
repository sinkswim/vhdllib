library ieee;
use ieee.std_logic_1164.all;

package alu_types is
  type TYPE_OP is (
    ADD, SUB, MULT, BITAND, BITOR, BITXOR,
    FUNCLSL, FUNCLSR, FUNCRL, FUNCRR
  );
end alu_types;
