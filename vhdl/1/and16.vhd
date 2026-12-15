-- 16-bit and: y(n) = a(n) and b(n)
library ieee;
use ieee.std_logic_1164.all;

entity and16 is
    port (
        a   : in  std_logic_vector(15 downto 0);
        b   : in  std_logic_vector(15 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture gates of and16 is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
