library IEEE;

use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all;
use work.pck_constantes.all;
use work.pck_cromossomo.all;
--use work.std_logic_signed.all;

entity RELE is

	port(		
		sinal			: in  signed(11 downto 0);
		read 			: in  std_logic;
		clk  			: in  std_logic;
		reset			: in  std_logic;

		-- barramentos de entrada e saida do sinal amostrado e calculado--						
		freq			: out unsigned(23 downto 0); -- Resultado
		ampl			: out unsigned( 9 downto 0); -- Resultado
		fase			: out unsigned( 9 downto 0); -- Resultado
		
		geracao			: out integer range 0 to NUMERO_GERACOES;  
--		diffatual		: out integer range 0 to  8388607;
		menordiff		: out integer range 0 to  8388607;
		
		pronto			: out std_logic; --indica que os dados estão prontos no barramento
		proximo			: out std_logic  --indica que está na hora de andar com a janela

--		freqI			: out unsigned(23 downto 0); -- Resultado
--		freqII			: out unsigned(23 downto 0); -- Resultado
--		freqM			: out unsigned(23 downto 0) -- Resultado

	);

end RELE;

architecture RLF of RELE is
	
	-- bloco de declaracao de variaveis , funcoes e procedimentos
	type regsinal 		is array (0 to 14) of integer range -2048 to 2047;
	type regdiff		is array (0 to 14) of integer range 0 to 65535;
	type vetfreq		is array ( 0 to 14) of unsigned(23 downto 0);
	type TAux 			is array (0 to INDIVIDUOS_PARALELO) of individuo;
	type TInd 			is array (0 to INDIVIDUOS_PARALELO) of integer range 1 to TAMANHO_POPULACAO;
	type regrand		is array (0 to INDIVIDUOS_PARALELO, 1 to 10) of integer range 1 to TAMANHO_POPULACAO;
	
	
	signal enderpar  	: integer range 0 to 255;  -- signal enderpar  : integer range 0 to 255 := 0; 
	signal std  	 	: integer range 0 to 4; 			
	signal pop  	 	: tipo_populacao ; -- vetor contendo as duas populacoes 
	signal rgs 		 	: regsinal; -- registro para guardar os oito valores de sinal

	signal atual 		: integer range 0 to 1 := 0; -- informa qual é a população atual;
	signal prox 		: integer range 0 to 1 := 1; -- informa qual é a população atual;
	signal numger 		: integer range 0 to NUMERO_GERACOES ;-- numero de gerações
	
	signal freqs		: vetfreq;
	signal rgrand		: regrand;
	signal espera		: integer range 0 to 3;
begin
	
	--60 ciclos de relogio para inicializar a população 
	
AG:	process(clk,reset,read)

	variable i: integer range 1 to TAMANHO_POPULACAO + 1 ;

	variable rgt 			: regsinal;
	variable aux 			: TAux;
	variable melhor 		: individuo ;

	variable rgdiff			: regdiff;
	variable freq1,freq2,freq4: unsigned(23 downto 0);
	variable ind1, ind2		: TInd;
	--variable soma 			: integer ;

	variable deltafreq		: unsigned(23 downto 0);
	variable delta			: unsigned (9 downto 0);
	variable mediafreq		: unsigned(23 downto 0);
	variable media			: unsigned (9 downto 0);
		
begin

	if (reset = '1') or (read = '1') then
		i := 1;
		std <= 0;
		aux(0).freq := melhor.freq;
		aux(0).ampl := melhor.ampl;
		aux(0).fase := melhor.fase + 79; --aproximadamente a variação de fase entre uma janela e outra

		melhor.aptidao := 65535;
		
		atual 	<= 0; 
		prox 	<= 1; 
		numger  <= 0;
		
		pronto  <= '0';
			
	elsif (clk 'event and clk ='1') then 

		case (std) is
--=============================================================================
--				BUSCA, ESTADO = 0
--=============================================================================
		when 0 =>
--					estado <= "000";
			for k in 0 to INDIVIDUOS_PARALELO loop
				pop(atual,i+k) <= aux(k);
				pop(prox ,i+k) <= aux(k);

   	  			if(melhor.aptidao > aux(k).aptidao) then
					melhor := aux(k);
				end if ;

				if((i+k) > 1) then
					aux(k).freq := VFREQ(enderpar+k);
					aux(k).ampl := VAMPL(enderpar+k);
					aux(k).fase := VFASE(enderpar+k);
				end if;
			end loop;

			enderpar <= enderpar + INDIVIDUOS_PARALELO + 1;

			if i >= TAMANHO_POPULACAO then
				i := 2;
				std <= 2; -- calcula
			else
				i := i + INDIVIDUOS_PARALELO + 1;
				std <= 1; -- espera
			end if;
			espera <= 1;
				
--=============================================================================
--						ESPERA, ESTADO = 1
--=============================================================================
		when 1 =>
			espera <= espera - 1;
			if espera = 0 then
				std <= 0;
			end if;
			
--=============================================================================
--				AVALIAÇÃO 01, ESTADO = 2
--=============================================================================
		when 2 =>
			std <= 3;
			for k in 0 to INDIVIDUOS_PARALELO loop
				pop(prox,i+k) <= aux(k);
      			if(melhor.aptidao > aux(k).aptidao) then
					melhor := aux(k);
				end if ;

--=============================================================================
--								Torneio
--=============================================================================
				if(pop(atual,rgrand(k,1)).aptidao < pop(atual,rgrand(k,2)).aptidao) then
					ind1(k) := rgrand(k,1);
				else
					ind1(k) := rgrand(k,2);
				end if;

				if(pop(atual,rgrand(k,3)).aptidao < pop(atual,rgrand(k,4)).aptidao) then
					ind2(k) := rgrand(k,3);
				else
					ind2(k) := rgrand(k,4);
				end if;
			end loop;

--=============================================================================
--								Crossover
--=============================================================================
			when 3 =>
				std <=4;
--------------------------------- amplitude -----------------------------------
			for k in 0 to INDIVIDUOS_PARALELO loop
				if(pop(atual,ind1(k)).ampl > pop(atual,ind2(k)).ampl) then
					delta := pop(atual,ind1(k)).ampl - pop(atual,ind2(k)).ampl;
					media := pop(atual,ind2(k)).ampl + SHR(delta,"1");
				else
					delta := pop(atual,ind2(k)).ampl - pop(atual,ind1(k)).ampl;
					media := pop(atual,ind1(k)).ampl + SHR(delta,"1");
				end if;

				if(rgrand(k,5) < 7)then
					aux(k).ampl := media - delta;
				elsif(rgrand(k,5) < 13)then
					aux(k).ampl := media + delta;
				elsif(rgrand(k,5) < 19)then
					aux(k).ampl := media;
				elsif(rgrand(k,5) < 25)then
					aux(k).ampl := pop(atual,ind2(k)).ampl;
				else
					aux(k).ampl := pop(atual,ind1(k)).ampl;
				end if ;

-------------------------------- frequencia -----------------------------------
				if(pop(atual,ind1(k)).freq > pop(atual,ind2(k)).freq) then
					deltafreq := SHR(pop(atual,ind1(k)).freq - pop(atual,ind2(k)).freq,"1");
				else
					deltafreq := SHR(pop(atual,ind2(k)).freq - pop(atual,ind1(k)).freq,"1");
				end if;
				

				if(rgrand(k,6) < 7 )then
					aux(k).freq := pop(atual,ind1(k)).freq - deltafreq;
				elsif(rgrand(k,6) < 13 )then
					aux(k).freq := pop(atual,ind1(k)).freq + deltafreq;
				elsif(rgrand(k,6) < 19)then
					aux(k).freq := pop(atual,ind2(k)).freq + deltafreq;
				elsif(rgrand(k,6) < 25)then
					aux(k).freq := pop(atual,ind2(k)).freq;
				else
					aux(k).freq := pop(atual,ind1(k)).freq;
				end if ;

------------------------------ angulo de fase ---------------------------------
				if(pop(atual,ind1(k)).fase > pop(atual,ind2(k)).fase) then
					delta := pop(atual,ind1(k)).fase - pop(atual,ind2(k)).fase;
					media := pop(atual,ind2(k)).fase + SHR(delta,"1");
				else
					delta := pop(atual,ind2(k)).fase - pop(atual,ind1(k)).fase;
					media := pop(atual,ind1(k)).fase + SHR(delta,"1");
				end if;

				if(rgrand(k,7) < 7)then
					aux(k).fase := media - delta;
				elsif(rgrand(k,7) < 13)then
					aux(k).fase := media + delta;
				elsif(rgrand(k,7) < 19)then
					aux(k).fase := media;
				elsif(rgrand(k,7) < 25)then
					aux(k).fase := pop(atual,ind2(k)).fase;
				else
					aux(k).fase := pop(atual,ind1(k)).fase;
				end if ;

--=============================================================================
--								MUTAÇÃO
--=============================================================================
				if rgrand(k,8)<7 then
				    if rgrand(k,8)<4 then
				        aux(k).ampl := aux(k).ampl + 1;
				    else
				        aux(k).ampl := aux(k).ampl - 1;
				    end if; 
				end if;

				if rgrand(k,9)<7 then
				    if rgrand(k,9)<4 then
				        aux(k).freq := aux(k).freq + 256;
				    else
				        aux(k).freq := aux(k).freq - 256;
				    end if; 
				end if;

				if rgrand(k,10)<7 then
				    if rgrand(k,10)<4 then
				        aux(k).fase := aux(k).fase + 1;
				    else
				        aux(k).fase := aux(k).fase - 1;
				    end if;
				end if;

			end loop;
			espera <= 1;

--=============================================================================
--							Avalia, ESTADO = 3
--=============================================================================
		when 4 =>
			espera <= espera - 1;
			
			if espera = 0 then					
				i := i + INDIVIDUOS_PARALELO + 1;

				std <= 2; -- calcula
				if(i >= TAMANHO_POPULACAO) then
--=============================================================================
--								SELEÇÃO
--=============================================================================
					numger <= numger + 1;

					pop(prox,1) <= melhor;	--elistismo
					i := 2;
					atual <= prox;
					prox <= atual;
				end if;
			end if;	
			
		end case;

		for k in 0 to INDIVIDUOS_PARALELO loop

			if aux(k).ampl < A_MIN then 
				aux(k).ampl := A_MIN;
			end if;

			if aux(k).freq > F_MAX then 
				aux(k).freq := F_MED;
			elsif aux(k).freq < F_MIN then 
				aux(k).freq := F_MED;
			end if;

								
			freq4 := SHR(aux(k).freq,"01");
			freq2 := SHR(freq4,"01");
			freq1 := SHR(freq2,"01");
				
			freqs(0) <= x"000000";
			freqs(1) <= freq1;
			freqs(2) <= freq2;
			freqs(3) <= freq2+freq1;
			freqs(4) <= freq4;
			freqs(5) <= freq4+freq1;
			freqs(6) <= freq4+freq2;
			freqs(7) <= freq4+freq2+freq1;
			freqs(8) <= aux(k).freq;
			freqs(9) <= aux(k).freq+freq1;
			freqs(10)<= aux(k).freq+freq2;
			freqs(11)<= aux(k).freq+freq2+freq1;
			freqs(12)<= aux(k).freq+freq4;
			freqs(13)<= aux(k).freq+freq4+freq1;
			freqs(14)<= aux(k).freq+freq4+freq2;
			
			aux(k).aptidao := 0;

			for t in 0 to 14 loop
				rgt(t) := CONV_INTEGER(SHR(aux(k).ampl * SENO(CONV_INTEGER(SHR(freqs(t),"1110") + aux(k).fase)), "1000"));
				

				if rgt(t) > rgs(t) then
					rgdiff(t) := rgt(t) - rgs(t);
				else
					rgdiff(t) := rgs(t) - rgt(t);
				end if;
			end loop;
			
			aux(k).aptidao := 	  rgdiff( 0) + rgdiff( 1) + rgdiff( 2) + rgdiff( 3)
								+ rgdiff( 4) + rgdiff( 5) + rgdiff( 6) + rgdiff( 7)
								+ rgdiff( 8) + rgdiff( 9) + rgdiff(10) + rgdiff(11)
								+ rgdiff(12) + rgdiff(13) + rgdiff(14);
		end loop;



		geracao <= numger;
-- 		diffatual  <= aux(0).aptidao;			
		menordiff  <= melhor.aptidao;
			
		if(numger = NUMERO_GERACOES - 2 ) then
			--sempre atualiza as saídas
			freq   <= melhor.freq;
			ampl   <= melhor.ampl;
			fase   <= melhor.fase;
		elsif(numger = NUMERO_GERACOES - 1) then
			pronto <= '1';			
		end if;
	end if;
			
end process AG;
	
--=============================================================================
--				Gera indices pseudo-aleatórios
--=============================================================================
geraindice	: process(clk)
	variable indice : integer range 0 to 8191;
begin
	if (clk 'event and clk = '0')then
		for i in 0 to INDIVIDUOS_PARALELO loop
			for j in 1 to 10 loop
				rgrand(i,j) <= RAND(indice);
				indice := indice + 1;
			end loop;
		end loop;
	end if;
end process geraindice;

--=============================================================================
--				Inicializa os registradores de sinal
--=============================================================================
incializa_sinal:process(read)
begin
	if (read 'event and read = '1')then
		rgs(0)<= rgs(1); 
		rgs(1)<= rgs(2);  
		rgs(2)<= rgs(3);  
		rgs(3)<= rgs(4);  
		rgs(4)<= rgs(5);  
		rgs(5)<= rgs(6);  
		rgs(6)<= rgs(7);  
		rgs(7)  <= rgs(8);  
		rgs(8)  <= rgs(9);  
		rgs(9)  <= rgs(10);  
		rgs(10) <= rgs(11);  
		rgs(11) <= rgs(12);  
		rgs(12) <= rgs(13);  
		rgs(13) <= rgs(14);  
		rgs(14) <= CONV_INTEGER(sinal);
	end if;

end process incializa_sinal;

end RLF;

