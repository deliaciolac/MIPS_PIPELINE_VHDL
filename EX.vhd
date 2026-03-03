----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.04.2025 11:08:53
-- Design Name: 
-- Module Name: EX - Behavioral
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
use IEEE.numeric_std.ALL;
use IEEE.std_logic_unsigned.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity EX is
    Port ( RD1 : in STD_LOGIC_VECTOR (31 downto 0);
           ALUSrc : in STD_LOGIC;
           RD2 : in STD_LOGIC_VECTOR (31 downto 0);
           Ext_Imm : in STD_LOGIC_VECTOR (31 downto 0);
           sa : in STD_LOGIC_VECTOR (4 downto 0);
           func : in STD_LOGIC_VECTOR (5 downto 0);
           ALUOp : in STD_LOGIC_VECTOR (2 downto 0);
           PC_plus_4 : in STD_LOGIC_VECTOR (31 downto 0);
           rt: in std_logic_vector(4 downto 0);
           rd: in std_logic_vector(4 downto 0);
           regDst: in std_logic;
           rWA: out std_logic_vector(4 downto 0);
           Zero : out STD_LOGIC;
           AluRes : out STD_LOGIC_VECTOR (31 downto 0);
           gtz: out std_logic;
           BranchAddress : out STD_LOGIC_VECTOR (31 downto 0));
end EX;

architecture Behavioral of EX is
signal AluCtrl : std_logic_vector(2 downto 0);
signal A: std_logic_vector(31 downto 0);
signal B: std_logic_vector(31 downto 0);
signal C: std_logic_vector(31 downto 0);
signal Z: std_logic;

begin

A <= RD1;
B <= Ext_Imm when ALUSrc = '1' else RD2;
    ALUControl: process(AluOp, func)
                begin
                    case AluOp is
                        when "010" => 
                            case func is
                                when "100000" => AluCtrl <= "010";
                                when "100010" => AluCtrl <= "110";
                                when "100100" => AluCtrl <= "000";
                                when "001000" => AluCtrl <= "111";
                                when "000000" => AluCtrl <= "000";
                                when "100101" => AluCtrl <= "100";
                                when "000010" => AluCtrl <= "101";
                                when "000011" => AluCtrl <= "001";
                                when "100110" => AluCtrl <= "011";
                                when others => AluCtrl <= (others => 'X');
                             end case;
                          when "000" => AluCtrl <= "010";
                          when "001" => AluCtrl <= "110";
                          when others => AluCtrl <= (others => 'X');
                       end case;
                    end process;
                    
                    process(A, B, AluCtrl, sa)
                    begin   
                       case AluCtrl is
                            when "010" => C <= A + B;
                            when "110" => C <= A - B;
                            when "100" => C <= A or B;
                            when "000" => C <= A and B;
                            when "011" => C <= to_stdlogicvector(to_bitvector(B) sll conv_integer(sa));
                            when "101" => C <= to_stdlogicvector(to_bitvector(B) srl conv_integer(sa));
                            when "001" => C <= to_stdlogicvector(to_bitvector(B) sra conv_integer(sa));
                            when "111" => if signed(A) < signed(B) then C <= x"00000001";
                                                                   else C <= x"00000000";
                                          end if;
                            when others => C <= (others => 'X');
                        end case;
                     end process;
                     
    Z <= '1' when C = x"00000000" else '0';
    AluRes <= C;
    Zero <= Z;
    GTZ <= (not C(31))and (not Z);
    BranchAddress <= PC_plus_4 + (Ext_Imm(29 downto 0) & "00");
    rWA <= rd when RegDst = '1' else rt;
    
end Behavioral;

