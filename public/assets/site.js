(() => {
  "use strict";
  const toggle = document.querySelector(".menu-toggle");
  const nav = document.querySelector("#navigation");

  function closeMenu() {
    nav?.classList.remove("open");
    toggle?.setAttribute("aria-expanded", "false");
    if (toggle) toggle.textContent = "☰";
  }
  toggle?.addEventListener("click", () => {
    const open = nav.classList.toggle("open");
    toggle.setAttribute("aria-expanded", String(open));
    toggle.textContent = open ? "×" : "☰";
  });
  document.addEventListener("click", e => document.querySelectorAll("nav details[open]").forEach(d => {
    if (!d.contains(e.target)) d.open = false;
  }));
  document.addEventListener("keydown", e => {
    if (e.key === "Escape") {
      document.querySelectorAll("nav details[open]").forEach(d => d.open = false);
      closeMenu();
    }
  });
  const reduce = matchMedia("(prefers-reduced-motion: reduce)");

  function enter(el, delay = 0) {
    if (reduce.matches) return;
    if (window.Motion?.animate) {
      try {
        window.Motion.animate(el, {
          opacity: [0, 1],
          y: [20, 0]
        }, {
          duration: .55,
          delay,
          ease: [.22, 1, .36, 1]
        });
        return;
      } catch {}
    }
    el.animate?.([{
      opacity: 0,
      transform: "translateY(20px)"
    }, {
      opacity: 1,
      transform: "translateY(0)"
    }], {
      duration: 550,
      delay: delay * 1000,
      easing: "cubic-bezier(.22,1,.36,1)",
      fill: "backwards"
    });
  }
  let started = false;

  function init() {
    if (started || reduce.matches) return;
    started = true;
    document.querySelectorAll(".hero-copy,.hero-img,.subhero .container").forEach((el, i) => enter(el, i * .1));
    const elements = [...document.querySelectorAll(".section .intro,.card,.feature-photo,.cta")];
    if (window.Motion?.inView) {
      try {
        window.Motion.inView(elements, el => enter(el), {
          amount: .15
        });
        return;
      } catch {}
    }
    if ("IntersectionObserver" in window) {
      const observer = new IntersectionObserver(entries => entries.forEach(entry => {
        if (entry.isIntersecting) {
          enter(entry.target);
          observer.unobserve(entry.target);
        }
      }), {
        threshold: .15
      });
      elements.forEach(el => observer.observe(el));
    }
  }
  if (window.Motion?.animate) init();
  else {
    document.getElementById("motion-library")?.addEventListener("load", init, {
      once: true
    });
    document.getElementById("motion-library")?.addEventListener("error", init, {
      once: true
    });
    setTimeout(init, 1200);
  }
  // The standalone preview never submits personal data or pretends to create a database record.
  document.querySelectorAll("[data-preview-form]").forEach(form => form.addEventListener("submit", e => {
    e.preventDefault();
    const status = form.querySelector("[role=status]");
    status.textContent = "This is a preview only. No information has been saved or sent.";
    status.hidden = false;
  }));
})();
