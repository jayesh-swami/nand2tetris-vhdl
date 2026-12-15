-- 16-bit mux: y = a when sel = 0, b when sel = 1
library ieee;
use ieee.std_logic_1164.all;

entity mux16 is
    port (
        a   : in  std_logic_vector(15 downto 0);
        b   : in  std_logic_vector(15 downto 0);
        sel : in  std_logic;
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture gates of mux16 is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
