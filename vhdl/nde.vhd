library IEEE;
use  IEEE.STD_LOGIC_1164.all;
use  IEEE.STD_LOGIC_ARITH.all;
use  IEEE.STD_LOGIC_UNSIGNED.all;
use  work.pck_constantes.all;


ENTITY NDE IS
	PORT(iniciar		: IN	STD_LOGIC;
		 clock			: IN	STD_LOGIC;		
		 depth			: OUT 	integer  range 0 to MAXV-1;
		 node 			: OUT 	integer  range 0 to MAXV-1);
END NDE;

ARCHITECTURE a OF NDE IS
	SIGNAL raizes	: TRaizes;
	SIGNAL state : integer range 0 to 15;

	SIGNAL nos : TArvores; 
	SIGNAL profundidades : TArvores;
	SIGNAL tamanho : TRaizes;
	SIGNAL i8, i64 : integer range 0 to 8191;
	SIGNAL operador: integer range 0 to 1;
	SIGNAL quantos : integer;

	SIGNAL k, x, w : integer range 0 to 63;
	SIGNAL diferenca : integer range 0 to 63;
	SIGNAL a, b : integer range 0 to 63;
	SIGNAL tree_origem, tree_destino: integer range 0 to 7;

BEGIN


Arvore : PROCESS (clock)
VARIABLE usado : TNodes;
VARIABLE p : TNodes;
VARIABLE pai : TNodes;
VARIABLE filho : TNodes;
VARIABLE proximo : TNodes;
VARIABLE i, j : integer range 0 to 63;
BEGIN
	IF ( clock'EVENT AND clock = '1')THEN
		j := 0;
		CASE state IS
			WHEN 0 =>
				--escolhendo as raízes
				IF i = 0 THEN
					nos(0,0) <= 0;
					profundidades(0,0) <= 1;
					usado(0) := 1;
					i := 1;
					j := 1;
				 
				ELSE
					IF (edges(0,j) = 0) THEN
						j := j+1;					
					ELSE

						nos(i,0) <= j;
						profundidades(i,j) <= 1;
						usado(j) := 1;
	
						IF i = MAXTREE-1 THEN
							quantos <= 8;
							state <= 1;
							k <= 0;
							proximo(0) := 8;
						END IF;
						
						i := i + 1;
					END IF ;

				END IF;
				
				tamanho(i) <= 1;
				
			WHEN 1 =>
				IF( edges( nos(k,pai(k)),proximo(k)  ) =  0 OR usado(proximo(k)) = 1) THEN
					IF (proximo(k) = 64) THEN
						proximo(k) := 1;
						pai(k):= pai(k)-1;
						p(k) := p(k)-1;
					END IF;
					proximo(k) := proximo(k)+1;
				ELSE
					state <= 2;
				END IF;
			
			WHEN 2 =>
				--gerando os filhos
				IF (quantos < MAXV) THEN
					nos(k,filho(k)) <= proximo(k);
					profundidades(k,filho(k)) <= p(k)+1;					
					pai(k) := filho(k);
					filho(k) := filho(k)+1;
					
					tamanho(k) <= tamanho(k) + 1;

					p(k) := p(k)+1;
					usado(j) := 1;

					quantos <= quantos + 1;
					IF k = MAXTREE-1 THEN
						k <= 0;
					ELSE
						k <= k+1;
					END IF;
					state <= 1;

				ELSE
					quantos <= 0;
					state <= 3;
				END IF;
			WHEN 3 =>
				i8 <= i8 + 2;
				tree_origem <= random8(i8);
				tree_destino <= random8(i8+1);

				a <= random64(i64) rem tamanho(tree_origem);
				
				b <= random64(i64+1) rem tamanho(tree_destino);
				
				diferenca <= profundidades(tree_destino,b) - profundidades(tree_origem,a) +1;
				
				x <= 1;
				state <= 4;
			WHEN 4 =>
				--contar todos os filhos de a
								
				if a+x = tamanho(tree_origem) or profundidades(tree_origem, a+x)<= profundidades(tree_origem, a)then
					state <= 5;
					w <= tamanho(tree_destino);
				else
					x <= x + 1;
				end if; 

			WHEN 5 =>
				--arrastar os nós de tree_destino
					nos(tree_destino, w + x) <= 
							nos(tree_destino, w);
					profundidades(tree_destino, w + x) <= 
							profundidades(tree_destino, w);

				if w = b then
					w <= 0;
--					if operador = 1 then
						state <= 6;
--					else
	--					state <= 7;
--					end if;
				else
					w <= w - 1;
				end if; 


			WHEN 6 =>
				--mover a e seus filhos para virarem filhos de b

					nos(tree_destino, b + w + 1) <= nos(tree_origem, a + w);
					profundidades(tree_destino, b + w + 1) <= profundidades(tree_origem, a + w) + diferenca;
	
				if w = x then
					w <= 0;
					state <= 10;
				else
					w <= w+1;
				end if; 
			
			WHEN 7 =>
				--mover os filhos de c
			
			WHEN 8 =>
				--mover os que estão entre c e a
				
			WHEN 9 =>
				--mover os filhos de a

			WHEN 10 =>
				--arrastar os nós de tree_origem 
				
				nos(tree_origem, a+w) <= nos(tree_origem, a + x + w);
				profundidades(tree_origem, a+w) <= profundidades(tree_origem, a + x + w);
				
				if w = x then
					i64 <= i64 + 2;
					w <= 0;
					state <= 3;
					tamanho(tree_origem) <= tamanho(tree_origem) - x;
					tamanho(tree_destino) <= tamanho(tree_destino) + x;
				else
					w <= w+1;
				end if; 

			WHEN OTHERS =>
--				__statement;
--				__statement;
		END CASE;

	END IF;
END PROCESS;

mostra : PROCESS(clock)
VARIABLE index : integer;
VARIABLE tree : integer;
BEGIN
	IF clock'event AND clock = '1' THEN
		IF index  < tamanho(tree) THEN
			index := index + 1;
		ELSE
			index := 0;
			IF index  < tamanho(tree) THEN
				tree := tree + 1;
			ELSE
				tree := 0;
			END IF;
		END IF;

		node <= nos(tree, index);
		depth <= profundidades(tree, index);
	END IF;
END PROCESS;

END a;

