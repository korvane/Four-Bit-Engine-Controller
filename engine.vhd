--korvan nameni
--12/3/2025
--counter based timeline
library ieee;
use ieee.std_logic_1164.all;

entity engine is
port(
clk, rst : in std_logic;
y3, y2, y1, y0 : out std_logic
);
end;

architecture moore of engine is
signal D, Q: integer range 0 to 20; -- next and current state voltages, requirements show 0-20
signal CNT : integer range 0 to 5000;
signal CLK5KHz : std_logic;
signal YBUS : std_logic_vector(3 downto 0) := "0000";
begin

--reg
-- Reset memory to 0 on command. Sample D when not reset.
-- To use process(all), ensure that VHDL 2008 is selected in settings.
process(all)
begin
-- asynchronous reset
if rst = '0' then Q <= 0; -- integers don’t have quotation marks
-- synchronous rising-edge sample
elsif rising_edge(clk) then Q <= D;
end if;
end process;


--nsl
-- I am writing integers to advance the next state.
D <= Q+1 when Q < 20 else 1;-- add one until final state


-- four-bit ignition control output bus: YBUS(3) = Y3, YBUS(2) = Y2, etc.
--output logic
YBUS <= B"1000" when Q > 0 and Q < 6 else
B"0100" when  Q < 11 and Q > 5 else
B"0010" when Q < 16 and Q > 10 else
B"0001" when Q < 21 and Q > 15 else
B"0000";
y3 <= YBUS(3);
y2 <= YBUS(2);
y1 <= YBUS(1);
y0 <= YBUS(0);

process(CLK)
begin
if rising_edge(CLK) then
CNT <= CNT+1;
if CNT = 5000 then
CLK5KHz <= not CLK5KHz;
CNT <= 0;
end if;
end if;
end process;

end;

