-- 16-bit not: y(n) = not a(n)
library ieee;
use ieee.std_logic_1164.all;

entity not16 is
    port (
        a   : in  std_logic_vector(15 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture gates of not16 is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
