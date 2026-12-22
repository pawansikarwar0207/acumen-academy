(() => {
  "use strict";

  document.querySelectorAll(
    ".auth-password-toggle"
  ).forEach((button) => {

    button.addEventListener("click", () => {

      const wrapper = button.closest(
        ".auth-password-wrapper"
      );

      const input = wrapper.querySelector("input");

      const isHidden = input.type === "password";

      input.type = isHidden ? "text" : "password";

      button.textContent = isHidden ? "Hide" : "Show";

      button.setAttribute(
        "aria-pressed",
        String(isHidden)
      );

      button.setAttribute(
        "aria-label",
        isHidden ? "Hide password" : "Show password"
      );

    });

  });

  const panel = document.querySelector(".auth-content");

  if (!panel) return;

  if (
    window.matchMedia(
      "(prefers-reduced-motion: reduce)"
    ).matches
  ) return;

  let animated = false;

  function animatePanel() {

    if (animated) return;

    animated = true;

    if (window.Motion?.animate) {
      try {
        window.Motion.animate(
          panel,
          {
            opacity: [0, 1],
            y: [24, 0]
          },
          {
            duration: 0.6,
            ease: [0.22, 1, 0.36, 1]
          }
        );

        return;
      } catch (error) {
        // Use native animation fallback.
      }
    }

    panel.animate?.(
      [
        {
          opacity: 0,
          transform: "translateY(24px)"
        },
        {
          opacity: 1,
          transform: "translateY(0)"
        }
      ],
      {
        duration: 600,
        easing: "ease-out"
      }
    );

  }

  if (window.Motion?.animate) {
    animatePanel();
  } else {
    const motionScript = document.getElementById(
      "motion-library"
    );

    motionScript?.addEventListener(
      "load",
      animatePanel,
      { once: true }
    );

    motionScript?.addEventListener(
      "error",
      animatePanel,
      { once: true }
    );

    setTimeout(animatePanel, 1200);
  }

})();
