(() => {
  "use strict";

  const publicPage = document.querySelector(
    ".academy-public"
  );

  const header = document.querySelector(
    ".academy-header"
  );

  if (!publicPage || !header) return;

  function updateHeaderOffset() {
    const height = Math.ceil(
      header.getBoundingClientRect().height
    );

    document.documentElement.style.setProperty(
      "--aa-public-header-height",
      `${height}px`
    );
  }

  updateHeaderOffset();

  window.addEventListener(
    "resize",
    updateHeaderOffset,
    { passive: true }
  );

  if ("ResizeObserver" in window) {
    const observer = new ResizeObserver(
      updateHeaderOffset
    );

    observer.observe(header);
  }
})();
