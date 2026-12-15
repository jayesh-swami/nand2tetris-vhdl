-- y = 1 when any bit of a is 1
library ieee;
use ieee.std_logic_1164.all;

entity or8way is
    port (
        a   : in  std_logic_vector(7 downto 0);
        y   : out std_logic
    );
end entity;

architecture gates of or8way is
    -- internal signals go here
begin
    -- your chip goes here
end architecture;
