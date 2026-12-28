(() => {
  "use strict";

  function initializeTestimonials() {

    document.querySelectorAll(
      "[data-about-testimonials]"
    ).forEach(container => {

      if (container.dataset.initialized === "true") {
        return;
      }

      const slides = Array.from(
        container.querySelectorAll(
          ".aa-about-testimonial-slide"
        )
      );

      const previous = container.querySelector(
        "[data-about-previous]"
      );

      const next = container.querySelector(
        "[data-about-next]"
      );

      const controls = container.querySelector(
        ".aa-about-testimonial-controls"
      );

      if (
        !slides.length ||
        !previous ||
        !next ||
        !controls
      ) {
        return;
      }

      container.dataset.initialized = "true";

      let current = 0;

      function show(index) {

        current = (
          index + slides.length
        ) % slides.length;

        slides.forEach((slide, position) => {
          slide.hidden = position !== current;
        });

      }

      previous.addEventListener("click", () => {

        show(current - 1);

      });

      next.addEventListener("click", () => {

        show(current + 1);

      });

      controls.hidden = slides.length < 2;

      show(0);

    });

  }

  if (document.readyState === "loading") {

    document.addEventListener(
      "DOMContentLoaded",
      initializeTestimonials
    );

  } else {

    initializeTestimonials();

  }

  document.addEventListener(
    "turbo:load",
    initializeTestimonials
  );

})();
