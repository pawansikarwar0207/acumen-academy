(() => {
 document.querySelectorAll('a[aria-disabled="true"], .main-menu__list .dropdown > a[href="#"]').forEach(a=>a.addEventListener('click',e=>e.preventDefault()));
 document.querySelectorAll('.faq-question').forEach(q=>{
  q.setAttribute('aria-expanded', String(q.parentElement.classList.contains('active')));
  q.addEventListener('click',()=>{
   const active=q.parentElement.classList.toggle('active');
   q.classList.toggle('active',active); q.setAttribute('aria-expanded',String(active));
   if(q.nextElementSibling)q.nextElementSibling.style.display=active?'block':'none';
  });
 });
 document.querySelectorAll('.seloquent-gallery').forEach(g=>{
  const track=g.querySelector('#galleryTrack,#seloquentGalleryTrack');
  if(!track)return;
  let index=0;
  const move=d=>{const child=track.firstElementChild;if(!child)return;const gap=parseFloat(getComputedStyle(track).gap)||0;const step=child.getBoundingClientRect().width+gap;const max=Math.max(0,track.scrollWidth-track.parentElement.clientWidth);index=Math.max(0,Math.min(max,index+d*step));track.style.transform='translateX(-'+index+'px)';};
  g.querySelector('.prev-btn')?.addEventListener('click',()=>move(-1));g.querySelector('.next-btn')?.addEventListener('click',()=>move(1));
 });
 document.addEventListener('keydown',e=>{if(e.key==='Escape')document.querySelector('.mobile-nav__wrapper.expanded .mobile-nav__close')?.click();});
})();
