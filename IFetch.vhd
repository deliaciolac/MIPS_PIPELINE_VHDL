----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.04.2025 11:07:09
-- Design Name: 
-- Module Name: IFetch - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity IFetch is
    Port ( JumpAddress : in STD_LOGIC_VECTOR (31 downto 0);
           BranchAddress : in STD_LOGIC_VECTOR (31 downto 0);
           En : in STD_LOGIC;
           Rst : in STD_LOGIC;
           Clk : in STD_LOGIC;
           PCSrc: in std_logic;
           Jump: in std_logic;
           Pc4 : out STD_LOGIC_VECTOR (31 downto 0);
           Instruction : out STD_LOGIC_VECTOR (31 downto 0));
end IFetch;

architecture Behavioral of IFetch is

type rom_array is array(0 to 31) of std_logic_vector(31 downto 0);
signal mem_rom: rom_array:=(B"000000_00000_00000_00001_00000_100000",   --00 : 0000 0820, add &1, &0, &0; initializare nr=0
                            B"000000_00000_00000_00010_00000_100000",   --01: 0000 1020, add $2, $0, $0; initializare contor bucla i=0
                            B"001000_00000_00011_0000000000000011",     --02: 2003 0003, addi $3, $0, 3; salvez la adresa 3 numarul 3
                            B"001000_00000_00100_0000000000001010",     --03: 2004 000A, addi $4, $0, 10; salvez nr.max de iteratii=10
                            B"000000_00000_00000_00000_00000_100000",   --04 : 0000 0000, NoOp
                            B"000000_00000_00000_00101_00000_100000",   --05: 0000 2820, add $5, $0, $0; initializez indexul locatiei de memorie
                            B"000100_00010_00100_0000000000010001",     --06: 1044 0009, beq $2, $4, 17; verific daca s-a terminat bucla
                            B"000000_00000_00000_00000_00000_100000",   --07 : 0000 0000, NoOp
                            B"000000_00000_00000_00000_00000_100000",   --08 : 0000 0000, NoOp
                            B"000000_00000_00000_00000_00000_100000",   --09 : 0000 0000, NoOp
                            B"100011_00101_00110_0000000000001000",     --10: 8CA6 0008, lw $6, 8($5); incarc elementul curent
                            B"000100_00101_00011_0000000000000111",     --11: 10A3 0003, beq $6, $3, 7; verific daca elementul =3
                            B"000000_00000_00000_00000_00000_100000",   --12 : 0000 0000, NoOp
                            B"000000_00000_00000_00000_00000_100000",   --13 : 0000 0000, NoOp
                            B"000000_00000_00000_00000_00000_100000",   --14 : 0000 0000, NoOp
                            B"001000_00010_00010_0000000000000001",     --15: 2042 0001, addi $2, $2, 1; incrementez i
                            B"001000_00101_00101_0000000000000100",     --16: 20A5 0004, addi $5, $5,4;  merg la urmatorul element
                            B"000010_00000000000000000000000110",       --17: 0800 0005, j 6; salt catre inceputul buclei
                            B"000000_00000_00000_00000_00000_100000",   --18 : 0000 0000, NoOp
                            B"001000_00001_00001_0000000000000001",     --19: 2021 0001, addi $1, $1, 1;  incrementez contorul nr
                            B"001000_00010_00010_0000000000000001",     --20: 2042 0001, addi $2, $2,1; incrementez i
                            B"001000_00101_00101_0000000000000100",     --21: 20A5 0004, addi $5, $5, 4; merg la urmatorul element
                            B"000010_00000000000000000000000110",       --22: 0800 0005, j 6; salt catre inceputul buclei
                            B"000000_00000_00000_00000_00000_100000",   --23 : 0000 0000, NoOp
                            B"101011_00000_00001_0000000000000000",     --24: AC01 0000, sw $1, 0($0); stochez rezultatul in memorie
                             others=>x"00000000");
      
signal Q: std_logic_vector(31 downto 0);
signal D: std_logic_vector(31 downto 0);  
signal mux_out: std_logic_vector(31 downto 0);               
signal pc4_sum: std_logic_vector(31 downto 0);

begin

process(clk)
begin   
    if Rst = '1' then
        Q <= (others => '0');
    elsif rising_edge(clk) then
        if en = '1' then
            Q <= D;
        end if;
     end if;
 end process;
 pc4_sum <= 4 + Q;
 Pc4 <= pc4_sum;
 
 mux_out <= BranchAddress when PCSrc = '1' else pc4_sum;
 D <= JumpAddress when Jump = '1' else mux_out;
 Instruction <= mem_rom(conv_integer(Q(6 downto 2)));
 
 
end Behavioral;
