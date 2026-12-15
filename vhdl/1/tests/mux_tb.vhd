-- Checks mux against the course's expected outputs in vhdl/1/tests/expected/Mux.cmp
library ieee;
use ieee.std_logic_1164.all;

use std.textio.all;
use work.cmp_reader.all;

entity mux_tb is
end entity;

architecture test of mux_tb is
    signal a : std_logic;
    signal b : std_logic;
    signal sel : std_logic;
    signal y : std_logic;
begin
    dut: entity work.mux port map (a => a, b => b, sel => sel, y => y);

    process
        file expected : text open read_mode is "vhdl/1/tests/expected/Mux.cmp";
        variable row : line;
        variable a_v : std_logic;
        variable b_v : std_logic;
        variable sel_v : std_logic;
        variable want_y : std_logic;
        variable rows, failures : natural := 0;
    begin
        readline(expected, row); -- skip the header
        while not endfile(expected) loop
            readline(expected, row);
            next when row'length = 0;
            next_bits(row, a_v);
            next_bits(row, b_v);
            next_bits(row, sel_v);
            next_bits(row, want_y);
            a <= a_v;
            b <= b_v;
            sel <= sel_v;
            wait for 1 ns;
            rows := rows + 1;
            check("y", to_string(y), to_string(want_y), "a=" & to_string(a) & ", " & "b=" & to_string(b) & ", " & "sel=" & to_string(sel), failures);
        end loop;
        finish_test("mux", rows, failures);
        wait;
    end process;
end architecture;
