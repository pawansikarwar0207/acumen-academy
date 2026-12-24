document.addEventListener("DOMContentLoaded", function () {
  const body = document.body;
  const sidebar = document.querySelector("#admin-sidebar");
  const toggle = document.querySelector(".admin-menu-toggle");

  if (!sidebar || !toggle) return;

  body.classList.add("admin-enhanced");

  function setOpen(open) {
    body.classList.toggle("admin-sidebar-open", open);
    toggle.setAttribute(
      "aria-expanded",
      String(open)
    );

    if (open) {
      const firstLink = sidebar.querySelector("a");
      if (firstLink) firstLink.focus();
    }
  }

  toggle.addEventListener("click", function () {
    const isOpen = body.classList.contains(
      "admin-sidebar-open"
    );
    setOpen(!isOpen);
  });

  document.addEventListener("keydown", function (event) {
    if (
      event.key === "Escape" &&
      body.classList.contains("admin-sidebar-open")
    ) {

      setOpen(false);
      toggle.focus();
    }
  });

  window.matchMedia("(min-width: 761px)")
  .addEventListener("change", function (event) {

    if (event.matches) {
      setOpen(false);
    }
  });
});
