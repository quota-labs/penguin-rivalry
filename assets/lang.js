// Elige el idioma de la página: ?lang=es|pt|en, si no el del navegador, si no español.
// Los textos están en bloques con data-lang="es" / "pt" / "en"; se muestra uno.
(function () {
  var LANGS = ["es", "pt", "en"];

  function pick() {
    var q = new URLSearchParams(location.search).get("lang");
    if (LANGS.indexOf(q) >= 0) return q;
    var nav = (navigator.language || "es").slice(0, 2).toLowerCase();
    return LANGS.indexOf(nav) >= 0 ? nav : "es";
  }

  function show(lang) {
    document.documentElement.lang = lang;
    document.querySelectorAll("[data-lang]").forEach(function (el) {
      el.classList.toggle("on", el.getAttribute("data-lang") === lang);
    });
    document.querySelectorAll(".langs button").forEach(function (b) {
      b.classList.toggle("on", b.getAttribute("data-set") === lang);
    });
    var t = document.querySelector('meta[name="title-' + lang + '"]');
    if (t) document.title = t.content;
  }

  document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".langs button").forEach(function (b) {
      b.addEventListener("click", function () { show(b.getAttribute("data-set")); });
    });
    show(pick());
  });
})();
