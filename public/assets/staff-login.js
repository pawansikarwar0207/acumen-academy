document.addEventListener("DOMContentLoaded", function () {
  const passwordInput = document.querySelector("#staff-login-password");
  const toggleButton = document.querySelector("[data-staff-password-toggle]");

  if (!passwordInput || !toggleButton) return;

  toggleButton.hidden = false;

  toggleButton.addEventListener("click", function () {
    const isVisible = passwordInput.type === "text";

    passwordInput.type = isVisible ? "password" : "text";
    toggleButton.textContent = isVisible ? "Show" : "Hide";
    toggleButton.setAttribute("aria-pressed", String(!isVisible));
    toggleButton.setAttribute("aria-label", isVisible ? "Show password" : "Hide password");
  });
});
