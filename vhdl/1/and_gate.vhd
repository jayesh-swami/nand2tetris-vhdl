-- y = 1 when a and b are both 1
library ieee;
use ieee.std_logic_1164.all;

entity and_gate is
    port (
        a   : in  std_logic;
        b   : in  std_logic;
        y   : out std_logic
    );
end entity;

architecture gates of and_gate is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
