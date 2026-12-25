/* Pramuka Quest - logika lokal (offline-first).
   Semua progress tersimpan di perangkat lewat localStorage,
   jadi aplikasi tetap full berfungsi tanpa internet dan tanpa akun. */

import { ACHIEVEMENTS, ARTICLES, LEVELS, QUESTS, SAKU, SKK, SKU } from "../data/content";

const KEY = "pramuka-quest-state-v1";

interface Member { id: string; name: string; golongan: string; xp: number }
interface Activity { text: string; xp: number; at: string }

interface State {
  profile: { name: string; golongan: string; gudep: string; regu: string };
  xp: number;
  skuDone: string[];
  skkDone: string[];
  readArticles: string[];
  bookmarks: string[]; // "artikel:<slug>" | "saku:<id>"
  counters: Record<string, Record<string, number>>; // tanggal -> actionKey -> jumlah
  questClaims: string[]; // "<questId>@<periode>"
  quiz: { answered: number; correct: number; sessions: number; perfect: number; best: number };
  streak: { days: number; last: string };
  activity: Activity[];
  members: Member[];
}

const todayKey = (d = new Date()) =>
  `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;

function weekKey(d = new Date()) {
  const date = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()));
  const day = date.getUTCDay() || 7;
  date.setUTCDate(date.getUTCDate() + 4 - day);
  const yearStart = new Date(Date.UTC(date.getUTCFullYear(), 0, 1));
  const week = Math.ceil(((date.getTime() - yearStart.getTime()) / 86400000 + 1) / 7);
  return `${date.getUTCFullYear()}-W${String(week).padStart(2, "0")}`;
}

const fresh = (): State => ({
  profile: { name: "Pramuka Muda", golongan: "penggalang", gudep: "", regu: "" },
  xp: 0,
  skuDone: [],
  skkDone: [],
  readArticles: [],
  bookmarks: [],
  counters: {},
  questClaims: [],
  quiz: { answered: 0, correct: 0, sessions: 0, perfect: 0, best: 0 },
  streak: { days: 0, last: "" },
  activity: [],
  members: [],
});

function load(): State {
  try {
    const raw = localStorage.getItem(KEY);
    if (!raw) return fresh();
    const parsed = JSON.parse(raw);
    return { ...fresh(), ...parsed, profile: { ...fresh().profile, ...(parsed.profile || {}) }, quiz: { ...fresh().quiz, ...(parsed.quiz || {}) }, streak: { ...fresh().streak, ...(parsed.streak || {}) } };
  } catch {
    return fresh();
  }
}

let state = load();

function save() {
  try { localStorage.setItem(KEY, JSON.stringify(state)); } catch { /* penyimpanan penuh: abaikan */ }
}

function levelOf(xp: number) {
  let current = LEVELS[0];
  for (const l of LEVELS) if (xp >= l.minXp) current = l;
  const next = LEVELS.find((l) => l.minXp > xp) || null;
  const span = next ? next.minXp - current.minXp : 1;
  const pct = next ? Math.min(100, Math.round(((xp - current.minXp) / span) * 100)) : 100;
  return { ...current, next, pct };
}

function toast(msg: string, kind: "success" | "info" | "error" = "success") {
  const el = document.getElementById("toast");
  const text = document.getElementById("toast-text");
  if (!el || !text) return;
  text.textContent = msg;
  el.dataset.kind = kind;
  el.classList.add("show");
  window.clearTimeout((toast as any)._t);
  (toast as any)._t = window.setTimeout(() => el.classList.remove("show"), 2600);
}

function confetti() {
  // Hormati reduced-motion dan browser tanpa Web Animations API:
  // confetti tidak boleh menggagalkan penyimpanan progress.
  if (window.matchMedia?.("(prefers-reduced-motion: reduce)").matches) return;
  if (typeof document.createElement("span").animate !== "function") return;
  const colors = ["#8b5cf6", "#ff4d97", "#14d6c4", "#ffd633", "#b4e82a", "#ff7a3d"];
  for (let i = 0; i < 26; i++) {
    const piece = document.createElement("span");
    piece.className = "confetti";
    const size = 7 + Math.random() * 7;
    piece.style.width = `${size}px`;
    piece.style.height = `${size}px`;
    piece.style.background = colors[i % colors.length];
    piece.style.left = `${42 + Math.random() * 16}vw`;
    piece.style.top = "38vh";
    document.body.appendChild(piece);
    const dx = (Math.random() - 0.5) * 320;
    const dy = 140 + Math.random() * 260;
    piece.animate(
      [
        { transform: "translate(0,0) rotate(0deg)", opacity: 1 },
        { transform: `translate(${dx}px, ${dy}px) rotate(${Math.random() * 540 - 270}deg)`, opacity: 0 },
      ],
      { duration: 950 + Math.random() * 500, easing: "cubic-bezier(.16,1,.3,1)" },
    ).onfinish = () => piece.remove();
  }
}

function record(actionKey: string, amount = 1) {
  const day = todayKey();
  state.counters[day] = state.counters[day] || {};
  state.counters[day][actionKey] = (state.counters[day][actionKey] || 0) + amount;
  // simpan 60 hari terakhir saja
  const days = Object.keys(state.counters).sort();
  while (days.length > 60) delete state.counters[days.shift()!];
}

function countFor(actionKey: string, period: "daily" | "weekly") {
  if (period === "daily") return state.counters[todayKey()]?.[actionKey] || 0;
  const wk = weekKey();
  let total = 0;
  for (const [day, actions] of Object.entries(state.counters)) {
    if (weekKey(new Date(`${day}T12:00:00`)) === wk) total += actions[actionKey] || 0;
  }
  return total;
}

function logActivity(text: string, xp: number) {
  state.activity.unshift({ text, xp, at: new Date().toISOString() });
  state.activity = state.activity.slice(0, 30);
}

function addXp(amount: number, reason: string) {
  if (amount === 0) return;
  const before = levelOf(state.xp).level;
  state.xp = Math.max(0, state.xp + amount);
  logActivity(reason, amount);
  const after = levelOf(state.xp);
  if (after.level > before) {
    confetti();
    toast(`Naik level ${after.level} - ${after.name}`);
  }
}

function touchStreak() {
  const today = todayKey();
  if (state.streak.last === today) return;
  const yesterday = todayKey(new Date(Date.now() - 86400000));
  state.streak.days = state.streak.last === yesterday ? state.streak.days + 1 : 1;
  state.streak.last = today;
  save();
}

function metricValue(metric: string): number {
  switch (metric) {
    case "sku": return state.skuDone.length;
    case "skk": return state.skkDone.length;
    case "material": return state.skuDone.length + state.skkDone.length;
    case "article": return state.readArticles.length;
    case "quizAnswered": return state.quiz.answered;
    case "quizPerfect": return state.quiz.perfect;
    case "streak": return state.streak.days;
    case "questClaimed": return state.questClaims.length;
    case "xp": return state.xp;
    default: return 0;
  }
}

const fmt = (n: number) => n.toLocaleString("id-ID");
const initials = (name: string) =>
  name.trim().split(/\s+/).slice(0, 2).map((w) => w[0]?.toUpperCase() || "").join("") || "PQ";
const golonganLabel = (id: string) =>
  ({ siaga: "Siaga", penggalang: "Penggalang", penegak: "Penegak", pandega: "Pandega" } as Record<string, string>)[id] || id;

function bindValues() {
  const lvl = levelOf(state.xp);
  const skuForGolongan = SKU.filter((s) => s.golongan === state.profile.golongan);
  const skuDoneGolongan = skuForGolongan.filter((s) => state.skuDone.includes(s.id)).length;
  const achUnlocked = ACHIEVEMENTS.filter((a) => metricValue(a.metric) >= a.target).length;
  const dailyQuests = QUESTS.filter((q) => q.type === "daily");
  const dailyClaimed = dailyQuests.filter((q) => state.questClaims.includes(`${q.id}@${todayKey()}`)).length;

  const values: Record<string, string> = {
    xp: fmt(state.xp),
    level: String(lvl.level),
    levelName: lvl.name,
    xpNext: lvl.next ? `${fmt(state.xp)} / ${fmt(lvl.next.minXp)} XP` : `${fmt(state.xp)} XP - level tertinggi`,
    streak: String(state.streak.days),
    skuDone: String(state.skuDone.length),
    skuTotal: String(SKU.length),
    skuGolonganDone: String(skuDoneGolongan),
    skuGolonganTotal: String(skuForGolongan.length),
    skuPct: `${skuForGolongan.length ? Math.round((skuDoneGolongan / skuForGolongan.length) * 100) : 0}%`,
    skkDone: String(state.skkDone.length),
    skkTotal: String(SKK.length),
    skkPct: `${Math.round((state.skkDone.length / SKK.length) * 100)}%`,
    articleRead: String(state.readArticles.length),
    articleTotal: String(ARTICLES.length),
    sakuTotal: String(SAKU.length),
    bookmarkCount: String(state.bookmarks.length),
    achievementUnlocked: String(achUnlocked),
    achievementTotal: String(ACHIEVEMENTS.length),
    achievementPct: `${Math.round((achUnlocked / ACHIEVEMENTS.length) * 100)}%`,
    profileName: state.profile.name,
    profileInitials: initials(state.profile.name),
    profileGolongan: golonganLabel(state.profile.golongan),
    profileMeta: [golonganLabel(state.profile.golongan), state.profile.regu, state.profile.gudep ? `Gudep ${state.profile.gudep}` : ""].filter(Boolean).join(" - "),
    questToday: `${dailyClaimed}/${dailyQuests.length}`,
    quizBest: state.quiz.best ? `${state.quiz.best}%` : "-",
    quizSessions: String(state.quiz.sessions),
  };
  document.querySelectorAll<HTMLElement>("[data-bind]").forEach((el) => {
    const key = el.dataset.bind!;
    if (key in values) el.textContent = values[key];
  });
  document.querySelectorAll<HTMLElement>("[data-bind-width]").forEach((el) => {
    const key = el.dataset.bindWidth!;
    const pct =
      key === "xp" ? lvl.pct :
      key === "sku" ? (skuForGolongan.length ? (skuDoneGolongan / skuForGolongan.length) * 100 : 0) :
      key === "skk" ? (state.skkDone.length / SKK.length) * 100 :
      key === "achievement" ? (achUnlocked / ACHIEVEMENTS.length) * 100 :
      key === "quest" ? (dailyClaimed / dailyQuests.length) * 100 : 0;
    el.style.width = `${pct}%`;
  });

  // aktivitas terakhir
  document.querySelectorAll<HTMLElement>("[data-activity-list]").forEach((list) => {
    if (!state.activity.length) {
      list.innerHTML = `<div class="empty-state" style="box-shadow:none;"><div class="big-mark">0</div><h3>Belum Ada Aktivitas</h3><p>Selesaikan SKU, baca artikel, atau ikuti quiz untuk mulai mengumpulkan XP.</p><a href="/sku" class="btn btn-violet">Mulai Belajar</a></div>`;
      return;
    }
    list.innerHTML = state.activity.slice(0, 8).map((a) => `
      <div class="quest-row">
        <div class="q-title">${escapeHtml(a.text)}<div class="mono" style="opacity:.6; margin-top:2px;">${new Date(a.at).toLocaleDateString("id-ID", { day: "numeric", month: "short" })} ${new Date(a.at).toLocaleTimeString("id-ID", { hour: "2-digit", minute: "2-digit" })}</div></div>
        ${a.xp ? `<span class="q-xp">${a.xp > 0 ? "+" : ""}${a.xp} XP</span>` : ""}
      </div>`).join("");
  });
}

function escapeHtml(s: string) {
  return s.replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]!));
}

/* ---------- Bottom sheet & dialog (adaptasi ExpoKit) ---------- */

let sheetAction: (() => void) | null = null;

function openSheet(opts: { kicker: string; title: string; body: string; steps?: string[]; actionLabel?: string; onAction?: () => void; bookmarkKey?: string }) {
  const backdrop = document.getElementById("sheet-backdrop");
  const sheet = document.getElementById("sheet");
  if (!backdrop || !sheet) return;
  sheet.querySelector("[data-sheet-kicker]")!.textContent = opts.kicker;
  sheet.querySelector("[data-sheet-title]")!.textContent = opts.title;
  sheet.querySelector("[data-sheet-body]")!.textContent = opts.body;
  const stepsEl = sheet.querySelector<HTMLElement>("[data-sheet-steps]")!;
  stepsEl.innerHTML = (opts.steps || []).map((s, i) => `<li><span class="step-no">${i + 1}</span><span>${escapeHtml(s)}</span></li>`).join("");
  stepsEl.style.display = opts.steps?.length ? "" : "none";
  const actionBtn = sheet.querySelector<HTMLButtonElement>("[data-sheet-action]")!;
  if (opts.actionLabel && opts.onAction) {
    actionBtn.textContent = opts.actionLabel;
    actionBtn.style.display = "";
    sheetAction = () => { opts.onAction!(); closeSheet(); refresh(); };
  } else {
    actionBtn.style.display = "none";
    sheetAction = null;
  }
  const bmBtn = sheet.querySelector<HTMLButtonElement>("[data-sheet-bookmark]")!;
  if (opts.bookmarkKey) {
    bmBtn.style.display = "";
    bmBtn.dataset.bookmark = opts.bookmarkKey;
    syncBookmarkButtons();
  } else {
    bmBtn.style.display = "none";
  }
  backdrop.classList.add("open");
  sheet.classList.add("open");
  document.body.classList.add("no-scroll");
}

function closeSheet() {
  document.getElementById("sheet-backdrop")?.classList.remove("open");
  document.getElementById("sheet")?.classList.remove("open");
  document.body.classList.remove("no-scroll");
}

let dialogAction: (() => void) | null = null;
function openDialog(title: string, body: string, confirmLabel: string, onConfirm: () => void) {
  const backdrop = document.getElementById("dialog-backdrop");
  const dialog = document.getElementById("dialog");
  if (!backdrop || !dialog) return;
  dialog.querySelector("[data-dialog-title]")!.textContent = title;
  dialog.querySelector("[data-dialog-body]")!.textContent = body;
  dialog.querySelector("[data-dialog-confirm]")!.textContent = confirmLabel;
  dialogAction = onConfirm;
  backdrop.classList.add("open");
  dialog.classList.add("open");
  document.body.classList.add("no-scroll");
}
function closeDialog() {
  document.getElementById("dialog-backdrop")?.classList.remove("open");
  document.getElementById("dialog")?.classList.remove("open");
  document.body.classList.remove("no-scroll");
}

/* ---------- Toggle selesai / bookmark ---------- */

function toggleMateri(kind: "sku" | "skk", id: string) {
  const list = kind === "sku" ? state.skuDone : state.skkDone;
  const item = (kind === "sku" ? SKU : SKK).find((m) => m.id === id);
  if (!item) return;
  const idx = list.indexOf(id);
  if (idx >= 0) {
    list.splice(idx, 1);
    addXp(-item.xp, `${kind.toUpperCase()} dibatalkan: ${item.title}`);
    toast("Ditandai belum selesai", "info");
  } else {
    list.push(id);
    record(kind === "sku" ? "complete_sku" : "complete_skk");
    record("complete_material");
    addXp(item.xp, `${kind.toUpperCase()} selesai: ${item.title}`);
    confetti();
    toast(`+${item.xp} XP - ${item.title}`);
  }
  save();
}

function syncMateriButtons() {
  document.querySelectorAll<HTMLElement>("[data-materi-card]").forEach((card) => {
    const [kind, id] = (card.dataset.materiCard || "").split(":");
    const done = (kind === "sku" ? state.skuDone : state.skkDone).includes(id);
    card.classList.toggle("is-done", done);
    const badge = card.querySelector<HTMLElement>("[data-done-badge]");
    if (badge) badge.style.display = done ? "" : "none";
    const bar = card.querySelector<HTMLElement>("[data-materi-progress]");
    if (bar) bar.style.width = done ? "100%" : "0%";
    const btn = card.querySelector<HTMLButtonElement>("[data-toggle-materi]");
    if (btn) {
      btn.textContent = done ? "Sudah Selesai" : "Tandai Selesai";
      btn.classList.toggle("btn-lime", done);
      btn.setAttribute("aria-pressed", String(done));
    }
  });
}

function syncBookmarkButtons() {
  document.querySelectorAll<HTMLButtonElement>("[data-bookmark]").forEach((btn) => {
    const saved = state.bookmarks.includes(btn.dataset.bookmark!);
    btn.textContent = saved ? "Tersimpan" : "Simpan";
    btn.classList.toggle("btn-lime", saved);
    btn.setAttribute("aria-pressed", String(saved));
  });
  document.querySelectorAll<HTMLElement>("[data-read-badge]").forEach((badge) => {
    badge.style.display = state.readArticles.includes(badge.dataset.readBadge!) ? "" : "none";
  });
}

function toggleBookmark(key: string) {
  const idx = state.bookmarks.indexOf(key);
  if (idx >= 0) {
    state.bookmarks.splice(idx, 1);
    toast("Bookmark dihapus", "info");
  } else {
    state.bookmarks.push(key);
    toast("Disimpan ke bookmark");
  }
  save();
}

/* ---------- Quest ---------- */

function questPeriod(q: (typeof QUESTS)[number]) {
  return q.type === "daily" ? todayKey() : weekKey();
}

function syncQuests() {
  document.querySelectorAll<HTMLElement>("[data-quest-card]").forEach((card) => {
    const quest = QUESTS.find((q) => q.id === card.dataset.questCard);
    if (!quest) return;
    const progress = Math.min(quest.target, countFor(quest.actionKey, quest.type));
    const claimed = state.questClaims.includes(`${quest.id}@${questPeriod(quest)}`);
    card.classList.toggle("done", claimed);
    const label = card.querySelector<HTMLElement>("[data-quest-progress-label]");
    if (label) label.textContent = `${progress}/${quest.target}`;
    const bar = card.querySelector<HTMLElement>("[data-quest-progress]");
    if (bar) bar.style.width = `${(progress / quest.target) * 100}%`;
    const btn = card.querySelector<HTMLButtonElement>("[data-claim-quest]");
    if (btn) {
      btn.disabled = claimed || progress < quest.target;
      btn.textContent = claimed ? "Sudah Diklaim" : progress >= quest.target ? `Klaim +${quest.xp} XP` : "Belum Tercapai";
      btn.classList.toggle("btn-lime", !claimed && progress >= quest.target);
    }
  });
  // bonus harian
  const bonusBtn = document.querySelector<HTMLButtonElement>("[data-claim-bonus]");
  if (bonusBtn) {
    const daily = QUESTS.filter((q) => q.type === "daily");
    const allClaimed = daily.every((q) => state.questClaims.includes(`${q.id}@${todayKey()}`));
    const bonusClaimed = state.questClaims.includes(`bonus-daily@${todayKey()}`);
    bonusBtn.disabled = !allClaimed || bonusClaimed;
    bonusBtn.textContent = bonusClaimed ? "Bonus Sudah Diklaim" : allClaimed ? "Klaim Bonus +50 XP" : "Selesaikan Semua Quest Dulu";
    bonusBtn.classList.toggle("btn-lime", allClaimed && !bonusClaimed);
  }
}

/* ---------- Achievement ---------- */

function syncAchievements() {
  document.querySelectorAll<HTMLElement>("[data-achievement-card]").forEach((card) => {
    const def = ACHIEVEMENTS.find((a) => a.id === card.dataset.achievementCard);
    if (!def) return;
    const value = Math.min(def.target, metricValue(def.metric));
    const unlocked = value >= def.target;
    card.classList.toggle("is-locked", !unlocked);
    card.classList.toggle("is-unlocked", unlocked);
    const label = card.querySelector<HTMLElement>("[data-achievement-progress-label]");
    if (label) label.textContent = unlocked ? "TERBUKA" : `${fmt(value)}/${fmt(def.target)}`;
    const bar = card.querySelector<HTMLElement>("[data-achievement-progress]");
    if (bar) bar.style.width = `${(value / def.target) * 100}%`;
  });
}

/* ---------- Leaderboard lokal ---------- */

function renderLeaderboard() {
  const list = document.querySelector<HTMLElement>("[data-leaderboard-list]");
  if (!list) return;
  const entries = [
    { id: "self", name: state.profile.name, golongan: golonganLabel(state.profile.golongan), xp: state.xp, self: true },
    ...state.members.map((m) => ({ ...m, golongan: golonganLabel(m.golongan), self: false })),
  ].sort((a, b) => b.xp - a.xp);
  const colors = ["var(--yellow)", "var(--lime)", "var(--orange)"];
  list.innerHTML = entries.map((e, i) => `
    <article class="item" style="--c:${colors[i] || "var(--paper)"}">
      <div class="item-body lb-row">
        <div class="lb-rank">#${i + 1}</div>
        <div class="lb-avatar">${escapeHtml(initials(e.name))}</div>
        <div style="flex:1; min-width:0;">
          <b>${escapeHtml(e.name)}${e.self ? " (kamu)" : ""}</b>
          <div class="mono" style="opacity:.65;">${escapeHtml(e.golongan)} - Level ${levelOf(e.xp).level} ${levelOf(e.xp).name}</div>
        </div>
        <span class="price-tag">${fmt(e.xp)} XP</span>
        ${e.self ? "" : `<div class="lb-actions">
          <button class="btn btn-sm" data-member-xp="${e.id}" aria-label="Tambah 10 XP untuk ${escapeHtml(e.name)}">+10</button>
          <button class="btn btn-sm btn-pink" data-member-remove="${e.id}" aria-label="Hapus ${escapeHtml(e.name)}">Hapus</button>
        </div>`}
      </div>
    </article>`).join("");
  const note = document.querySelector<HTMLElement>("[data-leaderboard-note]");
  if (note) note.textContent = state.members.length
    ? `${entries.length} anggota di papan peringkat perangkat ini.`
    : "Baru kamu di sini. Tambahkan anggota regumu untuk membandingkan XP di perangkat ini.";
}

/* ---------- Bookmark page ---------- */

function renderBookmarks() {
  const list = document.querySelector<HTMLElement>("[data-bookmark-list]");
  if (!list) return;
  const empty = document.querySelector<HTMLElement>("[data-bookmark-empty]");
  if (!state.bookmarks.length) {
    list.innerHTML = "";
    if (empty) empty.style.display = "";
    return;
  }
  if (empty) empty.style.display = "none";
  list.innerHTML = state.bookmarks.map((key) => {
    const [kind, id] = key.split(/:(.+)/);
    if (kind === "artikel") {
      const a = ARTICLES.find((x) => x.slug === id);
      if (!a) return "";
      return `<article class="item" style="--c:${a.color}"><div class="item-body">
        <span class="mono" style="opacity:.7;">ARTIKEL - ${escapeHtml(a.category)}</span>
        <div class="item-head"><h3>${escapeHtml(a.title)}</h3><span class="xp-tag">+${a.xp} XP</span></div>
        <p class="description">${escapeHtml(a.excerpt)}</p>
        <div class="card-actions"><a class="btn btn-sm btn-violet" href="/artikel/${a.slug}">Baca</a>
        <button class="btn btn-sm" data-bookmark="${key}">Hapus</button></div>
      </div></article>`;
    }
    const s = SAKU.find((x) => x.id === id);
    if (!s) return "";
    return `<article class="item" style="--c:${s.color}"><div class="item-body">
      <span class="mono" style="opacity:.7;">SAKU - ${escapeHtml(s.category)}</span>
      <div class="item-head"><h3>${escapeHtml(s.title)}</h3></div>
      <p class="description">${escapeHtml(s.summary)}</p>
      <div class="card-actions"><a class="btn btn-sm btn-violet" href="/saku">Buka Saku</a>
      <button class="btn btn-sm" data-bookmark="${key}">Hapus</button></div>
    </div></article>`;
  }).join("");
  syncBookmarkButtons();
}

/* ---------- Quiz ---------- */

interface QuizQ { id: string; category: string; question: string; options: string[]; answer: number; explain: string }

function initQuiz() {
  const root = document.getElementById("quiz-root");
  const dataEl = document.getElementById("quiz-data");
  if (!root || !dataEl) return;
  const bank: QuizQ[] = JSON.parse(dataEl.textContent || "[]");
  let questions: QuizQ[] = [];
  let index = 0;
  let correct = 0;
  let answered = false;

  const startScreen = root.querySelector<HTMLElement>("[data-quiz-start]")!;
  const playScreen = root.querySelector<HTMLElement>("[data-quiz-play]")!;
  const resultScreen = root.querySelector<HTMLElement>("[data-quiz-result]")!;

  function show(screen: HTMLElement) {
    [startScreen, playScreen, resultScreen].forEach((s) => (s.style.display = s === screen ? "" : "none"));
  }

  function start(category: string) {
    const pool = category === "semua" ? bank : bank.filter((q) => q.category === category);
    questions = [...pool].sort(() => Math.random() - 0.5).slice(0, Math.min(10, pool.length));
    index = 0;
    correct = 0;
    show(playScreen);
    renderQuestion();
  }

  function renderQuestion() {
    answered = false;
    const q = questions[index];
    playScreen.querySelector("[data-quiz-counter]")!.textContent = `Soal ${index + 1} dari ${questions.length}`;
    playScreen.querySelector("[data-quiz-category]")!.textContent = q.category;
    playScreen.querySelector("[data-quiz-question]")!.textContent = q.question;
    const bar = playScreen.querySelector<HTMLElement>("[data-quiz-progress]")!;
    bar.style.width = `${(index / questions.length) * 100}%`;
    const explain = playScreen.querySelector<HTMLElement>("[data-quiz-explain]")!;
    explain.style.display = "none";
    const nextBtn = playScreen.querySelector<HTMLButtonElement>("[data-quiz-next]")!;
    nextBtn.style.display = "none";
    nextBtn.textContent = index === questions.length - 1 ? "Lihat Hasil" : "Soal Berikutnya";
    const optionsEl = playScreen.querySelector<HTMLElement>("[data-quiz-options]")!;
    optionsEl.innerHTML = q.options.map((opt, i) =>
      `<button class="quiz-option" data-quiz-option="${i}"><span class="quiz-letter">${"ABCD"[i]}</span><span>${escapeHtml(opt)}</span></button>`).join("");
    optionsEl.querySelectorAll<HTMLButtonElement>("[data-quiz-option]").forEach((btn) => {
      btn.addEventListener("click", () => {
        if (answered) return;
        answered = true;
        const picked = Number(btn.dataset.quizOption);
        const isCorrect = picked === q.answer;
        if (isCorrect) correct++;
        state.quiz.answered++;
        if (isCorrect) state.quiz.correct++;
        record("answer_quiz");
        save();
        optionsEl.querySelectorAll<HTMLButtonElement>("[data-quiz-option]").forEach((b) => {
          b.disabled = true;
          if (Number(b.dataset.quizOption) === q.answer) b.classList.add("is-correct");
          else if (b === btn) b.classList.add("is-wrong");
        });
        explain.textContent = `${isCorrect ? "Benar. " : "Belum tepat. "}${q.explain}`;
        explain.style.display = "";
        nextBtn.style.display = "";
        bindValues();
      });
    });
  }

  function finish() {
    const total = questions.length;
    const pct = Math.round((correct / total) * 100);
    const xpEarned = correct * 5 + (correct === total ? 20 : 0);
    state.quiz.sessions++;
    if (correct === total) state.quiz.perfect++;
    state.quiz.best = Math.max(state.quiz.best, pct);
    record("finish_quiz");
    addXp(xpEarned, `Quiz selesai: ${correct}/${total} benar`);
    save();
    resultScreen.querySelector("[data-quiz-score]")!.textContent = `${correct}/${total}`;
    resultScreen.querySelector("[data-quiz-pct]")!.textContent = `${pct}% benar`;
    resultScreen.querySelector("[data-quiz-xp]")!.textContent = `+${xpEarned} XP`;
    resultScreen.querySelector("[data-quiz-message]")!.textContent =
      pct === 100 ? "Sempurna. Kamu siap jadi instruktur regu." :
      pct >= 70 ? "Bagus. Sedikit lagi menuju sempurna." :
      pct >= 40 ? "Cukup baik. Baca lagi materinya lalu coba lagi." :
      "Tidak apa-apa, semua ahli mulai dari sini. Pelajari Saku Pramuka lalu ulangi.";
    if (pct >= 70) confetti();
    show(resultScreen);
    refresh();
  }

  root.querySelectorAll<HTMLButtonElement>("[data-quiz-start-category]").forEach((btn) => {
    btn.addEventListener("click", () => start(btn.dataset.quizStartCategory || "semua"));
  });
  playScreen.querySelector("[data-quiz-next]")?.addEventListener("click", () => {
    index++;
    if (index >= questions.length) finish();
    else renderQuestion();
  });
  resultScreen.querySelector("[data-quiz-again]")?.addEventListener("click", () => show(startScreen));
  show(startScreen);
}

/* ---------- Search & filter generik ---------- */

function initSearchFilter() {
  document.querySelectorAll<HTMLElement>("[data-filter-scope]").forEach((scope) => {
    const items = () => [...scope.querySelectorAll<HTMLElement>("[data-search-item]")];
    const empty = scope.querySelector<HTMLElement>("[data-filter-empty]");
    let query = "";
    let filter = "semua";

    function apply() {
      let visible = 0;
      for (const item of items()) {
        const matchText = !query || (item.dataset.searchText || "").toLowerCase().includes(query);
        const matchFilter = filter === "semua" || (item.dataset.filterValue || "").split(" ").includes(filter);
        const show = matchText && matchFilter;
        item.style.display = show ? "" : "none";
        if (show) visible++;
      }
      if (empty) empty.style.display = visible ? "none" : "";
      const count = scope.querySelector<HTMLElement>("[data-filter-count]");
      if (count) count.textContent = `${visible} materi`;
    }

    scope.querySelectorAll<HTMLInputElement>("[data-search-input]").forEach((input) => {
      input.addEventListener("input", () => { query = input.value.trim().toLowerCase(); apply(); });
    });
    scope.querySelectorAll<HTMLButtonElement>("[data-filter-btn]").forEach((btn) => {
      btn.addEventListener("click", () => {
        filter = btn.dataset.filterBtn || "semua";
        scope.querySelectorAll("[data-filter-btn]").forEach((b) => {
          b.classList.toggle("active", b === btn);
          b.setAttribute("aria-pressed", String(b === btn));
        });
        apply();
      });
    });

    // segmented golongan mengikuti profil secara default
    const golonganBtn = scope.querySelector<HTMLButtonElement>(`[data-filter-btn="${state.profile.golongan}"][data-golongan-default]`);
    if (golonganBtn) golonganBtn.click();
    else apply();
  });
}

/* ---------- Profil, tema, install ---------- */

function initProfile() {
  const form = document.querySelector<HTMLFormElement>("[data-profile-form]");
  if (form) {
    const name = form.querySelector<HTMLInputElement>("[name=name]")!;
    const golongan = form.querySelector<HTMLSelectElement>("[name=golongan]")!;
    const gudep = form.querySelector<HTMLInputElement>("[name=gudep]")!;
    const regu = form.querySelector<HTMLInputElement>("[name=regu]")!;
    name.value = state.profile.name;
    golongan.value = state.profile.golongan;
    gudep.value = state.profile.gudep;
    regu.value = state.profile.regu;
    form.addEventListener("submit", (e) => {
      e.preventDefault();
      state.profile = {
        name: name.value.trim() || "Pramuka Muda",
        golongan: golongan.value,
        gudep: gudep.value.trim(),
        regu: regu.value.trim(),
      };
      save();
      refresh();
      toast("Profil tersimpan");
    });
  }

  document.querySelectorAll<HTMLInputElement>("[data-theme-switch]").forEach((sw) => {
    sw.checked = document.documentElement.getAttribute("data-theme") === "dark";
    sw.addEventListener("change", () => setTheme(sw.checked ? "dark" : "light"));
  });

  document.querySelector("[data-export-progress]")?.addEventListener("click", () => {
    const blob = new Blob([JSON.stringify(state, null, 2)], { type: "application/json" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = "pramuka-quest-progress.json";
    a.click();
    URL.revokeObjectURL(url);
    toast("Progress diekspor");
  });

  const importInput = document.querySelector<HTMLInputElement>("[data-import-progress]");
  importInput?.addEventListener("change", async () => {
    const file = importInput.files?.[0];
    if (!file) return;
    try {
      const parsed = JSON.parse(await file.text());
      if (!parsed || typeof parsed !== "object" || !("xp" in parsed)) throw new Error("format");
      state = { ...fresh(), ...parsed };
      save();
      refresh();
      toast("Progress berhasil diimpor");
    } catch {
      toast("File progress tidak valid", "error");
    }
    importInput.value = "";
  });

  document.querySelector("[data-reset-progress]")?.addEventListener("click", () => {
    openDialog("Reset semua progress?", "XP, checklist, bookmark, streak, dan anggota leaderboard di perangkat ini akan dihapus. Tindakan ini tidak bisa dibatalkan.", "Ya, Reset", () => {
      const profile = state.profile;
      state = fresh();
      state.profile = profile;
      touchStreak();
      save();
      refresh();
      toast("Progress direset", "info");
    });
  });
}

function setTheme(theme: "dark" | "light") {
  if (theme === "dark") document.documentElement.setAttribute("data-theme", "dark");
  else document.documentElement.removeAttribute("data-theme");
  try { localStorage.setItem("pq-theme", theme); } catch { /* abaikan */ }
  document.querySelectorAll<HTMLInputElement>("[data-theme-switch]").forEach((sw) => (sw.checked = theme === "dark"));
  const meta = document.querySelector<HTMLMetaElement>('meta[name="theme-color"]');
  if (meta) meta.content = theme === "dark" ? "#1a1424" : "#ece7ff";
}

let installPrompt: any = null;
window.addEventListener("beforeinstallprompt", (e) => {
  e.preventDefault();
  installPrompt = e;
  document.querySelectorAll<HTMLElement>("[data-install-app]").forEach((b) => (b.style.display = ""));
});

/* ---------- Refresh & event global ---------- */

function refresh() {
  bindValues();
  syncMateriButtons();
  syncBookmarkButtons();
  syncQuests();
  syncAchievements();
  renderLeaderboard();
  renderBookmarks();
}

function init() {
  touchStreak();
  refresh();
  initSearchFilter();
  initQuiz();
  initProfile();

  document.addEventListener("click", (e) => {
    const target = e.target as HTMLElement;

    const toggleBtn = target.closest<HTMLElement>("[data-toggle-materi]");
    if (toggleBtn) {
      const [kind, id] = (toggleBtn.dataset.toggleMateri || "").split(":");
      toggleMateri(kind as "sku" | "skk", id);
      refresh();
      return;
    }

    const bookmarkBtn = target.closest<HTMLElement>("[data-bookmark]");
    if (bookmarkBtn) {
      toggleBookmark(bookmarkBtn.dataset.bookmark!);
      refresh();
      return;
    }

    const sheetBtn = target.closest<HTMLElement>("[data-open-sheet]");
    if (sheetBtn) {
      const [kind, id] = (sheetBtn.dataset.openSheet || "").split(/:(.+)/);
      if (kind === "sku" || kind === "skk") {
        const item = (kind === "sku" ? SKU : SKK).find((m) => m.id === id);
        if (!item) return;
        const done = (kind === "sku" ? state.skuDone : state.skkDone).includes(id);
        openSheet({
          kicker: kind === "sku" ? `SKU - ${golonganLabel((item as any).golongan)}` : `SKK - ${(item as any).category} ${(item as any).level}`,
          title: item.title,
          body: item.detail,
          steps: item.steps,
          actionLabel: done ? "Tandai Belum Selesai" : `Tandai Selesai (+${item.xp} XP)`,
          onAction: () => toggleMateri(kind, id),
        });
      } else if (kind === "saku") {
        const item = SAKU.find((m) => m.id === id);
        if (!item) return;
        record("open_saku");
        save();
        openSheet({
          kicker: `Saku Pramuka - ${item.category}`,
          title: item.title,
          body: item.summary,
          steps: item.lines,
          bookmarkKey: `saku:${item.id}`,
        });
        refresh();
      }
      return;
    }

    const claimBtn = target.closest<HTMLButtonElement>("[data-claim-quest]");
    if (claimBtn && !claimBtn.disabled) {
      const quest = QUESTS.find((q) => q.id === claimBtn.dataset.claimQuest);
      if (!quest) return;
      state.questClaims.push(`${quest.id}@${questPeriod(quest)}`);
      addXp(quest.xp, `Quest selesai: ${quest.title}`);
      save();
      confetti();
      toast(`Quest diklaim +${quest.xp} XP`);
      refresh();
      return;
    }

    const bonusBtn = target.closest<HTMLButtonElement>("[data-claim-bonus]");
    if (bonusBtn && !bonusBtn.disabled) {
      state.questClaims.push(`bonus-daily@${todayKey()}`);
      addXp(50, "Bonus semua quest harian");
      save();
      confetti();
      toast("Bonus harian +50 XP");
      refresh();
      return;
    }

    const readBtn = target.closest<HTMLButtonElement>("[data-mark-read]");
    if (readBtn) {
      const slug = readBtn.dataset.markRead!;
      const article = ARTICLES.find((a) => a.slug === slug);
      if (article && !state.readArticles.includes(slug)) {
        state.readArticles.push(slug);
        record("read_article");
        addXp(article.xp, `Artikel dibaca: ${article.title}`);
        save();
        confetti();
        toast(`Artikel selesai +${article.xp} XP`);
      } else {
        toast("Artikel ini sudah pernah dibaca", "info");
      }
      syncReadButton();
      refresh();
      return;
    }

    const memberXp = target.closest<HTMLElement>("[data-member-xp]");
    if (memberXp) {
      const member = state.members.find((m) => m.id === memberXp.dataset.memberXp);
      if (member) { member.xp += 10; save(); refresh(); }
      return;
    }
    const memberRemove = target.closest<HTMLElement>("[data-member-remove]");
    if (memberRemove) {
      const member = state.members.find((m) => m.id === memberRemove.dataset.memberRemove);
      if (!member) return;
      openDialog(`Hapus ${member.name}?`, "Anggota ini akan dihapus dari leaderboard perangkat ini.", "Ya, Hapus", () => {
        state.members = state.members.filter((m) => m.id !== member.id);
        save();
        refresh();
        toast("Anggota dihapus", "info");
      });
      return;
    }

    if (target.closest("[data-sheet-close]") || target.id === "sheet-backdrop") closeSheet();
    if (target.closest("[data-sheet-action]") && sheetAction) sheetAction();
    if (target.closest("[data-dialog-cancel]") || target.id === "dialog-backdrop") closeDialog();
    if (target.closest("[data-dialog-confirm]")) { dialogAction?.(); closeDialog(); }

    if (target.closest("[data-install-app]")) {
      if (installPrompt) {
        installPrompt.prompt();
        installPrompt.userChoice.finally(() => (installPrompt = null));
      } else {
        toast("Buka menu browser lalu pilih Tambahkan ke Layar Utama", "info");
      }
    }
  });

  const memberForm = document.querySelector<HTMLFormElement>("[data-member-form]");
  memberForm?.addEventListener("submit", (e) => {
    e.preventDefault();
    const name = memberForm.querySelector<HTMLInputElement>("[name=member-name]")!.value.trim();
    const golongan = memberForm.querySelector<HTMLSelectElement>("[name=member-golongan]")!.value;
    const xp = Math.max(0, Number(memberForm.querySelector<HTMLInputElement>("[name=member-xp]")!.value) || 0);
    if (!name) return;
    state.members.push({ id: `m-${Date.now()}`, name, golongan, xp });
    save();
    memberForm.reset();
    refresh();
    toast(`${name} ditambahkan ke leaderboard`);
  });

  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape") { closeSheet(); closeDialog(); }
  });

  syncReadButton();
}

function syncReadButton() {
  document.querySelectorAll<HTMLButtonElement>("[data-mark-read]").forEach((btn) => {
    const read = state.readArticles.includes(btn.dataset.markRead!);
    btn.textContent = read ? "Sudah Dibaca" : "Tandai Selesai Dibaca (+10 XP)";
    btn.classList.toggle("btn-lime", read);
  });
}

if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
else init();

(window as any).showToast = toast;
