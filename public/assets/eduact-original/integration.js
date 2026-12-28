// Rails routes replace original external forms; never intercept Rails submissions.
(() => {
  const body = document.body;
  if (!body.matches('.eduact-source-public')) return;
  document.querySelectorAll('a[aria-disabled="true"]').forEach(a => a.addEventListener('click', e => e.preventDefault()));
  document.querySelectorAll('.main-menu__list .dropdown > a[href="#"]').forEach(a => a.addEventListener('click', e => e.preventDefault()));
  document.querySelectorAll('.islamic-faq-question').forEach(q => {
    q.setAttribute('aria-expanded', String(q.parentElement.classList.contains('active')));
    q.addEventListener('click', () => {
      q.parentElement.classList.toggle('active');
      q.setAttribute('aria-expanded', String(q.parentElement.classList.contains('active')));
    });
  });
  document.querySelectorAll('.faq-question').forEach(q => q.addEventListener('click', () => {
    const wasActive = q.classList.contains('active');
    document.querySelectorAll('.faq-question').forEach(other => {
      other.classList.remove('active');
      other.setAttribute('aria-expanded','false');
      if (other.nextElementSibling) other.nextElementSibling.style.display = 'none';
    });
    if (!wasActive) {
      q.classList.add('active'); q.setAttribute('aria-expanded','true');
      if(q.nextElementSibling) q.nextElementSibling.style.display='block';
    }
  }));
  document.addEventListener('keydown', e => {
    if(e.key==='Escape' && document.querySelector('.mobile-nav__wrapper.expanded')) {
      document.querySelector('.mobile-nav__close')?.click();
    }
  });
})();
