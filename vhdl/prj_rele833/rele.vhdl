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
--		sinalcinco		: out integer range -16384 to 16383;
		freq	       	: out unsigned(7 downto 0); -- Resultado
		ampl	       	: out unsigned(7 downto 0); -- Resultado
		fase	       	: out unsigned(9 downto 0); -- Resultado
		
		status      	: out integer range 1 to TAMANHO_POPULACAO; -- Saida para debug
		estado 			: out std_logic_vector(2 downto 0);	-- Saida para debug	
	
		geracao         : out integer range 1 to NUMERO_GERACOES;  
--		diffatual		: out integer range 0 to 524287;
		menordiff		: out integer range 0 to 524287
	);

end RELE;

architecture RLF of RELE is
	
	-- bloco de declaracao de variaveis , funcoes e procedimentos
	type estado2 is (espera, inicializa, calcula, avalia, fim);
	type regsinal is array (0 to 13) of integer range -16384 to 16383;	
	type regmut is array (1 to 10) of integer range 1 to TAMANHO_POPULACAO;  
	
	signal enderpar  	: integer range 0 to 255;  -- signal enderpar  : integer range 0 to 255 := 0; 
	signal std  	 	: estado2; -- signal std  : estado :=inicializa;
	signal pop  	 	: tipo_populacao ; -- vetor contendo as duas populacoes 
	signal rgs 		 	: regsinal; -- registro para guardar os oito valores de sinal

	signal rgmt 		: regmut ; -- registrador para guardar os indices (da mutação) de crossover
	signal atual 		: integer range 0 to 1 := 0; -- informa qual é a população atual;
	signal prox 		: integer range 0 to 1 := 1; -- informa qual é a população atual;
	signal numger 		: integer range 1 to NUMERO_GERACOES ;-- numero de gerações
	signal tempo		: integer range 1 to 3000 ; --conta o tempo passado desde a última leitura de sinal
	
begin
	
	--60 ciclos de relogio para inicializar a população 	
	AG:process(clk,reset)

		variable i: integer range 1 to TAMANHO_POPULACAO + 1 ;
	
		variable rgt			: regsinal;
		variable aux 			: individuo ;
		variable melhor 		: individuo ;

		variable ind1, ind2		: integer range 1 to TAMANHO_POPULACAO + 1 ;
		variable soma 			: integer ;
		variable delta			: unsigned (7 downto 0);

		variable deltafase		: unsigned (9 downto 0);
		variable angulo			: unsigned(25 downto 0);
		variable auxsinal		: signed(19 downto 0);
		variable auxampl	: signed(9 downto 0);
	
		
	begin

		if reset = '1' then
			i := 1;
			std <= inicializa;
			melhor.aptidao := 262143;
			aux.aptidao := 262143;
			atual 	<= 0; 
			prox 	<= 1; 
				
		elsif (clk 'event and clk ='1') then -- sempre na subida do clock

			case (std) is
--===================================================================
--				INICIA, ESTADO = 0
--===================================================================
				when inicializa =>
					estado <= "000";
					pop(atual,i) <= aux;
					pop(prox,i) <= aux;

	      			if(melhor.aptidao > aux.aptidao) then
						melhor := aux;
					end if ;	
										
					aux.crom.freq := VFREQ(enderpar);
					aux.crom.ampl := VAMPL(enderpar);
					aux.crom.fase := VFASE(enderpar);
					
					if enderpar = 255 then
						enderpar <= 0;
					else	
						enderpar <= enderpar + 1;
					end if;
						
					if i = TAMANHO_POPULACAO then
						i := 1;
						std <= calcula;
					else	
						i := i + 1;
						std <= espera;
					end if;			
--===================================================================
--				ESPERA, ESTADO = 1
--===================================================================
				    when espera =>
						estado <= "001";
						std <= inicializa;

--===================================================================
--				AVALIAÇÃO_01, ESTADO = 2
--===================================================================
				when calcula =>
					estado <= "010";
					std <= avalia;
					pop(prox,i) <= aux;
	      			if(melhor.aptidao > aux.aptidao) then
						melhor := aux;
					end if ;	

--===================================================================
--				CROSSOVER, ESTADO = bla
--===================================================================

						if(pop(atual,rgmt(1)).aptidao < pop(atual,rgmt(2)).aptidao) then
							ind1 := rgmt(1);
						else
							ind1 := rgmt(2);
						end if;
						
						if(pop(atual,rgmt(3)).aptidao < pop(atual,rgmt(4)).aptidao) then
							ind2 := rgmt(3);
						else
							ind2 := rgmt(4);
						end if;
															
-------------------------------------- ampliude -------------------------------------------------
					
						if(pop(atual,ind1).crom.ampl > pop(atual,ind2).crom.ampl) then
							delta := pop(atual,ind1).crom.ampl - pop(atual,ind2).crom.ampl;
						else
							delta := pop(atual,ind2).crom.ampl - pop(atual,ind1).crom.ampl;
						end if;
					
						delta := SHR(delta,"1");
					
						soma := ind1 + ind2 ;
						
						if("="(delta,0)) then -- se delta e zero
							if ((rgmt(5) mod 2) = 0) then
								aux.crom.ampl := SHL(pop(atual,ind1).crom.ampl,"1111");
							else
						    	aux.crom.ampl := SHR(pop(atual,ind1).crom.ampl,"1111");
							end if;
						elsif(rgmt(5) < 7)then
							aux.crom.ampl := pop(atual,ind1).crom.ampl - delta;
						elsif(rgmt(5) < 13)then
							aux.crom.ampl := pop(atual,ind1).crom.ampl + delta;
						elsif(rgmt(5) < 19)then
							aux.crom.ampl := pop(atual,ind2).crom.ampl + delta;
						elsif(rgmt(5) < 25)then
							aux.crom.ampl := pop(atual,ind2).crom.ampl;
						else
							aux.crom.ampl := pop(atual,ind1).crom.ampl;
						end if ;
										
------------------------------------ frequencia --------------------------------------------------
					
						if(pop(atual,ind1).crom.freq > pop(atual,ind2).crom.freq) then
							delta := pop(atual,ind1).crom.freq - pop(atual,ind2).crom.freq;
						else
							delta := pop(atual,ind2).crom.freq - pop(atual,ind1).crom.freq;
						end if;
					
						delta := SHR(delta,"1");
					
						if("="(delta,0)) then -- se delta e zero
							if ((rgmt(6) mod 2) = 0) then
								aux.crom.freq := SHL(pop(atual,ind1).crom.freq,"1111");
							else
		 					    aux.crom.freq := SHR(pop(atual,ind2).crom.freq,"1111");
							end if;
						elsif(rgmt(6) < 7)then
							aux.crom.freq := pop(atual,ind1).crom.freq - delta;
						elsif(rgmt(6) < 13)then
							aux.crom.freq := pop(atual,ind1).crom.freq + delta;
						elsif(rgmt(6) < 19)then
							aux.crom.freq := pop(atual,ind2).crom.freq + delta;
						elsif(rgmt(6) < 25)then
							aux.crom.freq := pop(atual,ind2).crom.freq;
						else
							aux.crom.freq := pop(atual,ind1).crom.freq;
						end if ;
										
------------------------------------- angulo de fase -----------------------------------------------
					
						if(pop(atual,ind1).crom.fase > pop(atual,ind2).crom.fase) then
							deltafase := pop(atual,ind1).crom.fase - pop(atual,ind2).crom.fase;
						else
							deltafase := pop(atual,ind2).crom.fase - pop(atual,ind1).crom.fase;
						end if;

						deltafase := SHR(deltafase,"1");

						if("="(deltafase,0)) then -- se delta e zero
							if ((rgmt(7) mod 2) = 0) then
								aux.crom.fase := SHL(pop(atual,ind1).crom.fase,"1111");
							else
							    aux.crom.fase := SHR(pop(atual,ind2).crom.fase,"1111");
							end if;
						elsif(rgmt(7) < 7)then
							aux.crom.fase := pop(atual,ind1).crom.fase - deltafase;
						elsif(rgmt(7) < 13)then
							aux.crom.fase := pop(atual,ind1).crom.fase + deltafase;
						elsif(rgmt(7) < 19)then
							aux.crom.fase := pop(atual,ind2).crom.fase + deltafase;
						elsif(rgmt(7) < 25)then
							aux.crom.fase := pop(atual,ind2).crom.fase;
						else
							aux.crom.fase := pop(atual,ind1).crom.fase;
						end if ;

--===================================================================
--				MUTAÇÃO
--===================================================================
						if rgmt(8)<7 then
						    if rgmt(8)<4 then
						        aux.crom.ampl := aux.crom.ampl + 1;
						    else
						        aux.crom.ampl := aux.crom.ampl - 1;
						    end if; 
						end if;
						
						if rgmt(9)<7 then
						    if rgmt(9)<4 then
						        aux.crom.freq := aux.crom.freq + 1;
						    else
						        aux.crom.freq := aux.crom.freq - 1;
						    end if; 
						end if;

						if rgmt(10)<7 then
						    if rgmt(10)<4 then
						        aux.crom.fase := aux.crom.fase + 1;
						    else
						        aux.crom.fase := aux.crom.fase - 1;
						    end if; 
						end if;

--===================================================================
--				Avalia, ESTADO = 3
--===================================================================								
				when avalia =>
					
					estado <= "011"; 
					i := i+1;

				if(i <= TAMANHO_POPULACAO) then
						std <= calcula;
				else				
--===================================================================
--				SELEÇÃO
--===================================================================
					if (numger < NUMERO_GERACOES) then
						std <= calcula;
						numger <= numger + 1;
					else 
						std <= fim ;
					end if ;

					pop(prox,1) <= melhor;	--  elistismo
					i := 2;			
					atual <= prox;
					prox <= atual;

				end if ;
														
--===================================================================
--				FIM, ESTADO = 4
--===================================================================
				when fim => 
					estado <= "100"; 		
					if tempo = 3000 then
						std <= inicializa;
					end if;				
						
			end case ;
			aux.aptidao := 0;
			auxampl := aux.crom.ampl + "0001000000";

			for t in 0 to 13 loop
				rgt(t) := CONV_INTEGER(SHR(  (auxampl) * SENO(CONV_INTEGER(SHR(ANGBASE(t) + (FATOR(t) * aux.crom.freq),"10000") + aux.crom.fase)), "100"));

				if rgt(t) > rgs(t) then
   			    	aux.aptidao := aux.aptidao + rgt(t) - rgs(t);
				else
   			    	aux.aptidao := aux.aptidao + rgs(t)- rgt(t);
				end if;								
	--			rgl(t) := aux.aptidao;
			end loop;
			
			--sempre atualiza as saídas			
			freq   <= melhor.crom.freq;
			ampl   <= melhor.crom.ampl;
			fase   <= melhor.crom.fase;			

			geracao <= numger;
			status <= i;		

-- 			diffatual  <= aux.aptidao;			
			menordiff  <= melhor.aptidao;

		end if;			

	end process AG;
	
--===================================================================
--				Gera indices pseudo-aleatórios
--===================================================================    
    geraindices :process(clk, reset)
		variable aux : integer range 1 to 63 := 3 ;
  	    variable razao :integer range 1 to 8 := 2 ;
	begin
		if (clk 'event and clk ='0')then
			for k in 1 to 10 loop 
				rgmt(k) <= RAND(aux+k);
			end loop;
			aux :=aux + 10;
		end if ;
	end process geraindices;
	
--===================================================================
--				Gera indices pseudo-aleatórios
--===================================================================    
	timer :process(clk,reset)
	begin
		if (clk 'event and clk ='1')then
			tempo <= tempo + 1;
			if tempo = 3000 then
--				read <= 1;
			end if;
		end if;
		
		
	end process timer;

--===================================================================
--				Inicializa os registradores de sinal
--		O sinal deve ser alterado no arquivo de simulação
--===================================================================	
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
			rgs(7)<= rgs(8);  
			rgs(8)<= rgs(9);  
			rgs(9)<= rgs(10);  
			rgs(10)<= rgs(11);  
			rgs(11)<= rgs(12);  
			rgs(12)<= rgs(13);  
			rgs(13)<= CONV_INTEGER((SHL(sinal(11) & sinal(11) & sinal(11) & sinal,"10") + (sinal(11) & sinal(11) & sinal(11) & sinal))); --  alterar o valor no arquivo de simulaçao
--			sinalcinco<= CONV_INTEGER((SHL(sinal(11) & sinal(11) & sinal(11) & sinal,"10") + (sinal(11) & sinal(11) & sinal(11) & sinal))); --  alterar o valor no arquivo de simulaçao
		end if;

	end process incializa_sinal;
	
end RLF;
