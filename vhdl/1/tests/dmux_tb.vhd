-- Checks dmux against the course's expected outputs in vhdl/1/tests/expected/DMux.cmp
library ieee;
use ieee.std_logic_1164.all;

use std.textio.all;
use work.cmp_reader.all;

entity dmux_tb is
end entity;

architecture test of dmux_tb is
    signal i : std_logic;
    signal sel : std_logic;
    signal a : std_logic;
    signal b : std_logic;
begin
    dut: entity work.dmux port map (i => i, sel => sel, a => a, b => b);

    process
        file expected : text open read_mode is "vhdl/1/tests/expected/DMux.cmp";
        variable row : line;
        variable i_v : std_logic;
        variable sel_v : std_logic;
        variable want_a : std_logic;
        variable want_b : std_logic;
        variable rows, failures : natural := 0;
    begin
        readline(expected, row); -- skip the header
        while not endfile(expected) loop
            readline(expected, row);
            next when row'length = 0;
            next_bits(row, i_v);
            next_bits(row, sel_v);
            next_bits(row, want_a);
            next_bits(row, want_b);
            i <= i_v;
            sel <= sel_v;
            wait for 1 ns;
            rows := rows + 1;
            check("a", to_string(a), to_string(want_a), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("b", to_string(b), to_string(want_b), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
        end loop;
        finish_test("dmux", rows, failures);
        wait;
    end process;
end architecture;
