----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.04.2025 11:07:59
-- Design Name: 
-- Module Name: ID - Behavioral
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

entity ID is
    Port ( regwr : in std_logic;
           Instr : in STD_LOGIC_VECTOR (25 downto 0);
           wa : in std_logic_vector(4 downto 0);
           clk : in std_logic;
           En : in STD_LOGIC;
           ExtOp : in STD_LOGIC;
           wd : in std_logic_vector(31 downto 0);
           rd1 : out std_logic_vector(31 downto 0);
           rd2 : out std_logic_vector(31 downto 0);
           Ext_Imm : out STD_LOGIC_VECTOR (31 downto 0);
           func : out STD_LOGIC_VECTOR (5 downto 0);
           sa : out STD_LOGIC_VECTOR (4 downto 0);
           rt : out std_logic_vector(4 downto 0);
           rd : out std_logic_vector(4 downto 0));
end ID;

architecture Behavioral of ID is

type reg_array is array(0 to 31) of std_logic_vector(31 downto 0);
signal reg_file : reg_array:= (
others => X"00000000");

begin
    process(clk)
    begin
        if falling_edge(clk) then
            if En = '1' and regwr = '1' then
                reg_file(conv_integer(wa)) <= wd;
            end if;
        end if;
    end process;
    
    rd1 <= reg_file(conv_integer(Instr(25 downto 21)));
    rd2 <= reg_file(conv_integer(Instr(20 downto 16)));
    Ext_Imm(15 downto 0) <= Instr(15 downto 0);
    Ext_Imm(31 downto 16) <= (others => Instr(15)) when ExtOp = '1' else (others => '0');
    func <= Instr(5 downto 0);
    sa <= Instr(10 downto 6);
    rt <= Instr(20 downto 16);
    rd <= Instr(15 downto 11);
   
end Behavioral;

