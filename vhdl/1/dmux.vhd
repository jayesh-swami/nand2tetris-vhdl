-- (a, b) = (i, 0) when sel = 0, (0, i) when sel = 1
library ieee;
use ieee.std_logic_1164.all;

entity dmux is
    port (
        i   : in  std_logic;
        sel : in  std_logic;
        a   : out std_logic;
        b   : out std_logic
    );
end entity;

architecture gates of dmux is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
