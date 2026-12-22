const $ = id => document.getElementById(id);
const money = n => '$' + Number(n || 0).toLocaleString('en-US');

const now = {};
function show(d) {
  Object.assign(now, d);                                // the first message has everything, the later ones only what changed
  d = now;
  $('name').textContent = d.name;                       // textContent: a name can never become HTML
  $('cash').textContent = money(d.cash);
  $('bank').textContent = money(d.bank) + ' in the bank';
  $('job').textContent = d.job || '';
  $('job').classList.toggle('off', !d.onDuty);
  $('stars').textContent = '\u2605'.repeat(d.wanted || 0);
  $('hud').hidden = d.menuOpen || d.hudVisible === false;
}
addEventListener('message', e => { if (e.data.type === 'hud') show(e.data); });

// In a normal browser: something to look at
if (typeof GetParentResourceName !== 'function') {
  document.body.style.background = '#26303c';
  show({ name: 'Frank Malone', cash: 415, bank: 2500, job: 'Dock Worker', onDuty: true, wanted: 2 });
}
