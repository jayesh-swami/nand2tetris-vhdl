-- y = a, b, ..., h when sel = 000, 001, ..., 111
library ieee;
use ieee.std_logic_1164.all;

entity mux8way16 is
    port (
        a   : in  std_logic_vector(15 downto 0);
        b   : in  std_logic_vector(15 downto 0);
        c   : in  std_logic_vector(15 downto 0);
        d   : in  std_logic_vector(15 downto 0);
        e   : in  std_logic_vector(15 downto 0);
        f   : in  std_logic_vector(15 downto 0);
        g   : in  std_logic_vector(15 downto 0);
        h   : in  std_logic_vector(15 downto 0);
        sel : in  std_logic_vector(2 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture gates of mux8way16 is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
