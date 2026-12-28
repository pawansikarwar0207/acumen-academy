(() => {
  "use strict";

  const drawer = document.querySelector(
    "#academy-mobile-drawer"
  );

  const trigger = document.querySelector(
    ".academy-menu-trigger"
  );

  const closeButton = document.querySelector(
    ".academy-drawer-close"
  );

  const desktopNav = document.querySelector(
    ".academy-desktop-nav"
  );

  const desktopViewport = window.matchMedia(
    "(min-width: 1121px)"
  );

  if (!drawer || !trigger || !closeButton) return;

  function closeDropdowns(container) {
    container?.querySelectorAll("details[open]")
      .forEach(detail => {
        detail.open = false;
      });
  }

  function openDrawer() {
    if (drawer.open) return;

    drawer.showModal();

    trigger.setAttribute("aria-expanded", "true");

    document.documentElement.classList.add(
      "academy-drawer-open"
    );

    closeButton.focus();
  }

  function closeDrawer() {
    if (drawer.open) {
      drawer.close();
    }
  }

  trigger.addEventListener("click", openDrawer);

  closeButton.addEventListener("click", closeDrawer);

  drawer.addEventListener("close", () => {
    trigger.setAttribute("aria-expanded", "false");

    document.documentElement.classList.remove(
      "academy-drawer-open"
    );

    closeDropdowns(drawer);

    if (!desktopViewport.matches) {
      trigger.focus();
    }
  });

  drawer.addEventListener("click", event => {
    if (event.target !== drawer) return;

    const rect = drawer.getBoundingClientRect();

    const outside =
      event.clientX < rect.left ||
      event.clientX > rect.right ||
      event.clientY < rect.top ||
      event.clientY > rect.bottom;

    if (outside) {
      closeDrawer();
    }
  });

  drawer.querySelectorAll("a[href]").forEach(link => {
    link.addEventListener("click", closeDrawer);
  });

  document.addEventListener("click", event => {
    if (!desktopNav?.contains(event.target)) {
      closeDropdowns(desktopNav);
    }
  });

  document.addEventListener("keydown", event => {
    if (event.key === "Escape") {
      closeDropdowns(desktopNav);
    }
  });

  document.querySelectorAll(".academy-dropdown")
    .forEach(dropdown => {
      dropdown.addEventListener("toggle", () => {
        if (!dropdown.open) {
          closeDropdowns(dropdown);
          return;
        }

        const nav = dropdown.closest("nav");

        nav?.querySelectorAll(".academy-dropdown")
          .forEach(item => {
            if (item !== dropdown) {
              item.open = false;
            }
          });
      });
    });

  desktopViewport.addEventListener("change", event => {
    if (event.matches) {
      closeDrawer();
    }

    closeDropdowns(desktopNav);
  });


  // Desktop dropdown hover and flyout positioning

  const canHover = window.matchMedia(
    "(hover: hover) and (pointer: fine)"
  );

  function positionFlyout(detail) {
    if (!detail.classList.contains("academy-submenu")) {
      return;
    }

    detail.classList.remove("flyout-left");

    const panel = detail.querySelector(
      ".academy-submenu-panel"
    );

    if (!panel || !detail.open) return;

    const rect = panel.getBoundingClientRect();

    if (rect.right > window.innerWidth - 15) {
      detail.classList.add("flyout-left");
    }
  }

  desktopNav?.querySelectorAll(
    ".academy-dropdown, .academy-submenu"
  ).forEach(detail => {

    let closeTimer;

    detail.addEventListener("pointerenter", () => {
      if (!desktopViewport.matches ||
          !canHover.matches) return;

      clearTimeout(closeTimer);

      detail.open = true;

      positionFlyout(detail);
    });

    detail.addEventListener("pointerleave", () => {
      if (!desktopViewport.matches ||
          !canHover.matches) return;

      clearTimeout(closeTimer);

      closeTimer = setTimeout(() => {
        if (!detail.matches(":focus-within")) {
          detail.open = false;
        }
      }, 180);
    });

    detail.addEventListener("toggle", () => {
      if (desktopViewport.matches && detail.open) {
        positionFlyout(detail);
      }
    });

  });

})();
