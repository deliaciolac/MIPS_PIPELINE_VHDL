----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.04.2025 11:09:47
-- Design Name: 
-- Module Name: MEM - Behavioral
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

entity MEM is
    Port ( MemWrite : in STD_LOGIC;
           AluResIn : in STD_LOGIC_VECTOR (31 downto 0);
           RD2 : in STD_LOGIC_VECTOR (31 downto 0);
           Clk : in STD_LOGIC;
           En : in STD_LOGIC;
           MemData : out STD_LOGIC_VECTOR(31 downto 0);
           AluResOut: out STD_LOGIC_VECTOR(31 downto 0)
           );
end MEM;

architecture Behavioral of MEM is

type mem_type is array (0 to 63) of std_logic_vector(31 downto 0);
signal MEM : mem_type := (2=>x"00000003", --adresa8
                           others => X"00000000");

signal Address: std_logic_vector(5 downto 0);
signal WriteData: std_logic_vector(31 downto 0);

begin
    WriteData <= RD2;
    Address <= AluResIn(7 downto 2);
    
    process(Clk)
    begin
        if rising_edge(Clk) then
            if En = '1' then
                if MemWrite = '1' then
                    MEM(conv_integer(Address)) <= WriteData;
                end if;
             end if;
        end if;
     end process;
     MemData <= MEM(conv_integer(Address));
     AluResOut <= AluResIn;              

end Behavioral;