const $ = id => document.getElementById(id);
const money = n => '$' + Number(n || 0).toLocaleString('en-US');

function show(d) {
  $('name').textContent = d.name;                       // textContent: a name can never become HTML
  $('cash').textContent = money(d.cash);
  $('bank').textContent = money(d.bank) + ' in the bank';
  $('job').textContent = d.job || '';
  $('job').classList.toggle('off', !d.onDuty);
  $('stars').textContent = '\u2605'.repeat(d.stars || 0);
  $('hud').hidden = false;
}
addEventListener('message', e => { if (e.data.action === 'hud') show(e.data); });

// In a normal browser: something to look at
if (typeof GetParentResourceName !== 'function') {
  document.body.style.background = '#26303c';
  show({ name: 'Frank Malone', cash: 415, bank: 2500, job: 'Dock Worker', onDuty: true, stars: 2 });
}
