-- Helpers for reading the course's .cmp files and reporting results
library ieee;
use ieee.std_logic_1164.all;
use std.textio.all;

package cmp_reader is
    procedure next_bits(row : inout line; bits : out std_logic_vector);
    procedure next_bits(row : inout line; value : out std_logic);
    procedure check(pin, got, want, inputs : in string; failures : inout natural);
    procedure finish_test(chip : in string; rows, failures : in natural);
end package;

package body cmp_reader is
    -- Reads the next 0s and 1s in the row, skipping spaces and '|'
    procedure next_bits(row : inout line; bits : out std_logic_vector) is
        variable c : character;
    begin
        for n in bits'range loop
            loop
                read(row, c);
                exit when c = '0' or c = '1';
            end loop;
            bits(n) := '1' when c = '1' else '0';
        end loop;
    end procedure;

    procedure next_bits(row : inout line; value : out std_logic) is
        variable bits : std_logic_vector(0 downto 0);
    begin
        next_bits(row, bits);
        value := bits(0);
    end procedure;

    procedure check(pin, got, want, inputs : in string; failures : inout natural) is
    begin
        if got /= want then
            failures := failures + 1;
            if failures <= 5 then -- the first few are enough to debug from
                write(output, "  " & inputs & ": " & pin & " is " & got & ", should be " & want & LF);
            end if;
        end if;
    end procedure;

    procedure finish_test(chip : in string; rows, failures : in natural) is
    begin
        if rows > 0 and failures = 0 then
            write(output, "PASS " & chip & " (" & to_string(rows) & " rows)" & LF);
        else
            write(output, "FAIL " & chip & " (" & to_string(failures) & " wrong outputs)" & LF);
        end if;
    end procedure;
end package body;
