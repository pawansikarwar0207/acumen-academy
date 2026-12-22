(() => {
  "use strict";

  document.querySelectorAll("[data-toast]").forEach((toast) => {

    const closeButton = toast.querySelector("[data-toast-close]");
    const progress = toast.querySelector(".toast-progress");

    const duration = Number(toast.dataset.toastDuration || 0);

    let timer;
    let closing = false;

    function removeToast() {

      if (closing) return;

      closing = true;

      clearTimeout(timer);

      toast.classList.add("is-closing");

      const reducedMotion = window.matchMedia(
        "(prefers-reduced-motion: reduce)"
      ).matches;

      setTimeout(() => {

        const container = toast.parentElement;

        toast.remove();

        if (container && !container.children.length) {
          container.remove();
        }

      }, reducedMotion ? 0 : 300);

    }

    function startTimer() {

      if (closing || duration <= 0) return;

      clearTimeout(timer);

      if (progress) {

        progress.classList.remove("is-running");

        void progress.offsetWidth;

        progress.classList.add("is-running");

      }

      timer = setTimeout(removeToast, duration);

    }

    function pauseTimer() {

      clearTimeout(timer);

      if (progress) {
        progress.classList.remove("is-running");
      }

    }

    closeButton?.addEventListener("click", removeToast);

    toast.addEventListener("mouseenter", pauseTimer);

    toast.addEventListener("mouseleave", () => {
      if (!toast.contains(document.activeElement)) {
        startTimer();
      }
    });

    toast.addEventListener("focusin", pauseTimer);

    toast.addEventListener("focusout", (event) => {
      if (
        !toast.contains(event.relatedTarget) &&
        !toast.matches(":hover")
      ) {
        startTimer();
      }
    });

    startTimer();

  });

})();
