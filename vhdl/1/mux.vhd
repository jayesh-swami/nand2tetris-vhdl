-- y = a when sel = 0, b when sel = 1
library ieee;
use ieee.std_logic_1164.all;

entity mux is
    port (
        a   : in  std_logic;
        b   : in  std_logic;
        sel : in  std_logic;
        y   : out std_logic
    );
end entity;

architecture gates of mux is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
