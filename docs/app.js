(function () {
  "use strict";

  // Backward compatibility: redirect legacy ?lang=en links to the static /en/ page
  try {
    var params = new URLSearchParams(window.location.search);
    var urlLang = params.get("lang");
    var isEnPage = document.documentElement.lang.toLowerCase().indexOf("en") === 0;
    if (urlLang === "en" && !isEnPage) {
      window.location.replace("./en/" + (window.location.hash || ""));
      return;
    }
    if (urlLang === "pt" && isEnPage) {
      window.location.replace("../" + (window.location.hash || ""));
      return;
    }
  } catch (e) {}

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
    updateThemeIcon();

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
      var labelCopy = copyBtn.getAttribute("data-label-copy") || copyBtn.textContent;
      var labelCopied = copyBtn.getAttribute("data-label-copied") || "Copied";
      copyBtn.addEventListener("click", function () {
        var text = bibtexEl.textContent || "";
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(text).then(function () {
            copyBtn.textContent = labelCopied;
            setTimeout(function () {
              copyBtn.textContent = labelCopy;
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
