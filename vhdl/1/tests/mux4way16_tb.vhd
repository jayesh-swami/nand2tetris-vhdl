-- Checks mux4way16 against the course's expected outputs in vhdl/1/tests/expected/Mux4Way16.cmp
library ieee;
use ieee.std_logic_1164.all;

use std.textio.all;
use work.cmp_reader.all;

entity mux4way16_tb is
end entity;

architecture test of mux4way16_tb is
    signal a : std_logic_vector(15 downto 0);
    signal b : std_logic_vector(15 downto 0);
    signal c : std_logic_vector(15 downto 0);
    signal d : std_logic_vector(15 downto 0);
    signal sel : std_logic_vector(1 downto 0);
    signal y : std_logic_vector(15 downto 0);
begin
    dut: entity work.mux4way16 port map (a => a, b => b, c => c, d => d, sel => sel, y => y);

    process
        file expected : text open read_mode is "vhdl/1/tests/expected/Mux4Way16.cmp";
        variable row : line;
        variable a_v : std_logic_vector(15 downto 0);
        variable b_v : std_logic_vector(15 downto 0);
        variable c_v : std_logic_vector(15 downto 0);
        variable d_v : std_logic_vector(15 downto 0);
        variable sel_v : std_logic_vector(1 downto 0);
        variable want_y : std_logic_vector(15 downto 0);
        variable rows, failures : natural := 0;
    begin
        readline(expected, row); -- skip the header
        while not endfile(expected) loop
            readline(expected, row);
            next when row'length = 0;
            next_bits(row, a_v);
            next_bits(row, b_v);
            next_bits(row, c_v);
            next_bits(row, d_v);
            next_bits(row, sel_v);
            next_bits(row, want_y);
            a <= a_v;
            b <= b_v;
            c <= c_v;
            d <= d_v;
            sel <= sel_v;
            wait for 1 ns;
            rows := rows + 1;
            check("y", to_string(y), to_string(want_y), "a=" & to_string(a) & ", " & "b=" & to_string(b) & ", " & "c=" & to_string(c) & ", " & "d=" & to_string(d) & ", " & "sel=" & to_string(sel), failures);
        end loop;
        finish_test("mux4way16", rows, failures);
        wait;
    end process;
end architecture;
