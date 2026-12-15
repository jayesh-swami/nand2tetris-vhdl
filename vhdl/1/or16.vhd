-- 16-bit or: y(n) = a(n) or b(n)
library ieee;
use ieee.std_logic_1164.all;

entity or16 is
    port (
        a   : in  std_logic_vector(15 downto 0);
        b   : in  std_logic_vector(15 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture gates of or16 is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
