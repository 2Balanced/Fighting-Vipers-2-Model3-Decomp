/* Progress page: draws docs/progress/data.js (written by tools/tracker.py after every build).
   No libraries. The only request it makes is for a source file, when a block is opened. */
"use strict";
(() => {
const P = window.PROGRESS;
const $ = id => document.getElementById(id);
if (!P) {
  $("rows").textContent = "progress/data.js is missing: run tools/build.py once.";
  return;
}

// ---- data ------------------------------------------------------------------------------
const FUNC = 0, TABLE = 1, PLACED = 2, ORIGINAL = 3;                // kinds, as in tracker.py
const { categories: CATS, regions: REGIONS, repo: REPO, branch: BRANCH } = P.info;
const HISTORY = P.history, LAST = HISTORY.length - 1;
const hex = (v, digits = 6) => "0x" + v.toString(16).toUpperCase().padStart(digits, "0");
const int = v => Math.round(v).toLocaleString("en");
const plural = (n, one) => `${int(n)} ${one}${n === 1 ? "" : "s"}`;
const bytes = v => v < 10240 ? plural(v, "byte") : `${int(v / 1024)} KB`;
// Never 100 unless it is all of it, never 0 unless it is none.
const percent = (part, whole) => part === whole ? "100%" : part === 0 ? "0%" :
  Math.min(Math.max(100 * part / whole, 0.1), 99.9).toFixed(1) + "%";

const units = P.units.map(([start, size, name, kind, cat, file, since, model, calls = [], uses = [], ptrs = []], i) =>
  ({ i, start, size, end: start + size, kind, cat, file, since, model: !!model, calls, uses, ptrs, callers: [],
     placeholder: name === 0, name: name || (kind === FUNC ? "F_" : "D_") + start.toString(16).toUpperCase() }));
for (const u of units) {
  for (const t of u.calls) units[t].callers.push(u.i);
  // Assembly was assembly in the original too, and tables have no form to find: nothing to match there.
  u.kept = u.file >= 0 && /\.s$|^data\//.test(P.files[u.file]);
  const what = u.kind === PLACED && { ".rodata": "Constants", ".data": "Data" }[P.units[u.i][2]];
  if (what) {                                                       // constants belong to their file, or to its only function
    const f = units.filter(x => x.kind === FUNC && x.file === u.file);
    u.name = `${what} of ${f.length === 1 ? f[0].name : P.files[u.file].replace(/^.*\//, "")}`;
    if (f.length === 1) u.model = f[0].model;
  } else if (u.kind === ORIGINAL) u.name = `Original data at ${hex(u.start, 1)}`;
}
// The order within a step of the replay: smallest first, as the work went. The history only
// records whole steps, so the page calls anything between two of them approximate.
for (let s = 0; s <= LAST; s++) {
  const step = units.filter(u => u.since === s).sort((a, b) => a.size - b.size || a.start - b.start);
  step.forEach((u, k) => { u.rank = (k + 1) / step.length; });
}
const byName = new Map(units.map(u => [u.name, u]));
const users = P.symbols.map(() => []);
for (const u of units) for (const s of u.uses) users[s].push(u.i);
const symbolIndex = new Map(P.symbols.map((s, i) => [s, i]));
const symbolAt = new Map(P.places.map((a, i) => [a, i]));                 // variables and tables by address
const unitAt = a => {
  let lo = 0, hi = units.length - 1;
  while (lo < hi) { const mid = (lo + hi + 1) >> 1; if (units[mid].start <= a) lo = mid; else hi = mid - 1; }
  return units[lo];
};
/** The unit an address lies in, or undefined: the page does not list every byte of the image. */
const holding = a => [unitAt(a)].find(u => a >= u.start && a < u.end);

const catId = id => CATS.findIndex(c => c.id === id);
const PARTS = [
  { id: "code", name: "All code", has: r => r[3] === 1 },
  ...CATS.map((c, i) => ({ id: c.id, name: c.name, has: r => r[2] === i })),
  { id: "all", name: "Code, tables and text", has: () => true },
];
const SHOW = [
  ["all", "Everything", () => true],
  ["source", "Built from source", u => isDone(u)],
  ["original", "Still from the original", u => !isDone(u)],
  ["model", "C drafted by a local AI model", u => u.model && isDone(u)],
  ["claude", "C worked out with Claude", u => !u.model && !u.kept && isDone(u)],
  ["kept", "Assembly and tables", u => u.kept && isDone(u)],
  ["unnamed", "Without a real name", u => u.kind === FUNC && u.placeholder],
  ["uncalled", "Never called directly", u => u.kind === FUNC && !u.callers.length],
];
const SEQ = [[1, "1"], [2, "2–3"], [4, "4–9"], [10, "10–29"], [30, "30 or more"]];
const COLOUR = [
  ["source", "Built from source"], ["how", "How it was made"], ["calls", "How often it is called"], ["named", "Has a real name"],
];

// ---- state -----------------------------------------------------------------------------
const state = { part: "code", query: "", show: "all", colour: "source", sel: -1, zoom: 1, time: LAST, sort: "start", dir: 1 };
const isDone = u => u.since >= 0 && (u.since <= Math.floor(state.time)
  || (u.since === Math.floor(state.time) + 1 && u.rank <= state.time % 1));
let match = new Uint8Array(units.length).fill(1);                   // passes Find and Show
const filtered = () => state.query.trim() !== "" || state.show !== "all";
let blocks = [], listed = [], colours = {};

const el = (tag, props = {}, ...children) => {
  const e = document.createElement(tag);
  for (const [k, v] of Object.entries(props)) {
    if (v === undefined || v === false) continue;
    if (k.startsWith("on")) e.addEventListener(k.slice(2), v);
    else if (k === "class") e.className = v;
    else if (k === "style") e.style.cssText = v;
    else e.setAttribute(k, v === true ? "" : v);
  }
  e.append(...children.filter(c => c !== null && c !== undefined && c !== false));
  return e;
};

// ---- meter -----------------------------------------------------------------------------
/** A category's [functions done, functions, bytes done, bytes] at the shown time. */
function at(id) {
  const a = HISTORY[Math.floor(state.time)][id], b = HISTORY[Math.ceil(state.time)][id], f = state.time % 1;
  return a.map((v, k) => v + (b[k] - v) * f);
}
const codeRegions = {};
for (const r of REGIONS) if (r[3]) codeRegions[CATS[r[2]].id] = (codeRegions[CATS[r[2]].id] || 0) + r[1] - r[0];

function buildMeter() {
  $("rows").replaceChildren(...CATS.map(c => el("button", { type: "button", class: "row", "data-part": c.id, "aria-pressed": "false",
    onclick: () => { set({ part: state.part === c.id ? "code" : c.id }); reveal($("map-title")); } },
    el("span", { class: "name" }, c.name, el("span", { class: "about" }, c.about)),
    el("span", { class: "bar" }, el("span", { class: "fill" })),
    el("span", { class: "share" }), el("span", { class: "amount" }))));
  $("verified").textContent = "✓ The rebuilt program is identical to the original";
  $("verified").title = `SHA-1 ${P.info.sha1}`;
}

function drawMeter() {
  let codeDone = 0, codeAll = 0, allDone = 0, all = 0;
  for (const row of $("rows").children) {
    const c = CATS[catId(row.dataset.part)], [fd, f, bd, b] = at(c.id);
    row.setAttribute("aria-pressed", String(state.part === c.id));
    // Rows with functions count their code; the few constants of such a part do not change its share.
    const share = c.unit ? (Math.round(fd) === Math.round(f) ? 1 : Math.min(bd / (codeRegions[c.id] || b), 0.999)) : bd / b;
    codeDone += c.unit ? share * codeRegions[c.id] : 0; codeAll += codeRegions[c.id] || 0; allDone += bd; all += b;
    row.querySelector(".fill").style.width = share ? `max(3px, ${100 * share}%)` : "0";
    row.querySelector(".share").textContent = percent(share, 1);
    row.querySelector(".amount").textContent = c.unit ? `${int(fd)} of ${plural(f, c.unit)}` : `${int(bd / 1024)} of ${int(b / 1024)} KB`;
  }
  $("hero-value").textContent = percent(codeDone, codeAll);
  $("hero-image").textContent = `and ${percent(allDone, all)} of code, tables and text together`;
}

// ---- colours ---------------------------------------------------------------------------
function readColours() {
  const s = getComputedStyle(document.documentElement), v = n => s.getPropertyValue("--" + n).trim();
  colours = { seq: [1, 2, 3, 4, 5].map(n => v("seq-" + n)) };
  for (const n of ["ink", "ink-2", "source", "original", "second", "third", "how-model", "how-claude", "how-kept", "select"]) colours[n] = v(n);
}
function fillOf(u) {
  if (state.colour === "source") return isDone(u) ? colours.source : colours.original;
  if (state.colour === "how") return !isDone(u) ? colours.original : colours[u.kept ? "how-kept" : u.model ? "how-model" : "how-claude"];
  if (state.colour === "named") return u.kind === FUNC && !u.placeholder ? colours.source : colours.original;
  const n = u.callers.length;
  return n ? colours.seq[SEQ.findLastIndex(([min]) => n >= min)] : colours.original;
}
/** Black or white, whichever reads better on a fill. */
function inkOn(fill) {
  const [r, g, b] = [1, 3, 5].map(i => parseInt(fill.slice(i, i + 2), 16));
  return 0.299 * r + 0.587 * g + 0.114 * b > 150 ? "#191919" : "#ffffff";
}
function drawLegend() {
  const key = (colour, text) => el("span", { class: "key" }, el("span", { class: "swatch", style: `background:${colour}` }), text);
  const out = [];
  if (state.colour === "source") out.push(key(colours.source, "Built from source"), key(colours.original, "From the original"));
  if (state.colour === "how") out.push(key(colours["how-model"], "C drafted by a local AI model"), key(colours["how-claude"], "C worked out with Claude"), key(colours["how-kept"], "Assembly and tables"), key(colours.original, "From the original"));
  if (state.colour === "named") out.push(key(colours.source, "Has a real name"), key(colours.original, "Placeholder or data"));
  if (state.colour === "calls") out.push(key(colours.original, "Not called directly"), ...SEQ.map(([, t], i) => key(colours.seq[i], i ? t : "1 caller")));
  const u = filtered() ? null : units[state.sel];                   // a filter takes over the highlighting
  if (u && u.callers.length) out.push(key(colours.second, `Calls ${u.name}`));
  if (u && u.calls.length) out.push(key(colours.third, `Called by ${u.name}`));
  $("legend").replaceChildren(...out);
}

// ---- map: address order, wrapped like text -----------------------------------------------
const map = $("map"), canvas = $("canvas"), ctx = canvas.getContext("2d");
const HEAD = 26, FOOT = 8;
let W = 0, gutter = 76, perRow = 4096, rowH = 12, gap = 2, hover = -1;

function layout() {
  const part = PARTS.find(p => p.id === state.part);
  blocks = [];
  for (const r of REGIONS) {
    if (!part.has(r)) continue;
    const prev = blocks[blocks.length - 1];
    if (prev && prev.end === r[0] && prev.cat === r[2]) prev.end = r[1];
    else blocks.push({ start: r[0], end: r[1], cat: r[2] });
  }
  gutter = map.clientWidth < 560 ? 60 : 76;
  W = Math.max(120, map.clientWidth - gutter - 12);
  const total = blocks.reduce((n, b) => n + b.end - b.start, 0);
  const inside = units.filter(u => blocks.some(b => u.start >= b.start && u.start < b.end)).length;
  // Unzoomed, everything fits: rows so long that an average block comes out about as wide
  // as it is high, or longer where the rows would get too thin to point at.
  const room = Math.max(120, map.clientHeight - blocks.length * HEAD - FOOT);
  const round = v => { const step = 2 ** Math.max(4, Math.floor(Math.log2(v)) - 2); return Math.max(64, Math.ceil(v / step) * step); };
  const stride = n => room / blocks.reduce((sum, b) => sum + Math.ceil((b.end - b.start) / n), 0);
  let fit = round(Math.sqrt(Math.min(300, total / inside) * W * total / room));
  while (stride(fit) < 7 && fit < total) fit = round(fit * 1.1);
  gap = stride(fit) < 9 ? 1 : 2;
  const high = Math.min(40, stride(fit) - gap);
  perRow = round(fit / state.zoom);
  rowH = Math.min(Math.max(high, 26), high * state.zoom);
  let y = 0;
  for (const b of blocks) {
    b.y = y + HEAD;
    b.rows = Math.ceil((b.end - b.start) / perRow);
    y = b.y + b.rows * (rowH + gap);
  }
  $("map-space").style.height = `${Math.max(y + FOOT, map.clientHeight)}px`;
  const dpr = window.devicePixelRatio || 1;
  canvas.width = Math.round(map.clientWidth * dpr);
  canvas.height = Math.round(map.clientHeight * dpr);
  canvas.style.width = `${map.clientWidth}px`;
  canvas.style.height = `${map.clientHeight}px`;
}

let queued = false;
const redraw = () => { if (!queued) { queued = true; requestAnimationFrame(() => { queued = false; drawMap(); }); } };

function drawMap() {
  const dpr = window.devicePixelRatio || 1, top = map.scrollTop, height = map.clientHeight, stride = rowH + gap;
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  ctx.clearRect(0, 0, map.clientWidth, height);
  ctx.textBaseline = "alphabetic";
  const sel = units[state.sel], callers = new Set(sel ? sel.callers : []), callees = new Set(sel ? sel.calls : []);
  const related = !filtered() && callers.size + callees.size > 0;
  const every = Math.max(1, Math.ceil(16 / stride));                // address labels at least 16px apart
  const outlines = [];
  for (const b of blocks) {
    if (b.y - HEAD > top + height || b.y + b.rows * stride < top) continue;
    ctx.fillStyle = colours.ink;
    ctx.font = "600 13px system-ui, sans-serif";
    ctx.fillText(CATS[b.cat].name, gutter, b.y - 9 - top);
    const w = ctx.measureText(CATS[b.cat].name).width;
    ctx.fillStyle = colours["ink-2"];
    ctx.font = "12px system-ui, sans-serif";
    ctx.fillText(`${hex(b.start, 1)} to ${hex(b.end, 1)}, ${bytes(b.end - b.start)}`, gutter + w + 10, b.y - 9 - top);
    const first = Math.max(0, Math.floor((top - b.y) / stride)), last = Math.min(b.rows - 1, Math.floor((top + height - b.y) / stride));
    let u = unitAt(b.start + first * perRow);
    for (let r = first; r <= last; r++) {
      const from = b.start + r * perRow, to = Math.min(from + perRow, b.end), y = b.y + r * stride - top;
      if (r % every === 0) {
        ctx.fillStyle = colours["ink-2"];
        ctx.font = "11px ui-monospace, Consolas, monospace";
        ctx.textAlign = "right";
        ctx.fillText(from.toString(16).toUpperCase().padStart(6, "0"), gutter - 10, y + Math.min(rowH, 11) / 2 + 5);
        ctx.textAlign = "left";
      }
      while (u && u.start < to) {
        const x0 = gutter + (Math.max(u.start, from) - from) / perRow * W, x1 = gutter + (Math.min(u.end, to) - from) / perRow * W;
        const opens = u.start >= from, closes = u.end <= to, width = Math.max(1, x1 - x0 - (closes && x1 - x0 > 2.5 ? 1 : 0));
        let fill = fillOf(u), alpha = match[u.i] ? 1 : 0.16;
        if (related && u !== sel) {
          if (callers.has(u.i)) fill = colours.second;
          else if (callees.has(u.i)) fill = colours.third;
          else alpha *= 0.32;
        }
        ctx.globalAlpha = alpha;
        ctx.fillStyle = fill;
        const round = Math.min(3, rowH / 3, width / 3);
        if (round > 1 && (opens || closes)) {
          ctx.beginPath();
          ctx.roundRect(x0, y, width, rowH, [opens ? round : 0, closes ? round : 0, closes ? round : 0, opens ? round : 0]);
          ctx.fill();
        } else ctx.fillRect(x0, y, width, rowH);
        ctx.globalAlpha = 1;
        if (opens && rowH >= 14 && width > 34 && match[u.i]) {     // the name, where it fits
          ctx.font = `${rowH >= 18 ? 12 : 11}px system-ui, sans-serif`;
          if (ctx.measureText(u.name).width < width - 12) {
            ctx.fillStyle = alpha > 0.5 ? inkOn(fill) : colours["ink-2"];
            ctx.fillText(u.name, x0 + 6, y + rowH / 2 + 4);
          }
        }
        if (u.i === state.sel || u.i === hover) outlines.push([x0, y, width, u.i === state.sel ? 2 : 1]);
        if (u.end > to) break;                                     // goes on in the next row
        u = units[u.i + 1];
      }
    }
  }
  ctx.strokeStyle = colours.select;
  for (const [x, y, w, line] of outlines) { ctx.lineWidth = line; ctx.strokeRect(x - line / 2, y - line / 2, w + line, rowH + line); }
}

/** The unit under a point of the canvas, or null. */
function pick(x, y) {
  y += map.scrollTop;
  const b = blocks.find(b => y >= b.y && y < b.y + b.rows * (rowH + gap));
  if (!b || x < gutter - 4 || x > gutter + W + 4) return null;
  const a = b.start + Math.floor((y - b.y) / (rowH + gap)) * perRow + Math.min(Math.max((x - gutter) / W, 0), 0.9999) * perRow;
  return a < b.end ? unitAt(Math.floor(a)) : null;
}
const inMap = u => blocks.find(b => u.start >= b.start && u.start < b.end);
const yOf = u => { const b = inMap(u); return b ? b.y + Math.floor((u.start - b.start) / perRow) * (rowH + gap) : 0; };
function showInMap(u) {
  const y = yOf(u);
  if (y < map.scrollTop + 8 || y > map.scrollTop + map.clientHeight - rowH - 20) map.scrollTop = y - map.clientHeight / 2;
}
function zoomTo(z, anchorY = map.clientHeight / 2) {
  z = Math.min(12, Math.max(1, z));
  if (Math.abs(z - state.zoom) < 0.01) return;
  const keep = state.sel >= 0 && inMap(units[state.sel]) && anchorY === map.clientHeight / 2 ? units[state.sel]
    : pick(gutter + W / 2, anchorY) || pick(gutter + 2, anchorY);
  const offset = keep ? yOf(keep) - map.scrollTop : 0;
  state.zoom = z;
  layout();
  if (keep) map.scrollTop = yOf(keep) - offset;
  drawMap();
}

function tooltip(u, x, y) {
  const tip = $("tip");
  if (!u) { tip.hidden = true; return; }
  tip.replaceChildren(el("strong", {}, u.name), el("span", {}, `${hex(u.start)}, ${bytes(u.size)}`), el("span", {}, stateOf(u)),
    u.kind === FUNC ? el("span", {}, `${plural(u.callers.length, "caller")}, calls ${int(u.calls.length)}`) : null);
  tip.hidden = false;
  const card = map.parentElement, left = x + 16 + tip.offsetWidth > card.clientWidth ? x - tip.offsetWidth - 12 : x + 16;
  tip.style.left = `${Math.max(4, left)}px`;
  tip.style.top = `${map.offsetTop + Math.min(y + 14, map.clientHeight - tip.offsetHeight)}px`;
}
map.addEventListener("pointermove", e => {
  if (e.pointerType === "touch") return;
  const r = map.getBoundingClientRect(), u = pick(e.clientX - r.left, e.clientY - r.top);
  if ((u ? u.i : -1) !== hover) { hover = u ? u.i : -1; redraw(); }
  tooltip(u, e.clientX - r.left, e.clientY - r.top);
});
map.addEventListener("pointerleave", () => { hover = -1; tooltip(null); redraw(); });
map.addEventListener("click", e => {
  const r = map.getBoundingClientRect(), u = pick(e.clientX - r.left, e.clientY - r.top);
  if (u) select(u.i, { from: "map" });
});
map.addEventListener("scroll", () => { tooltip(null); redraw(); });
map.addEventListener("wheel", e => {
  if (!e.ctrlKey && !e.metaKey) return;
  e.preventDefault();
  zoomTo(state.zoom * (e.deltaY < 0 ? 1.25 : 0.8), e.clientY - map.getBoundingClientRect().top);
}, { passive: false });
map.addEventListener("keydown", e => {
  const move = { ArrowRight: 1, ArrowLeft: -1, ArrowDown: perRow, ArrowUp: -perRow }[e.key];
  if (e.key === "+" || e.key === "=") zoomTo(state.zoom * 1.5);
  else if (e.key === "-") zoomTo(state.zoom / 1.5);
  else if (move) {
    const pool = units.filter(u => match[u.i] && inMap(u));
    if (!pool.length) return;
    const cur = units[state.sel];
    let next = pool[0];
    if (cur && Math.abs(move) === 1) next = (move > 0 ? pool.find(u => u.start > cur.start) : pool.findLast(u => u.start < cur.start)) || cur;
    else if (cur) {
      const want = cur.start + move;
      next = pool.reduce((best, u) => Math.abs(u.start - want) < Math.abs(best.start - want) ? u : best);
    }
    select(next.i, { from: "keys" });
  } else return;
  e.preventDefault();
});
$("zoom-in").addEventListener("click", () => zoomTo(state.zoom * 1.6));
$("zoom-out").addEventListener("click", () => zoomTo(state.zoom / 1.6));
$("zoom-fit").addEventListener("click", () => zoomTo(1));

// ---- list ------------------------------------------------------------------------------
const COLUMNS = [
  ["start", "Address", "mono", u => hex(u.start)],
  ["name", "Name", "", u => [el("span", { class: "swatch", style: `background:${fillOf(u)}`, "aria-hidden": "true" }), u.name]],
  ["size", "Size", "num", u => int(u.size)],
  ["cat", "Part", "wide-only", u => CATS[u.cat].name],
  ["state", "Built from", "wide-only", u => isDone(u) ? "Source" : "Original"],
  ["callers", "Callers", "num", u => u.kind === FUNC ? int(u.callers.length) : ""],
  ["calls", "Calls", "num wide-only", u => u.kind === FUNC ? int(u.calls.length) : ""],
];
const SORT = { name: u => u.name, cat: u => CATS[u.cat].name, state: u => isDone(u) ? 0 : 1, callers: u => u.callers.length, calls: u => u.calls.length };
const ROW = 33;
function buildList() {
  $("table-head").replaceChildren(...COLUMNS.map(([key, label, cls]) => el("th", { class: cls.replace("mono", ""), scope: "col", "data-key": key },
    el("button", { type: "button", onclick: () => {
      const first = ["size", "callers", "calls"].includes(key) ? -1 : 1;       // big numbers first
      set(state.sort === key ? { dir: -state.dir } : { sort: key, dir: first });
    } }, label))));
}
function sortList() {
  const value = SORT[state.sort] || (u => u[state.sort]);
  listed = units.filter(u => match[u.i] && inMap(u));
  listed.sort((a, b) => { const x = value(a), y = value(b); return (x < y ? -1 : x > y ? 1 : 0) * state.dir || a.start - b.start; });
  for (const th of $("table-head").children) {
    const on = th.dataset.key === state.sort;
    th.setAttribute("aria-sort", on ? (state.dir > 0 ? "ascending" : "descending") : "none");
    th.firstChild.textContent = COLUMNS.find(c => c[0] === th.dataset.key)[1] + (on ? (state.dir > 0 ? " ↑" : " ↓") : "");
  }
}
function drawList() {
  const box = $("list"), first = Math.max(0, Math.floor(box.scrollTop / ROW) - 6), last = Math.min(listed.length, first + Math.ceil(420 / ROW) + 14);
  const spacer = n => el("tr", { class: "spacer", "aria-hidden": "true" }, el("td", { colspan: COLUMNS.length, style: `height:${n * ROW}px` }));
  $("table").setAttribute("aria-rowcount", listed.length + 1);
  $("table-body").replaceChildren(
    ...(first ? [spacer(first)] : []),
    ...listed.slice(first, last).map((u, k) => el("tr", { "aria-rowindex": first + k + 2, "aria-selected": String(u.i === state.sel), onclick: () => select(u.i, { from: "list" }) },
      ...COLUMNS.map(([, , cls, cell]) => el("td", { class: cls }, ...[cell(u)].flat())))),
    ...(last < listed.length ? [spacer(listed.length - last)] : []));
  if (!listed.length) $("table-body").replaceChildren(el("tr", { class: "spacer" }, el("td", { colspan: COLUMNS.length, class: "empty", style: "padding:24px 12px" }, "Nothing matches these filters.")));
}
function drawCount() {
  const size = listed.reduce((n, u) => n + u.size, 0), part = PARTS.find(p => p.id === state.part).name, s = readQuery().symbol;
  const what = s !== undefined ? `${plural(listed.length, "block")} using ${P.symbols[s]}` : `${plural(listed.length, "block")}, ${bytes(size)}`;
  $("count").replaceChildren(`${part}: ${what}. `, filtered() ? el("button", { type: "button", onclick: () => set({ query: "", show: "all" }) }, "Clear the filters") : "");
}
$("list").addEventListener("scroll", () => requestAnimationFrame(drawList));
$("list").addEventListener("keydown", e => {
  const step = { ArrowDown: 1, ArrowUp: -1 }[e.key];
  if (!step || !listed.length) return;
  e.preventDefault();
  const i = listed.findIndex(u => u.i === state.sel);
  select(listed[Math.min(Math.max(i + step, 0), listed.length - 1)].i, { from: "list" });
});
function showInList(u) {
  const i = listed.indexOf(u), box = $("list"), y = i * ROW;
  if (i >= 0 && (y < box.scrollTop || y > box.scrollTop + box.clientHeight - 3 * ROW)) box.scrollTop = y - box.clientHeight / 2;
}

// ---- details ---------------------------------------------------------------------------
const day = new Intl.DateTimeFormat("en", { day: "numeric", month: "short", year: "numeric" });
const moment = new Intl.DateTimeFormat("en", { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit", hourCycle: "h23" });
function stateOf(u) {
  if (isDone(u)) return "Built from source";
  return u.kind === ORIGINAL || u.kind === TABLE ? "Original data" : "Still the original machine code";
}
const KIND = u => u.kind === FUNC ? (CATS[u.cat].unit === "routine" ? "Assembly routine" : "Function") : u.kind === TABLE ? "Data between routines"
  : u.kept ? "Table file" : "Data";
const chipTo = u => el("button", { type: "button", class: "chip", title: `${hex(u.start)}, ${bytes(u.size)}`, onclick: () => select(u.i) }, u.name);
const chipSymbol = s => el("button", { type: "button", class: "chip", title: `${P.places[s] === null ? "" : `${hex(P.places[s])}, `}used by ${plural(users[s].length, "function")}: show them`,
  onclick: () => set({ query: P.symbols[s], part: "code", show: "all" }) }, P.symbols[s]);
function chips(title, items, make, none) {
  const box = el("div", { class: "chips" }), LIMIT = 24;
  box.append(...items.slice(0, LIMIT).map(make));
  if (items.length > LIMIT) box.append(el("button", { type: "button", class: "chip-more", onclick: e => e.target.replaceWith(...items.slice(LIMIT).map(make)) }, `Show all ${int(items.length)}`));
  return el("div", { class: "links" }, el("h4", {}, items.length ? `${title} (${int(items.length)})` : title), items.length ? box : el("p", { class: "quiet" }, none));
}

function drawSide() {
  const side = $("side"), u = units[state.sel];
  side.classList.toggle("open", !!u);
  side.scrollTop = 0;
  if (!u) { side.replaceChildren(starters()); return; }
  const file = u.file >= 0 ? P.files[u.file] : null, when = u.since >= 0 ? HISTORY[u.since] : null;
  const step = (n, label, text) => el("button", { type: "button", class: "button", "aria-label": label, disabled: !units[u.i + n], onclick: () => select(u.i + n) }, text);
  const facts = [["Place", `${hex(u.start)} to ${hex(u.end)}, ${CATS[u.cat].name.replace(/^[A-Z](?=[a-z])/, c => c.toLowerCase())}`],
    ["Size", u.kind === FUNC ? `${plural(u.size, "byte")}, ${plural(u.size / 4, "instruction")}` : bytes(u.size)]];
  if (file) facts.push(["File", el("a", { href: `${REPO}/blob/${BRANCH}/src/${file}`, target: "_blank", rel: "noopener" }, `src/${file}`)]);
  if (when) {
    const how = u.kept ? (u.kind === FUNC ? "Assembly, as in the original. " : "") + "The names and comments are mostly Claude's. "
      : u.kind !== FUNC ? "" : u.model ? "Drafted by a local AI model, checked by the compiler. " : "Worked out with Claude, one function at a time. ";
    facts.push([u.kept ? "Added" : "Matched", `${how}${when.label ? when.label + ", " : ""}${day.format(new Date(when.date))}`]);
  }
  const parts = [
    el("div", { class: "side-bar" }, step(-1, "Previous block", "←"), el("span", { class: "push" }, step(1, "Next block", "→")),
      el("button", { type: "button", class: "button", onclick: e => copy(location.href, e.target, "Copy link") }, "Copy link"),
      el("button", { type: "button", class: "button", onclick: () => select(-1) }, "Close")),
    el("h3", { "aria-live": "polite" }, u.name),
    el("p", { class: "state" }, el("span", { class: "swatch", style: `background:${isDone(u) ? colours.source : colours.original}` }), `${KIND(u)}. ${stateOf(u)}.`),
    el("div", { class: "note", id: "note" }),
    el("dl", { class: "facts" }, ...facts.flatMap(([k, v]) => [el("dt", {}, k), el("dd", {}, v)])),
  ];
  if (u.kind === FUNC) {
    const where = u.ptrs.slice(0, 4).map(a => hex(a, 1)).join(", ") + (u.ptrs.length > 4 ? ` and ${int(u.ptrs.length - 4)} more` : "");
    parts.push(chips("Called by", u.callers.map(i => units[i]), chipTo, u.ptrs.length ? `Nothing calls it directly. Its address is stored in data at ${where}.` : "No direct call to it was found."));
    parts.push(chips("Calls", u.calls.map(i => units[i]), chipTo, "Nothing, as far as direct calls go."));
    if (u.uses.length) parts.push(chips("Data it uses", u.uses, chipSymbol));
  }
  if (file) parts.push(sourceView(u, file));
  else parts.push(el("p", { class: "links quiet" }, u.kind === ORIGINAL ? "No source places this data yet. The build copies it from the original image."
    : "No source file yet. The build assembles it from a disassembly of the original image, which stays on the builder's machine."));
  side.replaceChildren(...parts);
}

/** What the panel offers before anything is picked. */
function starters() {
  const item = (u, note) => el("li", {}, el("button", { type: "button", class: "chip", onclick: () => select(u.i) }, u.name), el("span", {}, note));
  const top = (list, value, n = 6) => [...list].sort((a, b) => value(b) - value(a)).slice(0, n);
  const funcs = units.filter(u => u.kind === FUNC), inC = funcs.filter(u => CATS[u.cat].unit === "function"), left = units.filter(u => !isDone(u));
  const list = (title, rows) => rows.length ? [el("h4", {}, title), el("ul", {}, ...rows)] : [];
  return el("div", { class: "start" }, el("h3", {}, "Pick a block"),
    el("p", { class: "quiet" }, "Click one in the map or the list, or start with one of these. Press / to search."),
    ...list("Called from the most places", top(funcs, u => u.callers.length).map(u => item(u, plural(u.callers.length, "caller")))),
    ...list("Largest functions in C", top(inC, u => u.size).map(u => item(u, bytes(u.size)))),
    ...list("Largest table files", top(units.filter(u => u.kind === PLACED && u.kept), u => u.size).map(u => item(u, bytes(u.size)))),
    ...list("Largest parts not from source yet", top(left, u => u.size).map(u => item(u, bytes(u.size)))));
}

// ---- source code -------------------------------------------------------------------------
const RAW = `${REPO.replace("github.com", "raw.githubusercontent.com")}/${BRANCH}/`;
const BASES = location.hostname.endsWith("github.io") ? [RAW] : ["../", RAW];       // a local copy comes first
const sources = new Map();
function loadSource(file) {
  if (!sources.has(file)) sources.set(file, (async () => {
    for (const base of BASES) {
      try { const r = await fetch(`${base}src/${file}`); if (r.ok) return await r.text(); } catch { /* try the next */ }
    }
    sources.delete(file);
    throw new Error("not available");
  })());
  return sources.get(file);
}
const KEYWORDS = new Set(("auto break case char const continue default do double else enum extern float for goto if int long register return short "
  + "signed sizeof static struct switch typedef union unsigned void volatile while asm").split(" "));
const TOKEN_C = /(\/\*[\s\S]*?\*\/|\/\/[^\n]*)|("(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*')|\b(0[xX][\da-fA-F]+|\d+\.?\d*(?:[eE][-+]?\d+)?)[uUlLfF]*\b|([A-Za-z_]\w*)/g;
// The same groups; the last word class takes an instruction or directive, the first word of its line.
const TOKEN_S = /(\/\*[^\n]*?\*\/|#[^\n]*)|("(?:\\.|[^"\\\n])*")|\b(0x[\da-fA-F]+|\d+\.?\d*(?:e[-+]?\d+)?)\b|(\.?[A-Za-z_][\w$]*)/g;

/** The text as nodes: comments, strings, numbers and keywords marked, known names clickable. */
function highlight(text, own, assembly) {
  const out = document.createDocumentFragment();
  const isKeyword = assembly ? m => /^(?:func|entry|string)$/.test(m[4]) || (/(?:^|\n|;)[ \t]+$/.test(text.slice(Math.max(0, m.index - 40), m.index)))
    : m => KEYWORDS.has(m[4]);
  let at = 0;
  for (const m of text.matchAll(assembly ? TOKEN_S : TOKEN_C)) {
    out.append(text.slice(at, m.index));
    at = m.index + m[0].length;
    const target = m[4] && byName.get(m[4]), symbol = m[4] && symbolIndex.get(m[4]);
    if (m[4] === own) out.append(el("mark", {}, m[0]));
    else if (target) out.append(el("button", { type: "button", title: `Go to ${m[4]}`, onclick: () => { closeDialog(); select(target.i); } }, m[0]));
    else if (symbol !== undefined) out.append(el("button", { type: "button", title: `Show the ${plural(users[symbol].length, "function")} using ${m[4]}`,
      onclick: () => { closeDialog(); set({ query: m[4], part: "code", show: "all" }); } }, m[0]));
    else out.append(m[4] ? (isKeyword(m) ? el("span", { class: "k" }, m[0]) : m[0]) : el("span", { class: m[1] ? "c" : m[2] ? "s" : "n" }, m[0]));
  }
  out.append(text.slice(at));
  return out;
}
/** Line (from 0) where the definition of a unit starts, or 0. */
function definitionLine(text, u) {
  if (u.kind === PLACED || u.kind === ORIGINAL) return 0;
  const m = new RegExp(/\.s$/.test(P.files[u.file]) ? `^(?:func|entry|string)\\s+${u.name}\\b`
    : `^[A-Za-z_][^\\n;/#]*\\b${u.name}\\s*\\([^;{]*\\)\\s*(?:[^;{}()]+;\\s*)*\\{`, "m").exec(text);   // also an old-style definition
  return m ? text.slice(0, m.index).split("\n").length - 1 : 0;
}
/** What the source says about a unit: the comment above its definition, or a table file's introduction. */
function noteOf(text, u) {
  const lines = text.split("\n"), assembly = /\.s$/.test(P.files[u.file]), out = [];
  if (u.kind === PLACED) {
    if (!u.kept || P.units[u.i][2].startsWith(".")) return [];
    let i = lines.findIndex(l => l.startsWith(assembly ? "# " : "/* ") && !/^\/\* [A-Z]+ /.test(l));   // the title
    if (i < 0) return [];
    if (assembly) while (lines[i + 1]?.startsWith("#")) out.push(lines[++i].slice(2));
    else if (!lines[i].includes("*/")) while (lines[i + 1] !== undefined && !lines[i].includes("*/")) out.push(lines[++i].replace("*/", "").trim());
  } else {
    let i = definitionLine(text, u);
    if (assembly) while (i > 0 && lines[i - 1].startsWith("#")) out.unshift(lines[--i].slice(2));
    else if (lines[i - 1]?.endsWith("*/")) {
      do out.unshift(lines[--i].replace(/^\/\*|\*\/$/g, "").trim()); while (i > 0 && !lines[i].startsWith("/*"));
      if (/^[A-Z]+ (0x|D_|F_)/.test(out[0])) return [];
    }
  }
  return out.join("\n").split(/\n\s*\n/).map(p => p.replace(/\s+/g, " ").trim()).filter(Boolean);
}
const LONG = 2500;                                                   // lines shown of a longer file
function codeBlock(text, u) {
  const lines = text.split("\n"), at = definitionLine(text, u), from = lines.length > LONG ? Math.max(0, at - 200) : 0;
  const part = lines.length > LONG ? lines.slice(from, from + LONG).join("\n") : text;
  const pre = el("pre", { class: "code", tabindex: "0", "aria-label": `Source of ${u.name}` }, highlight(part, u.name, /\.s$/.test(P.files[u.file])));
  pre.dataset.line = at - from;
  const cut = lines.length > LONG && el("p", { class: "quiet" }, `Lines ${int(from + 1)} to ${int(Math.min(lines.length, from + LONG))} of ${int(lines.length)}. `,
    el("a", { href: `${REPO}/blob/${BRANCH}/src/${P.files[u.file]}`, target: "_blank", rel: "noopener" }, "The whole file"));
  return { pre, cut };
}
function scrollToLine(pre) {
  const line = +pre.dataset.line, total = pre.textContent.split("\n").length;
  if (line > 3) pre.scrollTop = Math.max(0, (pre.scrollHeight - 20) * line / total - 24);
}
function sourceView(u, file) {
  const others = units.filter(x => x.kind === FUNC && x.file === u.file).length, one = CATS[u.cat].unit || "function";
  const body = el("div", {}, el("p", { class: "quiet" }, "Loading the source…"));
  const tools = el("span", {});
  loadSource(file).then(text => {
    const { pre, cut } = codeBlock(text, u);
    body.replaceChildren(...(cut ? [cut] : []), pre);
    if (body.isConnected) $("note").replaceChildren(...noteOf(text, u).map(p => el("p", {}, p)));
    tools.replaceChildren(
      el("button", { type: "button", class: "text-button", onclick: e => copy(text, e.target, "Copy") }, "Copy"), "  ",
      el("button", { type: "button", class: "text-button", onclick: () => openDialog(text, u, file) }, "Larger"));
    if (pre.isConnected) scrollToLine(pre);
  }, () => body.replaceChildren(el("p", { class: "quiet" }, "The source could not be loaded here. ",
    el("a", { href: `${REPO}/blob/${BRANCH}/src/${file}`, target: "_blank", rel: "noopener" }, "Open it on GitHub"), ".")));
  return el("div", {}, el("div", { class: "source-head" }, el("h4", {}, others > 1 ? `Source (the file holds ${plural(others, one)})` : "Source"), tools), body);
}
const dialog = $("code-dialog"), closeDialog = () => { if (dialog.open) dialog.close(); };
function openDialog(text, u, file) {
  $("code-dialog-title").textContent = `src/${file}`;
  const { pre, cut } = codeBlock(text, u);
  $("code-dialog-body").replaceChildren(...(cut ? [cut] : []), pre);
  dialog.showModal();
  scrollToLine(pre);
}
$("code-dialog-close").addEventListener("click", closeDialog);
dialog.addEventListener("click", e => { if (e.target === dialog) closeDialog(); });
async function copy(text, button, label) {
  try { await navigator.clipboard.writeText(text); button.textContent = "Copied"; } catch { button.textContent = "Copying failed"; }
  setTimeout(() => { button.textContent = label; }, 1500);
}

// ---- history -----------------------------------------------------------------------------
const SERIES = [
  { name: "Game code", colour: "--source", value: e => e.game[2] / e.game[3] },
  { name: "All code", colour: "--second", value: e => {
    let done = 0, all = 0;
    for (const c of CATS) if (c.unit) { const [fd, f, b] = e[c.id]; done += fd === f ? codeRegions[c.id] : b; all += codeRegions[c.id]; }
    return done / all;
  } },
  { name: "Code, tables and text", colour: "--third", value: e => CATS.reduce((n, c) => n + e[c.id][2], 0) / CATS.reduce((n, c) => n + e[c.id][3], 0) },
];
const share = v => percent(v, 1), nameOf = e => e.label || `Commit of ${day.format(new Date(e.date))}`;
const svg = (tag, attrs, ...children) => {
  const e = document.createElementNS("http://www.w3.org/2000/svg", tag);
  for (const [k, v] of Object.entries(attrs)) e.setAttribute(k, v);
  e.append(...children);
  return e;
};
function drawChart() {
  const host = $("chart"), width = Math.max(280, host.clientWidth - 24), height = 250, narrow = width < 560;
  // Wide: each line is named at its end. Narrow: a legend above, and only the value at the end.
  const label = s => (narrow ? "" : s.name + " ") + share(s.value(HISTORY[LAST]));
  ctx.font = "600 13px system-ui, sans-serif";
  const m = { l: 42, r: 18 + Math.max(...SERIES.map(s => ctx.measureText(label(s)).width)), t: 10, b: 26 }, t = HISTORY.map(e => Date.parse(e.date));
  const t0 = t[0], t1 = Math.max(t[LAST], t0 + 3600e3), iw = width - m.l - m.r, ih = height - m.t - m.b;
  const x = v => m.l + (v - t0) / (t1 - t0) * iw, y = v => m.t + (1 - v) * ih;
  const root = svg("svg", { viewBox: `0 0 ${width} ${height}`, height, role: "img", "aria-label": "Share of bytes built from source over time; the table below has the numbers" });
  for (let v = 0; v <= 1.001; v += 0.25) {
    root.append(svg("line", { x1: m.l, x2: width - m.r, y1: y(v), y2: y(v), stroke: v ? "var(--line)" : "var(--axis)" }),
      svg("text", { x: m.l - 8, y: y(v) + 4, "text-anchor": "end" }, `${v * 100}%`));
  }
  const H = 3600e3, D = 24 * H, steps = [3 * H, 6 * H, 12 * H, D, 2 * D, 7 * D, 14 * D, 30 * D, 91 * D, 182 * D, 365 * D];
  const step = steps.find(s => (t1 - t0) / s <= Math.max(1, iw / 100)) || steps[steps.length - 1];
  const fmt = new Intl.DateTimeFormat("en", step < D ? { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit", hourCycle: "h23" } : { day: "numeric", month: "short" });
  const zone = new Date(t0).getTimezoneOffset() * 60e3;
  for (let v = Math.ceil((t0 - zone) / step) * step + zone; v <= t1; v += step)
    root.append(svg("line", { x1: x(v), x2: x(v), y1: y(0), y2: y(0) + 4, stroke: "var(--axis)" }), svg("text", { x: x(v), y: height - 6, "text-anchor": "middle" }, fmt.format(v)));
  const ends = [];
  for (const s of SERIES) {
    root.append(svg("polyline", { points: HISTORY.map((e, i) => `${x(t[i])},${y(s.value(e))}`).join(" "), fill: "none", stroke: `var(${s.colour})`, "stroke-width": 2, "stroke-linejoin": "round", "stroke-linecap": "round" }));
    if (HISTORY.length < 80) HISTORY.forEach((e, i) => root.append(svg("circle", { cx: x(t[i]), cy: y(s.value(e)), r: 4, fill: `var(${s.colour})`, stroke: "var(--surface)", "stroke-width": 2 })));
    ends.push({ s, y: y(s.value(HISTORY[LAST])) });
  }
  ends.sort((a, b) => a.y - b.y);
  ends.forEach((e, i) => { if (i && e.y - ends[i - 1].y < 18) e.y = ends[i - 1].y + 18; });
  for (const e of ends) root.append(svg("text", { class: "end", x: x(t1) + 10, y: e.y + 4 }, label(e.s)));
  const cross = svg("line", { y1: m.t, y2: y(0), stroke: "var(--axis)", visibility: "hidden" }), shown = svg("line", { y1: m.t, y2: y(0), stroke: "var(--ink)", "stroke-width": 1.5, "stroke-dasharray": "6 4", visibility: "hidden" });
  const hit = svg("rect", { class: "hit", x: m.l - 10, y: m.t, width: iw + 20, height: ih, fill: "transparent" });
  root.append(cross, shown, hit);
  const tip = el("div", { class: "tip", hidden: true });
  const nearest = e => {
    const r = root.getBoundingClientRect(), v = t0 + ((e.clientX - r.left) * width / r.width - m.l) / iw * (t1 - t0);
    return t.reduce((best, w, i) => Math.abs(w - v) < Math.abs(t[best] - v) ? i : best, 0);
  };
  hit.addEventListener("pointermove", e => {
    const i = nearest(e), h = HISTORY[i];
    cross.setAttribute("x1", x(t[i])); cross.setAttribute("x2", x(t[i])); cross.setAttribute("visibility", "visible");
    tip.replaceChildren(el("strong", {}, nameOf(h)), el("span", {}, moment.format(new Date(h.date))),
      ...SERIES.map(s => el("span", { class: "key", style: "display:flex" }, el("span", { class: "swatch", style: `background:var(${s.colour});height:3px` }), el("b", { style: "color:var(--ink)" }, share(s.value(h))), s.name)),
      el("span", {}, `${int(h.game[0] + h.libc[0])} functions in C`));
    tip.hidden = false;
    const px = x(t[i]) + 12;
    tip.style.left = `${px + 14 + tip.offsetWidth > host.clientWidth ? px - tip.offsetWidth - 14 : px + 14}px`;
    tip.style.top = `${root.getBoundingClientRect().top - host.getBoundingClientRect().top + 4}px`;
  });
  hit.addEventListener("pointerleave", () => { tip.hidden = true; cross.setAttribute("visibility", "hidden"); });
  hit.addEventListener("click", e => { stop(); set({ time: nearest(e) }); reveal($("map-title")); });
  const legend = el("div", { class: "legend" }, ...SERIES.map(s => el("span", { class: "key" }, el("span", { class: "swatch", style: `background:var(${s.colour})` }), s.name)));
  host.replaceChildren(...(narrow ? [legend] : []), root, tip);
  drawChart.mark = () => {
    const f = Math.floor(state.time), v = t[f] + ((t[f + 1] || t[f]) - t[f]) * (state.time - f);
    shown.setAttribute("x1", x(v)); shown.setAttribute("x2", x(v)); shown.setAttribute("visibility", state.time < LAST ? "visible" : "hidden");
  };
  drawChart.mark();
}
/** A head in two lines, broken at the space nearest its middle, so that the table fits a narrow screen. */
const twoLines = t => {
  const spaces = [...t.matchAll(/ /g)].map(m => m.index);
  if (!spaces.length) return t;
  const at = spaces.reduce((a, b) => Math.abs(b - t.length / 2) < Math.abs(a - t.length / 2) ? b : a);
  return t.slice(0, at) + "\n" + t.slice(at + 1);
};
function drawHistoryTable() {
  const head = ["Date", "Build", "Functions in C", "Routines in assembly", ...SERIES.map(s => s.name), "Named functions", "Named variables"];
  $("history-table").replaceChildren(el("thead", {}, el("tr", {}, ...head.map((t, i) => el("th", { scope: "col", class: i > 1 ? "num" : "" }, twoLines(t))))),
    el("tbody", {}, ...HISTORY.map(e => el("tr", {}, ...[moment.format(new Date(e.date)), nameOf(e), int(e.game[0] + e.libc[0]), int(e.asm[0] + e.boot[0]),
      ...SERIES.map(s => share(s.value(e))), int(e.named), int(e.variables ?? 0)].map((t, i) => el("td", { class: i > 1 ? "num" : i === 1 ? "build-name" : "" }, t))))));
}

// ---- replay ------------------------------------------------------------------------------
let playing = 0;
function stop() { cancelAnimationFrame(playing); playing = 0; $("play").textContent = "Replay the work"; }
$("play").addEventListener("click", () => {
  if (playing) { stop(); drawTime(); return; }
  if (LAST < 1) return;
  const from = state.time >= LAST ? 0 : state.time, begin = performance.now(), PER_STEP = Math.max(250, Math.min(1600, 12000 / LAST));
  $("play").textContent = "Pause";
  const calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
  const frame = now => {
    let time = Math.min(LAST, from + (now - begin) / PER_STEP);
    if (calm && time < LAST) time = Math.floor(time);
    if (time !== state.time) set({ time });
    if (time >= LAST) stop(); else playing = requestAnimationFrame(frame);
  };
  playing = requestAnimationFrame(frame);
});
$("time").max = LAST;
$("time").addEventListener("input", e => { stop(); set({ time: Math.min(LAST, +e.target.value) }); });
function drawTime() {
  $("time").value = state.time;
  const e = HISTORY[Math.ceil(state.time)], when = moment.format(new Date(e.date));
  const text = state.time % 1 ? `On the way to “${nameOf(e)}” (${when}). The order between two builds is approximate.`
    : `${when}: ${nameOf(e)}. ${plural(e.game[0] + e.libc[0], "function")} in C built from source.`;
  $("time-label").replaceChildren(text + " ", state.time < LAST && !playing ? el("button", { type: "button", class: "text-button", onclick: () => set({ time: LAST }) }, "Back to now") : "");
  $("time").setAttribute("aria-valuetext", text);
}

// ---- filters, address bar, theme -----------------------------------------------------------
/** What the search asks for: the address, if it is one, and the variable or table it names, by its
    name, by its address or by its old D_ name. */
function readQuery() {
  const q = state.query.trim(), digits = /^(?:0x|[DF]_)?([0-9a-f]{3,8})$/i.exec(q), address = digits ? parseInt(digits[1], 16) : -1;
  return { q, address, symbol: symbolIndex.get(q) ?? symbolAt.get(address) };
}
function filter() {
  const { q, address, symbol } = readQuery(), low = q.toLowerCase(), show = SHOW.find(s => s[0] === state.show)[2];
  const holder = address >= 0 ? holding(address)?.i : -1;
  const using = symbol !== undefined ? new Set(users[symbol]) : null;
  for (const u of units) {
    const found = !q || (using ? using.has(u.i) : u.i === holder || u.name.toLowerCase().includes(low) || (u.file >= 0 && P.files[u.file].includes(low)));
    match[u.i] = found && show(u) ? 1 : 0;
  }
}
/** Change the state and draw what depends on it. */
function set(patch) {
  const was = { ...state };
  Object.assign(state, patch);
  const changed = k => k in patch && was[k] !== state[k];
  if (changed("part")) { state.zoom = 1; layout(); map.scrollTop = 0; }
  if (changed("time") || changed("part")) drawMeter();
  if (changed("query") || changed("show") || changed("time")) filter();
  if (["query", "show", "part", "sort", "dir"].some(changed) || (changed("time") && state.show !== "all")) {
    sortList();
    if (!changed("time")) $("list").scrollTop = 0;
    drawCount();
  }
  if (changed("time")) { drawTime(); drawChart.mark(); }
  if (["colour", "sel", "query", "show"].some(changed)) drawLegend();
  if (changed("sel")) drawSide();
  drawList();
  redraw();
  for (const [id, key] of [["q", "query"], ["part", "part"], ["show", "show"], ["colour", "colour"]]) if ($(id).value !== state[key]) $(id).value = state[key];
  if (changed("sel") || changed("part") || changed("query")) writeHash();
}
function select(i, { from } = {}) {
  const u = units[i];
  if (u && !inMap(u)) set({ part: REGIONS.find(r => u.start >= r[0] && u.start < r[1])[3] ? "code" : CATS[u.cat].id });
  if (u && !match[i]) set({ query: "", show: "all" });
  set({ sel: u ? i : -1 });
  if (u && from !== "map") showInMap(u);
  if (u && from !== "list") showInList(u);
}
const reveal = e => {
  const r = e.getBoundingClientRect();
  if (r.top < 0 || r.top > innerHeight * 0.6) e.scrollIntoView({ block: "start", behavior: matchMedia("(prefers-reduced-motion: reduce)").matches ? "auto" : "smooth" });
};
function writeHash() {
  const u = units[state.sel], parts = [];
  if (u) parts.push(u.kind === FUNC || u.kind === TABLE ? u.name : hex(u.start));
  if (state.part !== "code") parts.push(`part=${state.part}`);
  if (state.query) parts.push(`find=${encodeURIComponent(state.query)}`);
  history.replaceState(null, "", parts.length ? `#${parts.join("&")}` : location.pathname + location.search);
}
function readHash() {
  let sel = -1;
  for (const part of decodeURI(location.hash.slice(1)).split("&").filter(Boolean)) {
    const [key, value] = part.split("=");
    if (key === "part" && PARTS.some(p => p.id === value)) set({ part: value });
    else if (key === "find" && value) set({ query: decodeURIComponent(value) });
    else if (byName.has(part)) sel = byName.get(part).i;
    else if (/^0x[0-9a-f]+$/i.test(part)) sel = holding(parseInt(part, 16))?.i ?? -1;
  }
  if (sel >= 0) { select(sel); reveal($("map-title")); }
}
const option = ([value, text]) => el("option", { value }, text);
$("part").append(...PARTS.map(p => option([p.id, p.name])));
$("show").append(...SHOW.map(option));
$("colour").append(...COLOUR.map(option));
$("filters").addEventListener("submit", e => { e.preventDefault(); if (listed.length) select(listed[0].i); });
$("q").addEventListener("input", e => set({ query: e.target.value }));
for (const id of ["part", "show", "colour"]) $(id).addEventListener("change", e => set({ [id]: e.target.value }));
document.addEventListener("keydown", e => {
  const typing = e.target.closest("input, select, textarea");
  if (e.key === "/" && !typing) { e.preventDefault(); $("q").focus(); $("q").select(); }
  else if (e.key === "Escape" && !dialog.open && state.sel >= 0 && !typing) select(-1);
});
window.addEventListener("hashchange", readHash);

const dark = () => document.documentElement.dataset.theme ? document.documentElement.dataset.theme === "dark" : matchMedia("(prefers-color-scheme: dark)").matches;
function themed() {
  readColours();
  $("theme").textContent = dark() ? "Light theme" : "Dark theme";
  drawLegend(); drawSide(); drawList(); redraw();
}
$("theme").addEventListener("click", () => {
  const next = dark() ? "light" : "dark";
  document.documentElement.dataset.theme = next;
  try { localStorage.setItem("fv2-theme", next); } catch { /* private window */ }
  themed();
});
matchMedia("(prefers-color-scheme: dark)").addEventListener("change", themed);

// ---- start ---------------------------------------------------------------------------------
readColours();
$("repo").href = REPO;
buildMeter(); buildList(); layout(); filter(); sortList();
drawMeter(); drawCount(); drawTime(); drawHistoryTable(); drawChart(); themed();
for (const [id, key] of [["part", "part"], ["show", "show"], ["colour", "colour"]]) $(id).value = state[key];
readHash();
let width = innerWidth;
new ResizeObserver(() => { layout(); redraw(); }).observe(map);
window.addEventListener("resize", () => { if (innerWidth !== width) { width = innerWidth; drawChart(); drawList(); } });
})();
