library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.all;

entity fsm_tb is end entity;
architecture test of fsm_tb is
    signal clk : std_logic := '0';
    signal reset : std_logic := '0';
    signal din, dout, r0,r1,r2,r3,r4,r5,r6,r7 : std_logic_vector(7 downto 0) := (others => '0');
    signal n,z,c,ov : std_logic;
    signal h0,h1,h2 : std_logic_vector(6 downto 0);
    type digits_t is array (0 to 9) of std_logic_vector(6 downto 0);
    constant digits : digits_t := ("1000000","1111001","0100100","0110000","0011001",
                                  "0010010","0000010","1111000","0000000","0010000");
begin
    dut: entity work.FSM port map(din,clk,reset,n,z,c,ov,dout,r0,r1,r2,r3,r4,r5,r6,r7,h0,h1,h2);
    process
        procedure cycle is
        begin
            clk <= '0'; wait for 10 ns;
            clk <= '1'; wait for 10 ns;
        end procedure;
        procedure check(a,b,l : natural) is
            variable expected : natural;
        begin
            reset <= '0'; cycle;
            assert dout = x"00" severity failure;
            reset <= '1'; cycle;
            din <= std_logic_vector(to_unsigned(a,8)); cycle;
            assert unsigned(r7) = a severity failure;
            din <= std_logic_vector(to_unsigned(b,8)); cycle;
            assert unsigned(r6) = b severity failure;
            din <= std_logic_vector(to_unsigned(l,8)); cycle;
            assert unsigned(r5) = l and unsigned(r4) = (a+b) mod 256 severity failure;
            cycle;
            assert unsigned(r4) = (a+b+l) mod 256 severity failure;
            cycle;
            assert unsigned(r4) = (2*(a+b+l)) mod 256 severity failure;
            cycle;
            expected := (4*(a+b+l)) mod 256;
            assert unsigned(dout) = expected and unsigned(r4) = expected severity failure;
            assert h0 = digits(expected mod 10) and h1 = digits((expected/10) mod 10)
                and h2 = digits(expected/100) severity failure;
        end procedure;
    begin
        check(2,3,4);
        check(0,0,0);
        check(21,21,21);
        check(64,0,0);
        check(255,255,255);
        report "Cinco sequencias verificadas";
        finish;
    end process;
end architecture;
