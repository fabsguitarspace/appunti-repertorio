(function () {
  'use strict';

  const pulsante = document.getElementById('standard-casuale');
  if (!pulsante) return;

  // Sphinx genera i collegamenti alle schede dal toctree del repertorio.
  const collegamenti = document.querySelectorAll('a.reference.internal[href^="brani/"]:not([href*="#"])');
  const schede = [...new Set(Array.from(collegamenti, link => link.href))];
  if (!schede.length) return;

  pulsante.addEventListener('click', () => {
    const indice = Math.floor(Math.random() * schede.length);
    window.location.assign(schede[indice]);
  });
  pulsante.hidden = false;
})();
