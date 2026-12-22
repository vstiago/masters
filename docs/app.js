(function () {
  "use strict";

  var TRANSLATIONS = {
    pt: {
      pageTitle:
        "Algoritmos Evolutivos para Estimação de Frequência e Fase em FPGAs — Mestrado ICMC-USP (2006–2014)",
      pageDesc:
        "Arquivo de referência da dissertação de mestrado de Tiago Vieira da Silva no ICMC-USP sobre algoritmos evolutivos multiobjetivos (AEMT) e paralelização em FPGAs para estimação de frequência e fase em sistemas elétricos.",
      navAbstract: "Resumo",
      navMethod: "Método",
      navDocs: "Documentos",
      navPubs: "Publicações",
      navCode: "Código",
      eyebrow: "ICMC-USP · São Carlos, Brasil · 2006–2014",
      title:
        "Algoritmos evolutivos como estimadores de frequência e fase de sinais elétricos",
      subtitle: "Métodos multiobjetivos e paralelização em FPGAs",
      metaAuthorLabel: "Autor",
      metaAdvisorLabel: "Orientador",
      metaInstitutionLabel: "Instituição",
      metaInstitutionValue:
        "ICMC-USP — Instituto de Ciências Matemáticas e de Computação",
      metaDefenseLabel: "Defesa",
      metaDefenseValue: "Setembro de 2013 (versão revisada: nov. 2013)",
      linkThesisPdf: "Dissertação (PDF)",
      linkUspRecord: "Registro oficial (BDTD-USP)",
      linkGithub: "Repositório no GitHub",
      archiveNote:
        "Nota de arquivo: esta página serve apenas como referência histórica e catálogo de acesso à dissertação de mestrado, ao código-fonte (C e VHDL), aos artigos e aos relatórios de Iniciação Científica (FAPESP) desenvolvidos entre 2006 e 2014.",
      abstractHeading: "Resumo",
      abstractText:
        "Este trabalho propõe o desenvolvimento de Algoritmos Evolutivos (AEs) para estimação dos parâmetros que modelam sinais elétricos (frequência, fase e amplitude) em tempo real. A abordagem proposta busca robustez a ruídos e harmônicos em sinais distorcidos, como os causados por faltas na rede elétrica. Enquanto AEs implementados em software não atingem respostas em tempo real para aplicações como relé de frequência ou Unidade de Medição Fasorial (PMU), o desenvolvimento em FPGA permite paralelizar o cálculo da estimação em hardware. Além disso, demonstra-se que AEs multiobjetivos conseguem extrair informações não evidentes das três fases do sistema e estimar os parâmetros adequadamente mesmo quando as estimativas individuais por fase divergem entre si. Os resultados experimentais indicam superioridade do método proposto em relação ao estimador baseado em transformada de Fourier para determinação de frequência e fase.",
      methodHeading: "Visão Técnica e Figuras",
      methodIntro:
        "A pesquisa combinou duas frentes complementares: a formulação de um algoritmo evolutivo multiobjetivo com tabelas (AEMT) para análise trifásica e a tradução do estimador para lógica digital em ponto fixo visando execução paralela em FPGA.",
      pillar1Title: "Janela deslizante e inércia",
      pillar1Text:
        "Estima frequência (55–65 Hz), fase e amplitude sobre janelas consecutivas de 16 amostras (769,23 Hz), com regularização baseada na inércia física de geradores (H = 3) para limitar saltos entre janelas.",
      pillar2Title: "AEMT trifásico (4 tabelas)",
      pillar2Text:
        "Avalia quatro populações simultâneas — Fases A, B, C e uma tabela agregada (Σ) — com 5 indivíduos por tabela ao longo de 5.000 gerações, preservando consenso mesmo sob faltas assimétricas.",
      pillar3Title: "Ponto fixo e hardware FPGA",
      pillar3Text:
        "A implementação em C (aemt) utiliza aritmética inteira e deslocamento de bits (P_FREQ = 30, P_AMPL = 16, P_FASE = 16), espelhando o circuito em VHDL (DataInput → Relé → Send80bits).",
      fig1Caption:
        "Fig. 1 — Janela deslizante aplicada às amostras discretas de tensão para estimação contínua dos parâmetros do sinal.",
      fig2Caption:
        "Fig. 2 — Fluxo evolutivo do AEMT com quatro populações (Fases A, B, C e agregada Σ) nas etapas de seleção, cruzamento/mutação e avaliação.",
      fig3Caption:
        "Fig. 3 — Arquitetura em blocos do relé de frequência implementado em FPGA (DataInput, núcleo Relé e transmissão serial Send80bits).",
      fig4Caption:
        "Fig. 4 — Comparação de estimação de frequência entre referência ATP, AG-FPGA e relé comercial, com faixa de erro de 0,2%.",
      docsHeading: "Dissertação, Defesa e Iniciação Científica",
      docThesisTitle: "Dissertação de Mestrado (versão revisada)",
      docThesisDesc:
        "Texto completo revisado em novembro de 2013, acompanhado do código-fonte LaTeX limpo e das figuras originais.",
      docThesisLinkPdf: "PDF da dissertação",
      docThesisLinkLatex: "Fonte LaTeX",
      docThesisLinkUsp: "BDTD-USP",
      docDefenseTitle: "Apresentação de Defesa",
      docDefenseDesc:
        "Slides utilizados na defesa (setembro de 2013), resumo e animações GIF ilustrando a evolução das gerações.",
      docDefenseLinkDir: "Pasta thesis/defesa/",
      docDefenseLinkSlides: "Slides (defesa_tvs.odp)",
      docDefenseLinkAnim: "Animações (exemplo/)",
      docQualTitle: "Exame de Qualificação",
      docQualDesc:
        "Plano de pesquisa, texto de qualificação e apresentação de slides.",
      docQualLinkPdf: "Texto (QualificaçãoTVS.pdf)",
      docQualLinkPlan: "Plano de pesquisa (PDF)",
      docQualLinkDir: "Pasta thesis/qualificacao/",
      docIcTitle: "Iniciação Científica — FAPESP e SIICUSP",
      docIcDesc:
        "Trabalhos de graduação que deram origem à implementação em FPGA e aos algoritmos evolutivos para relés de frequência (processos FAPESP 2006/04290-0 e 2007/05578-0).",
      docIcLinkB1: "Bolsa 1 (2006–2007)",
      docIcLinkB2: "Bolsa 2 (2007–2008)",
      docIcLinkSiicusp: "SIICUSP e apresentações",
      pubsHeading: "Publicações",
      pubsPublishedSub: "Artigos publicados (IEEE / ISAP)",
      pub1Note:
        "Por política de copyright da IEEE, o PDF final da editora não está versionado no repositório (disponível no IEEE Xplore, documento 06203393).",
      pubsArchivedSub: "Manuscritos e materiais arquivados em papers/",
      archived1: "Artigo IECON 2007 e documento descritivo FPGA/AG.",
      archived2: "Artigo ReConFig 2008/2009 (PDF em inglês).",
      archived3:
        "Workshop de Teses e Dissertações do ICMC (WTD 2012) — paperTVS.pdf.",
      archived4:
        "Submissão multiobjetiva (SilvaTV_IEEE2013.pdf), fontes LaTeX e planilha comparativa.",
      codeHeading: "Código-Fonte e Estrutura do Repositório",
      codeIntro:
        "O estimador em C (aemt) foi originalmente desenvolvido e testado em Linux e continua compilável via Make com os arquivos de entrada trifásicos preservados em data/.",
      buildLabel: "Compilação e execução (C)",
      tablePath: "Caminho",
      tableDesc: "Conteúdo",
      rowSrc: "Código-fonte C do estimador evolutivo AEMT (main.c, ga.c, data.c, definitions.h).",
      rowVhdl: "Implementações VHDL/FPGA do relé de frequência (rele.vhdl, rele_2011.vhdl, projetos Quartus).",
      rowData: "Formas de onda trifásicas (.mif), casos AGDMO, gráficos de resultado e simulações de 2014.",
      rowScripts: "Utilitário geramif.c, script de execução run-aemt.sh e scripts Gnuplot.",
      rowThesis: "Dissertação em PDF, fontes LaTeX, qualificação e slides/animações da defesa.",
      rowPapers: "Artigos, manuscritos, figuras e fontes organizados por evento/periódico (2007–2013).",
      rowIc: "Propostas e relatórios FAPESP (2006–2008), pôsteres e resumos do SIICUSP.",
      citeHeading: "Referência Bibliográfica (BibTeX)",
      copyBtn: "Copiar",
      copiedBtn: "Copiado",
      lightboxClose: "Fechar",
      footerLeft: "Tiago Vieira da Silva · Arquivo de Mestrado (ICMC-USP, 2006–2014)",
      footerRepo: "Repositório GitHub",
      footerInventory: "Inventário",
      footerPortal: "vstiago.github.io",
      themeToggleLabel: "Alternar tema claro/escuro",
      navAria: "Navegação principal",
      fig1Alt: "Janela deslizante aplicada a amostras discretas de sinal senoidal",
      fig2Alt: "Fluxo do Algoritmo Evolutivo Multiobjetivo com Tabelas (AEMT)",
      fig3Alt: "Diagrama de blocos do relé de frequência em FPGA",
      fig4Alt: "Comparação de estimação de frequência entre ATP, AG-FPGA e relé comercial",
    },
    en: {
      pageTitle:
        "Evolutionary Algorithms for Frequency & Phase Estimation in FPGAs — Master's Archive (ICMC-USP, 2006–2014)",
      pageDesc:
        "Archival reference page for Tiago Vieira da Silva's Master's research at ICMC-USP on multi-objective evolutionary algorithms (AEMT) and FPGA parallelization for power-system frequency and phase estimation.",
      navAbstract: "Abstract",
      navMethod: "Method",
      navDocs: "Documents",
      navPubs: "Publications",
      navCode: "Code",
      eyebrow: "ICMC-USP · São Carlos, Brazil · 2006–2014",
      title:
        "Evolutionary Algorithms for Frequency and Phase Estimation of Electrical Signals",
      subtitle: "Multi-objective methods and FPGA parallelization",
      metaAuthorLabel: "Author",
      metaAdvisorLabel: "Advisor",
      metaInstitutionLabel: "Institution",
      metaInstitutionValue:
        "ICMC-USP — Institute of Mathematical and Computer Sciences",
      metaDefenseLabel: "Defense",
      metaDefenseValue: "September 2013 (revised edition: Nov 2013)",
      linkThesisPdf: "Dissertation (PDF, PT)",
      linkUspRecord: "Official USP Record",
      linkGithub: "GitHub Repository",
      archiveNote:
        "Archive note: this page is a static historical reference indexing the Master's dissertation, C and VHDL source code, published papers, and preceding FAPESP undergraduate research developed between 2006 and 2014.",
      abstractHeading: "Abstract",
      abstractText:
        "This work investigates the development of Evolutionary Algorithms (EAs) for real-time estimation of fundamental electrical signal parameters (frequency, phase, and amplitude). The proposed approach is designed to remain robust to noise and harmonics in distorted waveforms, such as those caused by power-grid faults. While software implementations of EAs cannot meet real-time constraints required for frequency relays or Phasor Measurement Units (PMUs), parallelizing the estimator on an FPGA makes hardware real-time signal analysis feasible. Furthermore, multi-objective EAs extract non-obvious information across all three phases of the power system, producing accurate estimates even when individual phase estimates diverge. Experimental results show improved accuracy over Fourier-transform-based estimators for frequency and phase determination.",
      methodHeading: "Technical Overview & Figures",
      methodIntro:
        "The research combined two complementary directions: a Multi-objective Evolutionary Algorithm with Tables (AEMT) for three-phase analysis, and a fixed-point digital hardware architecture targeting parallel execution on FPGAs.",
      pillar1Title: "Sliding window & inertia",
      pillar1Text:
        "Estimates frequency (55–65 Hz), phase, and amplitude over consecutive 16-sample windows (769.23 Hz), regularized by physical generator inertia (H = 3) to bound window-to-window jumps.",
      pillar2Title: "Three-phase AEMT (4 tables)",
      pillar2Text:
        "Maintains four simultaneous populations — Phases A, B, C, and an aggregate table (Σ) — with 5 individuals per table over 5,000 generations, preserving consensus during asymmetric faults.",
      pillar3Title: "Fixed-point & FPGA hardware",
      pillar3Text:
        "The C implementation (aemt) uses integer bit-shift arithmetic (P_FREQ = 30, P_AMPL = 16, P_FASE = 16), mirroring the VHDL relay pipeline (DataInput → Relé → Send80bits).",
      fig1Caption:
        "Fig. 1 — Sliding window applied to discrete voltage samples for continuous estimation of signal parameters.",
      fig2Caption:
        "Fig. 2 — AEMT evolutionary workflow across four population tables (Phases A, B, C, and aggregate Σ) through selection, crossover/mutation, and evaluation.",
      fig3Caption:
        "Fig. 3 — Block architecture of the FPGA frequency relay (DataInput, Relé core, and Send80bits serial output).",
      fig4Caption:
        "Fig. 4 — Frequency estimation comparison between ATP reference, AG-FPGA, and a commercial relay within a 0.2% error band.",
      docsHeading: "Dissertation, Defense & Undergraduate Research",
      docThesisTitle: "Master's Dissertation (revised edition)",
      docThesisDesc:
        "Full revised dissertation from November 2013 (in Portuguese, with English abstract), accompanied by cleaned LaTeX sources and original figures.",
      docThesisLinkPdf: "Dissertation PDF",
      docThesisLinkLatex: "LaTeX Source",
      docThesisLinkUsp: "USP Digital Library",
      docDefenseTitle: "Defense Presentation",
      docDefenseDesc:
        "Defense slides (September 2013), summary, and animated GIF examples illustrating convergence across generations.",
      docDefenseLinkDir: "thesis/defesa/ folder",
      docDefenseLinkSlides: "Slides (defesa_tvs.odp)",
      docDefenseLinkAnim: "Animations (exemplo/)",
      docQualTitle: "Qualification Exam",
      docQualDesc:
        "Research proposal, qualification text, and presentation slides (2010–2011).",
      docQualLinkPdf: "Text (QualificaçãoTVS.pdf)",
      docQualLinkPlan: "Research Plan (PDF)",
      docQualLinkDir: "thesis/qualificacao/ folder",
      docIcTitle: "Undergraduate Research — FAPESP & SIICUSP",
      docIcDesc:
        "Earlier undergraduate work that laid the foundation for the FPGA implementation and evolutionary frequency-relay algorithms (FAPESP grants 2006/04290-0 and 2007/05578-0).",
      docIcLinkB1: "Grant 1 (2006–2007)",
      docIcLinkB2: "Grant 2 (2007–2008)",
      docIcLinkSiicusp: "SIICUSP & presentations",
      pubsHeading: "Publications",
      pubsPublishedSub: "Published Articles (IEEE / ISAP)",
      pub1Note:
        "Per IEEE copyright policy, the publisher's final PDF is omitted from this public repository (available on IEEE Xplore, document 06203393).",
      pubsArchivedSub: "Archived Manuscripts & Materials in papers/",
      archived1: "IECON 2007 paper and FPGA/GA technical description document.",
      archived2: "ReConFig 2008/2009 article PDF (in English).",
      archived3:
        "ICMC Workshop of Theses and Dissertations (WTD 2012) — paperTVS.pdf.",
      archived4:
        "Multi-objective IEEE submission (SilvaTV_IEEE2013.pdf), LaTeX sources, and comparison spreadsheet.",
      codeHeading: "Source Code & Repository Structure",
      codeIntro:
        "The C estimator (aemt) was originally developed and tested on Linux and builds directly with Make using the three-phase sample waveforms preserved in data/.",
      buildLabel: "Build & Run (C)",
      tablePath: "Path",
      tableDesc: "Contents",
      rowSrc: "C source code for the AEMT evolutionary estimator (main.c, ga.c, data.c, definitions.h).",
      rowVhdl: "VHDL/FPGA implementations of the frequency relay (rele.vhdl, rele_2011.vhdl, Quartus projects).",
      rowData: "Three-phase input waveforms (.mif), AGDMO test cases, result plots, and 2014 simulations.",
      rowScripts: "Waveform converter (geramif.c), example pipeline script (run-aemt.sh), and Gnuplot scripts.",
      rowThesis: "Revised dissertation PDF, LaTeX source, qualification documents, and defense slides/animations.",
      rowPapers: "Manuscripts, figures, and LaTeX sources organized by venue (2007–2013).",
      rowIc: "FAPESP proposals and final reports (2006–2008), plus SIICUSP posters and abstracts.",
      citeHeading: "Citation (BibTeX)",
      copyBtn: "Copy",
      copiedBtn: "Copied",
      lightboxClose: "Close",
      footerLeft: "Tiago Vieira da Silva · Master's Research Archive (ICMC-USP, 2006–2014)",
      footerRepo: "GitHub Repository",
      footerInventory: "Inventory",
      footerPortal: "vstiago.github.io",
      themeToggleLabel: "Toggle light/dark theme",
      navAria: "Main navigation",
      fig1Alt: "Sliding window applied to discrete sinusoidal signal samples",
      fig2Alt: "Multi-objective Evolutionary Algorithm with Tables (AEMT) workflow",
      fig3Alt: "FPGA frequency relay hardware block diagram",
      fig4Alt: "Frequency estimation comparison between ATP reference, AG-FPGA, and commercial relay",
    },
  };

  function getInitialLang() {
    var params = new URLSearchParams(window.location.search);
    var urlLang = params.get("lang");
    if (urlLang === "en" || urlLang === "pt") {
      return urlLang;
    }
    try {
      var saved = localStorage.getItem("masters-lang");
      if (saved === "en" || saved === "pt") {
        return saved;
      }
    } catch (e) {}
    return "pt";
  }

  var currentLang = getInitialLang();

  function applyLang(lang, updateUrl) {
    currentLang = lang === "en" ? "en" : "pt";
    var dict = TRANSLATIONS[currentLang];

    document.documentElement.lang = currentLang === "en" ? "en" : "pt-BR";
    document.title = dict.pageTitle;

    var metaDesc = document.querySelector('meta[name="description"]');
    if (metaDesc) {
      metaDesc.setAttribute("content", dict.pageDesc);
    }

    var nodes = document.querySelectorAll("[data-i18n]");
    for (var i = 0; i < nodes.length; i++) {
      var key = nodes[i].getAttribute("data-i18n");
      if (dict[key] !== undefined) {
        nodes[i].textContent = dict[key];
      }
    }

    var altNodes = document.querySelectorAll("[data-i18n-alt]");
    for (var a = 0; a < altNodes.length; a++) {
      var altKey = altNodes[a].getAttribute("data-i18n-alt");
      if (dict[altKey] !== undefined) {
        altNodes[a].setAttribute("alt", dict[altKey]);
      }
    }

    var ariaNodes = document.querySelectorAll("[data-i18n-aria]");
    for (var r = 0; r < ariaNodes.length; r++) {
      var ariaKey = ariaNodes[r].getAttribute("data-i18n-aria");
      if (dict[ariaKey] !== undefined) {
        ariaNodes[r].setAttribute("aria-label", dict[ariaKey]);
      }
    }

    var themeBtn = document.getElementById("theme-toggle");
    if (themeBtn) {
      themeBtn.setAttribute("aria-label", dict.themeToggleLabel);
      themeBtn.setAttribute("title", dict.themeToggleLabel);
    }

    var langButtons = document.querySelectorAll("[data-lang-btn]");
    for (var j = 0; j < langButtons.length; j++) {
      var btnLang = langButtons[j].getAttribute("data-lang-btn");
      langButtons[j].setAttribute(
        "aria-pressed",
        btnLang === currentLang ? "true" : "false"
      );
    }

    try {
      localStorage.setItem("masters-lang", currentLang);
    } catch (e) {}

    if (updateUrl && window.history && window.history.replaceState) {
      var url = new URL(window.location.href);
      if (currentLang === "en") {
        url.searchParams.set("lang", "en");
      } else {
        url.searchParams.delete("lang");
      }
      window.history.replaceState(null, "", url.toString());
    }
  }

  function updateThemeIcon() {
    var isDark = document.documentElement.getAttribute("data-theme") === "dark";
    var sun = document.getElementById("icon-sun");
    var moon = document.getElementById("icon-moon");
    if (sun && moon) {
      sun.style.display = isDark ? "block" : "none";
      moon.style.display = isDark ? "none" : "block";
    }
  }

  document.addEventListener("DOMContentLoaded", function () {
    applyLang(currentLang, false);
    updateThemeIcon();

    var langButtons = document.querySelectorAll("[data-lang-btn]");
    for (var i = 0; i < langButtons.length; i++) {
      langButtons[i].addEventListener("click", function () {
        applyLang(this.getAttribute("data-lang-btn"), true);
      });
    }

    var themeBtn = document.getElementById("theme-toggle");
    if (themeBtn) {
      themeBtn.addEventListener("click", function () {
        var current = document.documentElement.getAttribute("data-theme");
        var next = current === "dark" ? "light" : "dark";
        document.documentElement.setAttribute("data-theme", next);
        try {
          localStorage.setItem("masters-theme", next);
        } catch (e) {}
        updateThemeIcon();
      });
    }

    var copyBtn = document.getElementById("copy-bibtex");
    var bibtexEl = document.getElementById("bibtex-content");
    if (copyBtn && bibtexEl) {
      copyBtn.addEventListener("click", function () {
        var text = bibtexEl.textContent || "";
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(text).then(function () {
            copyBtn.textContent = TRANSLATIONS[currentLang].copiedBtn;
            setTimeout(function () {
              copyBtn.textContent = TRANSLATIONS[currentLang].copyBtn;
            }, 1800);
          });
        }
      });
    }

    var dialog = document.getElementById("lightbox");
    var dialogImg = document.getElementById("lightbox-img");
    var dialogCap = document.getElementById("lightbox-caption");
    var dialogClose = document.getElementById("lightbox-close");
    var triggers = document.querySelectorAll(".figure-trigger");

    if (dialog && dialogImg && dialogCap) {
      for (var k = 0; k < triggers.length; k++) {
        triggers[k].addEventListener("click", function () {
          var img = this.querySelector("img");
          var fig = this.closest("figure");
          var cap = fig ? fig.querySelector("figcaption") : null;
          if (!img) return;
          dialogImg.src = img.getAttribute("src") || "";
          dialogImg.alt = img.getAttribute("alt") || "";
          dialogCap.textContent = cap ? cap.textContent : "";
          dialog.showModal();
        });
      }

      if (dialogClose) {
        dialogClose.addEventListener("click", function () {
          dialog.close();
        });
      }

      dialog.addEventListener("click", function (ev) {
        if (ev.target === dialog) {
          dialog.close();
        }
      });
    }
  });
})();
