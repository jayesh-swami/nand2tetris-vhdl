-- y = 1 when at least one of a, b is 1
library ieee;
use ieee.std_logic_1164.all;

entity or_gate is
    port (
        a   : in  std_logic;
        b   : in  std_logic;
        y   : out std_logic
    );
end entity;

architecture gates of or_gate is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
