'use strict';
{
  const $ = (s, r = document) => r.querySelector(s), $$ = (s, r = document) => [...r.querySelectorAll(s)];
  const root = document.documentElement.dataset.root, calm = matchMedia('(prefers-reduced-motion:reduce)');

  // night and paper
  $('.theme').addEventListener('click', () => {
    const d = document.documentElement, next = d.dataset.theme === 'paper' ? 'night' : 'paper';
    d.dataset.theme = next; try { localStorage.setItem('gr-theme', next); } catch {}
  });

  // drawer
  const menu = $('.menu');
  const drawer = open => { document.body.classList.toggle('nav-open', open); menu.setAttribute('aria-expanded', open); };
  menu.addEventListener('click', () => drawer(!document.body.classList.contains('nav-open')));
  document.addEventListener('click', e => { if (!e.target.closest('.side,.menu')) drawer(false); });
  $('.side [aria-current]')?.scrollIntoView({ block: 'center' }); scrollTo({ top: location.hash ? scrollY : 0 });

  // copy
  const put = async (b, text) => {
    const was = b.dataset.was ??= b.textContent;
    try { await navigator.clipboard.writeText(text); b.textContent = 'Copied'; } catch { b.textContent = 'Select and copy'; }
    b.classList.add('done'); setTimeout(() => { b.textContent = was; b.classList.remove('done'); }, 1400);
  };
  document.addEventListener('click', e => {
    const c = e.target.closest('.copy'), k = e.target.closest('[data-copy]');
    if (c) put(c, $('code', c.parentNode).textContent); else if (k) put(k.querySelector("span") || k, k.dataset.copy);
  });

  // tabs
  for (const list of $$('[role=tablist]')) {
    const tabs = $$('[role=tab]', list), stage = $('.stage', list.parentNode), scenes = ['menu', 'bar', 'say', 'title', 'storm'];
    const pick = (t, focus) => {
      tabs.forEach((x, i) => { const on = x === t; x.setAttribute('aria-selected', on); x.tabIndex = on ? 0 : -1; document.getElementById(x.getAttribute('aria-controls')).hidden = !on; if (on && stage) stage.dataset.scene = scenes[i]; });
      if (focus) t.focus();
    };
    list.addEventListener('click', e => { const t = e.target.closest('[role=tab]'); if (t) pick(t); });
    list.addEventListener('keydown', e => {
      const i = tabs.indexOf(document.activeElement), n = { ArrowRight: i + 1, ArrowLeft: i - 1, Home: 0, End: tabs.length - 1 }[e.key];
      if (i >= 0 && n !== undefined) { e.preventDefault(); pick(tabs[(n + tabs.length) % tabs.length], true); }
    });
  }

  // where am I on this page
  const links = new Map($$('.toc a').map(a => [decodeURIComponent(a.hash.slice(1)), a]));
  if (links.size) {
    const marks = [...links.keys()].map(id => document.getElementById(id)).filter(Boolean);
    let due = false;
    const look = () => {
      due = false; let now = marks[0];
      for (const m of marks) if (m.getBoundingClientRect().top < 130) now = m; else break;
      for (const [id, a] of links) { const on = id === now?.id; if (on !== a.classList.contains('on')) { a.classList.toggle('on', on); if (on) { const t = $('.toc'), y = a.offsetTop; if (y < t.scrollTop + 60 || y > t.scrollTop + t.clientHeight - 60) t.scrollTop = y - 160; } } }
    };
    addEventListener('scroll', () => { if (!due) { due = true; requestAnimationFrame(look); } }, { passive: true }); look();
  }

  // list of everything
  const filter = $('#filter');
  if (filter) {
    const rows = $$('.az tbody tr').map(tr => [tr, tr.textContent.toLowerCase()]);
    const run = () => {
      const words = filter.value.toLowerCase().split(/\s+/).filter(Boolean), side = $('[name=side]:checked').value, test = $('#test') ? $('#test').value : ''; let n = 0;
      for (const [tr, text] of rows) { const on = (!side || tr.dataset.side === side) && (!test || tr.dataset.test === test) && words.every(w => text.includes(w)); tr.hidden = !on; n += on; }
      $('#count').textContent = n === 1 ? '1 function' : n + ' functions';
    };
    $('.filter').addEventListener('input', run); $('.filter').addEventListener('change', run); run();
  }

  // search
  const box = $('.search'), q = $('#q'), hits = $('#hits'); let index, at = 0;
  const el = (t, c, s) => { const e = document.createElement(t); if (c) e.className = c; if (s) e.textContent = s; return e; };
  const score = (x, words) => {
    const t = x.t.toLowerCase(), all = (x.t.replace(/([a-z])([A-Z])/g, '$1 $2') + ' ' + x.k + ' ' + x.d).toLowerCase(); let s = 0;
    for (const w of words) {
      if (t === w) s += 100; else if (t.startsWith(w)) s += 50; else if (t.includes(w)) s += 30; else if (new RegExp('\\b' + w.replace(/[^\w]/g, '\\$&')).test(all)) s += 10; else if (w.length > 2 && all.includes(w)) s += 3; else return 0;
    }
    return s + (x.f ? 4 : x.d ? 6 : 0) - t.length / 40;
  };
  const mark = n => { const a = $$('a', hits); if (!a.length) return; at = (n + a.length) % a.length; a.forEach((x, i) => x.classList.toggle('on', i === at)); a[at].scrollIntoView({ block: 'nearest' }); };
  const show = () => {
    if (!index) return;
    const words = q.value.toLowerCase().split(/[\s()]+/).filter(Boolean);
    const list = words.length ? index.map(x => [score(x, words), x]).filter(x => x[0] > 0).sort((a, b) => b[0] - a[0]).slice(0, 30).map(x => x[1]) : index.filter(x => !x.f && x.d).slice(0, 9);
    hits.replaceChildren(...list.map(x => { const li = el('li'), a = el('a', x.f ? 'f' : ''); a.href = root + x.u; a.append(el('small', '', x.k), el('b', '', x.t)); if (x.d) a.append(el('span', '', x.d)); li.append(a); return li; }));
    if (!list.length) hits.append(el('li', 'none', 'Nothing in the records for that. Try one shorter word, such as "money" or "menu".'));
    mark(0);
  };
  const open = async () => {
    if (!box.open) box.showModal(); q.select(); drawer(false);
    if (!index) try { index = await (await fetch(root + 'assets/search.json?v=' + new URL($('script[src*="site.js"]').src).searchParams.get('v'))).json(); } catch { hits.replaceChildren(el('li', 'none', 'The search list could not be loaded.')); return; }
    show();
  };
  $('.find').addEventListener('click', open);
  addEventListener('keydown', e => {
    if ((e.key === 'k' && (e.ctrlKey || e.metaKey)) || (e.key === '/' && !/INPUT|TEXTAREA/.test(document.activeElement.tagName))) { e.preventDefault(); open(); }
    if (e.key === 'Escape') drawer(false);
  });
  q.addEventListener('input', show);
  q.addEventListener('keydown', e => {
    if (e.key === 'ArrowDown') { e.preventDefault(); mark(at + 1); } else if (e.key === 'ArrowUp') { e.preventDefault(); mark(at - 1); }
    else if (e.key === 'Enter') { e.preventDefault(); $$('a', hits)[at]?.click(); }
  });
  hits.addEventListener('click', e => { if (e.target.closest('a')) box.close(); });
  box.addEventListener('click', e => { if (e.target === box) box.close(); });

  // the city on the front page: rain, and layers that follow the mouse
  const hero = $('#hero');
  if (hero) {
    const c = $('#rain'), g = c.getContext('2d'); let w, h, drops, run = 0, last = 0;
    const size = () => {
      const k = Math.min(devicePixelRatio || 1, 1.5); w = c.clientWidth; h = c.clientHeight; c.width = w * k; c.height = h * k; g.setTransform(k, 0, 0, k, 0, 0);
      drops = Array.from({ length: Math.min(190, w / 7) }, () => ({ x: Math.random() * w * 1.2, y: Math.random() * h, z: .35 + Math.random() * .65 }));
      paint(0);
    };
    const paint = dt => {
      g.clearRect(0, 0, w, h); g.strokeStyle = '#c8d6e6';
      for (const d of drops) {
        d.y += dt * 1150 * d.z; d.x -= dt * 170 * d.z; if (d.y > h) { d.y = -30; d.x = Math.random() * w * 1.2; }
        g.globalAlpha = d.z * .26; g.lineWidth = d.z * 1.3; g.beginPath(); g.moveTo(d.x, d.y); g.lineTo(d.x - 4 * d.z, d.y + 27 * d.z); g.stroke();
      }
    };
    const tick = t => { if (!run) return; paint(Math.min(.05, (t - last) / 1000)); last = t; run = requestAnimationFrame(tick); };
    const go = on => { if (on && !run && !calm.matches) { last = performance.now(); run = requestAnimationFrame(tick); } else if (!on && run) { cancelAnimationFrame(run); run = 0; } };
    const seen = new IntersectionObserver(e => go(e[0].isIntersecting && !document.hidden)); seen.observe(hero);
    document.addEventListener('visibilitychange', () => go(!document.hidden && hero.getBoundingClientRect().bottom > 0));
    const fit = new ResizeObserver(size); fit.observe(c);
    if (matchMedia('(hover:hover)').matches) hero.addEventListener('pointermove', e => {
      if (calm.matches) return; const x = e.clientX / innerWidth - .5, y = e.clientY / innerHeight - .5;
      for (const l of $$('[data-depth]', hero)) l.style.transform = `translate(${-x * l.dataset.depth}px,${-y * l.dataset.depth / 3}px)`;
    });
  }
}
