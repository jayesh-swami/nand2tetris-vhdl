-- y = a, b, c, d when sel = 00, 01, 10, 11
library ieee;
use ieee.std_logic_1164.all;

entity mux4way16 is
    port (
        a   : in  std_logic_vector(15 downto 0);
        b   : in  std_logic_vector(15 downto 0);
        c   : in  std_logic_vector(15 downto 0);
        d   : in  std_logic_vector(15 downto 0);
        sel : in  std_logic_vector(1 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture gates of mux4way16 is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
