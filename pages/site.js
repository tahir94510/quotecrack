/* The little puzzle on the site: pick a cell, pick a letter. Same rules as the
   game: one number is one letter, and a wrong guess shows at once. */
(function () {
  document.querySelectorAll('[data-puzzle]').forEach(function (root) {
    var cells = [].slice.call(root.querySelectorAll('button.cell'));
    var keys = [].slice.call(root.querySelectorAll('.tray button'));
    var done = root.querySelector('.done');
    var turkish = document.documentElement.lang === 'tr';
    var current = null;

    function open() { return cells.filter(function (c) { return !c.classList.contains('ok'); }); }
    function select(cell) {
      current = cell;
      cells.forEach(function (c) {
        c.classList.toggle('sel', !!cell && c.dataset.n === cell.dataset.n && !c.classList.contains('ok'));
      });
    }
    function guess(letter) {
      if (!current) return;
      var same = cells.filter(function (c) { return c.dataset.n === current.dataset.n; });
      if (current.dataset.l === letter) {
        same.forEach(function (c) {
          c.querySelector('b').textContent = c.dataset.a;
          c.classList.remove('bad');
          c.classList.add('ok');
          c.setAttribute('aria-label', c.dataset.a);
        });
        keys.forEach(function (k) { if (k.textContent === letter) k.disabled = true; });
        var left = open();
        select(left[0] || null);
        if (!left.length) {
          root.querySelector('.tray').hidden = true;
          done.hidden = false;
          root.querySelectorAll('.cell').forEach(function (c) { c.classList.add('ok'); });
        }
      } else {
        same.forEach(function (c) {
          c.querySelector('b').textContent = letter;
          c.classList.add('bad');
          setTimeout(function () {
            c.classList.remove('bad');
            if (!c.classList.contains('ok')) c.querySelector('b').textContent = '';
          }, 600);
        });
      }
    }
    function reset() {
      root.querySelectorAll('.cell').forEach(function (c) { c.classList.remove('ok'); });
      cells.forEach(function (c) {
        c.querySelector('b').textContent = '';
        c.setAttribute('aria-label', c.dataset.e);
      });
      keys.forEach(function (k) { k.disabled = false; });
      root.querySelector('.tray').hidden = false;
      done.hidden = true;
      select(cells[0]);
    }

    cells.forEach(function (c) {
      c.addEventListener('click', function () { if (!c.classList.contains('ok')) select(c); });
    });
    keys.forEach(function (k) {
      k.addEventListener('click', function () { guess(k.textContent); });
    });
    root.addEventListener('keydown', function (e) {
      if (e.key.length !== 1 || e.ctrlKey || e.metaKey || e.altKey) return;
      var k = turkish ? e.key.toLocaleUpperCase('tr') : e.key.toUpperCase();
      if (keys.some(function (b) { return b.textContent === k && !b.disabled; })) guess(k);
    });
    done.querySelector('button').addEventListener('click', reset);
    select(cells[0]);
  });

  /* On the English front page, offer the visitor's own language once. */
  var hint = document.querySelector('.hint');
  if (hint) {
    var all = JSON.parse(hint.dataset.all);
    var mine = (navigator.language || '').slice(0, 2).toLowerCase();
    if (all[mine]) {
      hint.textContent = all[mine];
      hint.href = mine + '/';
      hint.lang = mine;
      hint.hidden = false;
    }
  }
  /* Close the language list on an outside click. */
  document.addEventListener('click', function (e) {
    document.querySelectorAll('.lang[open]').forEach(function (d) {
      if (!d.contains(e.target)) d.open = false;
    });
  });
})();
