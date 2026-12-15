-- Checks or8way against the course's expected outputs in vhdl/1/tests/expected/Or8Way.cmp
library ieee;
use ieee.std_logic_1164.all;

use std.textio.all;
use work.cmp_reader.all;

entity or8way_tb is
end entity;

architecture test of or8way_tb is
    signal a : std_logic_vector(7 downto 0);
    signal y : std_logic;
begin
    dut: entity work.or8way port map (a => a, y => y);

    process
        file expected : text open read_mode is "vhdl/1/tests/expected/Or8Way.cmp";
        variable row : line;
        variable a_v : std_logic_vector(7 downto 0);
        variable want_y : std_logic;
        variable rows, failures : natural := 0;
    begin
        readline(expected, row); -- skip the header
        while not endfile(expected) loop
            readline(expected, row);
            next when row'length = 0;
            next_bits(row, a_v);
            next_bits(row, want_y);
            a <= a_v;
            wait for 1 ns;
            rows := rows + 1;
            check("y", to_string(y), to_string(want_y), "a=" & to_string(a), failures);
        end loop;
        finish_test("or8way", rows, failures);
        wait;
    end process;
end architecture;
