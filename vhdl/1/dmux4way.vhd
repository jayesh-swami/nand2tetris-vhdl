-- sends i to a, b, c, d when sel = 00, 01, 10, 11; the rest are 0
library ieee;
use ieee.std_logic_1164.all;

entity dmux4way is
    port (
        i   : in  std_logic;
        sel : in  std_logic_vector(1 downto 0);
        a   : out std_logic;
        b   : out std_logic;
        c   : out std_logic;
        d   : out std_logic
    );
end entity;

architecture gates of dmux4way is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
