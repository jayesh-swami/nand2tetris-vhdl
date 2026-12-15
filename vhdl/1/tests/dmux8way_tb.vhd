-- Checks dmux8way against the course's expected outputs in vhdl/1/tests/expected/DMux8Way.cmp
library ieee;
use ieee.std_logic_1164.all;

use std.textio.all;
use work.cmp_reader.all;

entity dmux8way_tb is
end entity;

architecture test of dmux8way_tb is
    signal i : std_logic;
    signal sel : std_logic_vector(2 downto 0);
    signal a : std_logic;
    signal b : std_logic;
    signal c : std_logic;
    signal d : std_logic;
    signal e : std_logic;
    signal f : std_logic;
    signal g : std_logic;
    signal h : std_logic;
begin
    dut: entity work.dmux8way port map (i => i, sel => sel, a => a, b => b, c => c, d => d, e => e, f => f, g => g, h => h);

    process
        file expected : text open read_mode is "vhdl/1/tests/expected/DMux8Way.cmp";
        variable row : line;
        variable i_v : std_logic;
        variable sel_v : std_logic_vector(2 downto 0);
        variable want_a : std_logic;
        variable want_b : std_logic;
        variable want_c : std_logic;
        variable want_d : std_logic;
        variable want_e : std_logic;
        variable want_f : std_logic;
        variable want_g : std_logic;
        variable want_h : std_logic;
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
            next_bits(row, want_c);
            next_bits(row, want_d);
            next_bits(row, want_e);
            next_bits(row, want_f);
            next_bits(row, want_g);
            next_bits(row, want_h);
            i <= i_v;
            sel <= sel_v;
            wait for 1 ns;
            rows := rows + 1;
            check("a", to_string(a), to_string(want_a), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("b", to_string(b), to_string(want_b), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("c", to_string(c), to_string(want_c), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("d", to_string(d), to_string(want_d), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("e", to_string(e), to_string(want_e), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("f", to_string(f), to_string(want_f), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("g", to_string(g), to_string(want_g), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
            check("h", to_string(h), to_string(want_h), "i=" & to_string(i) & ", " & "sel=" & to_string(sel), failures);
        end loop;
        finish_test("dmux8way", rows, failures);
        wait;
    end process;
end architecture;
