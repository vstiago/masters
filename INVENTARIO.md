# Inventário do Diretório `masters/`

Repositório público organizado consolidando o código-fonte, dissertação, apresentações, artigos e relatórios de Iniciação Científica do mestrado (2006–2014).

- **Arquivos versionados no Git (excluindo este índice):** 397 arquivos, 84.52 MB
- **Build preservado:** `Makefile`, `README`, `src/`, `bin/`, `obj/` e `data/phase_{a,b,c}.mif` permaneceram intactos.

## Estrutura Versionada

| Caminho | Arquivos | Tamanho (MB) | Descrição |
| --- | ---: | ---: | --- |
| `.gitignore` | 1 | 0.00 | Regras para ignorar artefatos de build, temporários e arquivos restritos/de terceiros. |
| `bin/` | 1 | 0.00 | Diretório de saída do binário compilado (`bin/aemt`), mantido via `.gitkeep`. |
| `data/` | 63 | 38.42 | Sinais trifásicos `.mif` (`phase_a/b/c.mif`), casos AGDMO (`agdmo-20/`, `agdmo-5/`), gráficos (`plots-agdmo/`) e simulações de maio/2014 (`simulations-2014/`). |
| `ic-fapesp/` | 13 | 4.11 | Iniciação Científica (2006–2008): projetos e relatórios finais FAPESP (`bolsa-1-2006-2007/`, `bolsa-2-2007-2008/`) e SIICUSP/apresentações. |
| `Makefile` | 1 | 0.00 | Arquivo de build do `aemt` (`make`). |
| `obj/` | 1 | 0.00 | Diretório de saída dos objetos compilados (`obj/*.o`), mantido via `.gitkeep`. |
| `papers/` | 84 | 26.78 | Artigos organizados por evento/periódico: `2007-iecon/`, `2008-2009-reconfig/`, `2012-ieee-smart-grid/`, `2012-wtd/` e `2013-ieee-multiobjective/`. |
| `README` | 1 | 0.00 | Documentação original do código em C (preservada intacta). |
| `README.md` | 1 | 0.01 | Visão geral detalhada do repositório, algoritmo `aemt`, compilação, dissertação e publicações. |
| `scripts/` | 20 | 0.03 | Scripts auxiliares: `gnuplot/`, `run-aemt.sh` e `geramif.c`. |
| `src/` | 6 | 0.01 | Código-fonte C do algoritmo evolutivo (`aemt`), preservado para compilação com `make`. |
| `thesis/` | 195 | 12.57 | Dissertação revisada de nov/2013 (`dissertaçãoTVS.pdf`), fonte LaTeX limpa (`latex/`), qualificação (`qualificacao/`) e defesa (`defesa/`). |
| `vhdl/` | 10 | 2.58 | Implementação VHDL/FPGA, incluindo `rele.vhdl`, `rele_2011.vhdl`, `prj_rele833/`, `prj_rele_Serial_ok.qar`, `nde.vhd`, `prj_rele.qpf`, `ReleDesc.odt` e `vhdls.rar`. |

## O que ficou fora do repositório público

- **Referências e PDFs de editora:** a pasta `references/`, versões finais de editora com restrição de copyright e rascunhos internos de revisão são mantidos apenas localmente via `.gitignore` (ver nota em `papers/2012-ieee-smart-grid/README.md`).
- **Artefatos de build e temporários:** binários em `bin/`, objetos em `obj/`, auxiliares LaTeX e arquivos temporários do Office/SO.
- **Limpeza histórica:** duplicatas exatas, rascunhos intermediários, trabalhos de disciplinas, burocracia/CFPs e arquivos temporários de e-mail foram descartados na consolidação.
