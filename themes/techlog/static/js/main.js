// Theme toggle
const toggle = document.getElementById('theme-toggle');
const html = document.documentElement;

// Restore saved theme
const saved = localStorage.getItem('theme');
if (saved) html.setAttribute('data-theme', saved);

toggle?.addEventListener('click', () => {
  const current = html.getAttribute('data-theme');
  const next = current === 'light' ? '' : 'light';
  if (next) {
    html.setAttribute('data-theme', next);
    localStorage.setItem('theme', next);
  } else {
    html.removeAttribute('data-theme');
    localStorage.setItem('theme', '');
  }
});

// Mobile nav toggle
const navToggle = document.getElementById('nav-toggle');
const mainNav = document.querySelector('.main-nav');

navToggle?.addEventListener('click', () => {
  mainNav.classList.toggle('open');
});

// Close mobile nav on link click
mainNav?.querySelectorAll('.nav-link').forEach(link => {
  link.addEventListener('click', () => mainNav.classList.remove('open'));
});
