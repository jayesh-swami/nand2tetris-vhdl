-- sends i to a, b, ..., h when sel = 000, 001, ..., 111; the rest are 0
library ieee;
use ieee.std_logic_1164.all;

entity dmux8way is
    port (
        i   : in  std_logic;
        sel : in  std_logic_vector(2 downto 0);
        a   : out std_logic;
        b   : out std_logic;
        c   : out std_logic;
        d   : out std_logic;
        e   : out std_logic;
        f   : out std_logic;
        g   : out std_logic;
        h   : out std_logic
    );
end entity;

architecture gates of dmux8way is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
