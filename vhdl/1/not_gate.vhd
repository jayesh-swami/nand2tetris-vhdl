-- y = 1 when a = 0, else 0
library ieee;
use ieee.std_logic_1164.all;

entity not_gate is
    port (
        a   : in  std_logic;
        y   : out std_logic
    );
end entity;

architecture gates of not_gate is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
