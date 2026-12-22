const $ = (id) => document.getElementById(id);
const list = $('article-list'), nav = $('pagination'), statusEl = $('status');
let timer, latest = 0;
const el = (tag, text = '') => Object.assign(document.createElement(tag), { textContent: text });

async function load(page = 1) {
  const request = ++latest;
  statusEl.textContent = 'Memuat data...';
  try {
    const params = new URLSearchParams({ q: $('keyword').value.trim(), page });
    const res = await fetch(`api/artikel-list.php?${params}`);
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const r = await res.json();
    if (request !== latest) return; // abaikan respons lama
    const info = r.pagination;
    if (page > 1 && page > info.total_pages) return load(Math.max(1, info.total_pages));
    list.replaceChildren(...r.data.map(row));
    if (!r.data.length) list.textContent = 'Data tidak ditemukan.';
    renderNav(info);
    statusEl.textContent = `${info.total} data ditemukan.`;
  } catch (e) {
    if (request !== latest) return;
    list.textContent = 'Data gagal dimuat.';
    nav.replaceChildren();
    statusEl.textContent = 'Terjadi kesalahan saat mengambil data.';
    console.error(e);
  }
}
function row(item) {
  const a = el('article'), edit = el('a', 'Ubah'), form = el('form'), del = el('button', 'Hapus');
  edit.href = `index.php?edit=${item.id}`;
  form.method = 'post';
  for (const [name, value] of [['csrf', list.dataset.csrf], ['aksi', 'hapus'], ['id', item.id]]) {
    form.append(Object.assign(el('input'), { type: 'hidden', name, value }));
  }
  form.append(del);
  form.onsubmit = () => confirm('Hapus artikel ini?');
  a.append(el('h3', item.judul), el('p', item.isi), edit, form);
  return a;
}
function renderNav(info) {
  nav.replaceChildren();
  if (info.total_pages <= 1) return;
  const button = (text, page, disabled) => Object.assign(el('button', text), { disabled, onclick: () => load(page) });
  nav.append(button('Sebelumnya', info.current_page - 1, info.current_page <= 1),
    el('span', ` Halaman ${info.current_page} dari ${info.total_pages} `),
    button('Berikutnya', info.current_page + 1, info.current_page >= info.total_pages));
}
$('keyword').addEventListener('input', () => {
  clearTimeout(timer);
  timer = setTimeout(() => load(1), 350);
});
load();
