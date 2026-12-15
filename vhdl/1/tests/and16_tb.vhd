-- Checks and16 against the course's expected outputs in vhdl/1/tests/expected/And16.cmp
library ieee;
use ieee.std_logic_1164.all;

use std.textio.all;
use work.cmp_reader.all;

entity and16_tb is
end entity;

architecture test of and16_tb is
    signal a : std_logic_vector(15 downto 0);
    signal b : std_logic_vector(15 downto 0);
    signal y : std_logic_vector(15 downto 0);
begin
    dut: entity work.and16 port map (a => a, b => b, y => y);

    process
        file expected : text open read_mode is "vhdl/1/tests/expected/And16.cmp";
        variable row : line;
        variable a_v : std_logic_vector(15 downto 0);
        variable b_v : std_logic_vector(15 downto 0);
        variable want_y : std_logic_vector(15 downto 0);
        variable rows, failures : natural := 0;
    begin
        readline(expected, row); -- skip the header
        while not endfile(expected) loop
            readline(expected, row);
            next when row'length = 0;
            next_bits(row, a_v);
            next_bits(row, b_v);
            next_bits(row, want_y);
            a <= a_v;
            b <= b_v;
            wait for 1 ns;
            rows := rows + 1;
            check("y", to_string(y), to_string(want_y), "a=" & to_string(a) & ", " & "b=" & to_string(b), failures);
        end loop;
        finish_test("and16", rows, failures);
        wait;
    end process;
end architecture;
