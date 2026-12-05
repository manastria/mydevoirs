// Barre réduite de l’accueil : visible dès que le grand en-tête est sorti de l’écran.
// Sans ce script, la page reste complète, simplement sans la barre.
const barre = document.getElementById('reduite');
new IntersectionObserver(([entete]) => barre.classList.toggle('visible', !entete.isIntersecting))
  .observe(document.getElementById('haut'));
