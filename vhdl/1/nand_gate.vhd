-- The one gate you get for free. Every other chip is built from this.
library ieee;
use ieee.std_logic_1164.all;

entity nand_gate is
    port (
        a, b : in  std_logic;
        y    : out std_logic
    );
end entity;

architecture given of nand_gate is
begin
    y <= a nand b;
end architecture;
