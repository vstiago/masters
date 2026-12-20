-- Pacote Cromossomo 

library IEEE;
use IEEE.std_logic_1164.all; 
use IEEE.std_logic_arith.all;
use work.pck_constantes.all;

package pck_cromossomo is

	--type tipo_sinal is array (19 downto 0)of bit;
	--type tipo_amostra is array (0 to 7) of tipo_sinal;
	 
	type tipo_cromossomo is record
		freq   : unsigned(7 downto 0);  --endereco da frequencia
		ampl    : unsigned(7 downto 0);  -- endereco da amplitude
		fase : unsigned(9 downto 0);  -- endereco do angulo de fase 
	end record;
	
	type individuo is record
		crom : tipo_cromossomo;
		aptidao    : integer range 0 to 524287;-- maxima diferença entre o endereço do sinal amostrado e o sinal armazenado
	end record;
													--grande o suficiente para caber duas gerações
	type tipo_populacao is array (0 to 1, 1 to 30) of individuo;
	
end pck_cromossomo;
	