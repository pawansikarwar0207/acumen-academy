(() => {
  "use strict";

  const button = document.querySelector(
    "#academy-back-to-top"
  );

  if (!button) return;

  const reducedMotion = window.matchMedia(
    "(prefers-reduced-motion: reduce)"
  );

  function updateVisibility() {
    button.hidden = window.scrollY < 350;
  }

  window.addEventListener(
    "scroll",
    updateVisibility,
    { passive: true }
  );

  button.addEventListener("click", () => {

    document.querySelector(".academy-header-brand")
      ?.focus({ preventScroll: true });

    window.scrollTo({
      top: 0,
      behavior: reducedMotion.matches
        ? "instant"
        : "smooth"
    });

  });

  updateVisibility();

})();
