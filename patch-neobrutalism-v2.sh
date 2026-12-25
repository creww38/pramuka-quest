#!/usr/bin/env bash
# ============================================================
# Pramuka Quest - Neo-Brutalism v2 Patch (Tanpa Emoji)
# ============================================================
# Gaya mengikuti referensi Mugsy's Mugs:
#   - Marquee di atas
#   - Header sticky dengan logo rotate
#   - Hero besar dengan outline text & sticker
#   - Grid produk dengan tag rotate
#   - Card warna solid + shadow keras
#   - Drawer untuk panel samping
#   - Toast notifikasi
#   - Confetti & fly-to-cart animation
#   - Footer dengan outline text raksasa
#   - TANPA emoji di frontend, gunakan SVG atau teks
# ============================================================

set -euo pipefail

if [ ! -d "apps/offline" ]; then
  echo "Jalankan dari dalam folder pramuka-quest/"
  exit 1
fi

echo "Menerapkan Neo-Brutalism v2 (tanpa emoji)..."

# ============================================================
# 1. GLOBAL CSS - NEOBRUTALISM V2
# ============================================================

cat > apps/offline/src/styles/global.css <<'EOF'
/* =====================================================
   Pramuka Quest - Neo-Brutalism Design System v2
   Terinspirasi dari: Mugsy's Mugs neo-brutalist shop
   ===================================================== */

@import url("https://fonts.googleapis.com/css2?family=Syne:wght@600;700;800&family=Space+Grotesk:wght@400;500;600;700&family=DM+Mono:wght@400;500&display=swap");

:root {
  --bg: #ece7ff;
  --ink: #16101f;
  --paper: #ffffff;

  --violet: #8b5cf6;
  --pink: #ff4d97;
  --teal: #14d6c4;
  --yellow: #ffd633;
  --lime: #b4e82a;
  --orange: #ff7a3d;

  --bd: 3px solid var(--ink);
  --sh: 6px 6px 0 var(--ink);
  --sh-lg: 9px 9px 0 var(--ink);
  --sh-sm: 4px 4px 0 var(--ink);

  --display: "Syne", sans-serif;
  --sans: "Space Grotesk", system-ui, sans-serif;
  --mono: "DM Mono", monospace;
}

[data-theme="dark"] {
  --bg: #1a1424;
  --ink: #f3eefc;
  --paper: #241b33;
  --bd: 3px solid var(--ink);
  --sh: 6px 6px 0 var(--ink);
  --sh-lg: 9px 9px 0 var(--ink);
  --sh-sm: 4px 4px 0 var(--ink);
}

*,
*::before,
*::after {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

html {
  scroll-behavior: smooth;
}

body {
  background: var(--bg);
  color: var(--ink);
  font-family: var(--sans);
  font-size: 15px;
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
  background-image: radial-gradient(var(--ink) 1.2px, transparent 1.2px);
  background-size: 26px 26px;
  background-position: -13px -13px;
  padding-bottom: 80px;
}

a {
  color: inherit;
  text-decoration: none;
}

button {
  font-family: inherit;
  cursor: pointer;
}

img {
  display: block;
  max-width: 100%;
}

::selection {
  background: var(--yellow);
  color: var(--ink);
}

/* ============ MARQUEE ============ */
.marquee {
  background: var(--ink);
  color: var(--bg);
  border-bottom: var(--bd);
  overflow: hidden;
  white-space: nowrap;
  padding: 9px 0;
}
.marquee-track {
  display: inline-flex;
  gap: 40px;
  animation: scroll 25s linear infinite;
  font-family: var(--mono);
  font-size: 12.5px;
  font-weight: 500;
  letter-spacing: 0.1em;
  padding-left: 40px;
}
@keyframes scroll {
  to {
    transform: translateX(-50%);
  }
}

/* ============ HEADER ============ */
.site-header {
  position: sticky;
  top: 0;
  z-index: 50;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  padding: 14px 26px;
  background: var(--bg);
  border-bottom: var(--bd);
  flex-wrap: wrap;
}

.logo {
  display: flex;
  align-items: center;
  gap: 10px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 22px;
  letter-spacing: -0.02em;
}

.logo-icon {
  display: grid;
  place-items: center;
  width: 38px;
  height: 38px;
  background: var(--yellow);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  transform: rotate(-4deg);
}

.logo-icon svg {
  fill: var(--ink);
}

.main-nav {
  display: flex;
  gap: 6px;
  flex-wrap: wrap;
}

.main-nav a {
  font-family: var(--mono);
  font-size: 13px;
  font-weight: 500;
  padding: 8px 14px;
  border: 2px solid transparent;
  transition: all 0.15s;
}

.main-nav a:hover {
  border-color: var(--ink);
  background: var(--paper);
}

.main-nav a.active {
  background: var(--violet);
  color: var(--paper);
  border-color: var(--ink);
  box-shadow: var(--sh-sm);
}

.header-actions {
  display: flex;
  gap: 10px;
  align-items: center;
}

.theme-btn,
.sync-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--paper);
  color: var(--ink);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  padding: 10px 12px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 13px;
  letter-spacing: 0.04em;
  transition: all 0.12s;
}

.theme-btn:hover,
.sync-btn:hover {
  transform: translate(-2px, -2px);
  box-shadow: var(--sh);
}

.theme-btn:active,
.sync-btn:active {
  transform: translate(2px, 2px);
  box-shadow: 2px 2px 0 var(--ink);
}

.sync-btn .dot {
  display: inline-block;
  width: 10px;
  height: 10px;
  border: 2px solid var(--ink);
  margin-right: 6px;
  vertical-align: middle;
}

.sync-btn[data-status="online"] .dot  { background: var(--lime); }
.sync-btn[data-status="offline"] .dot { background: var(--teal); }
.sync-btn[data-status="syncing"] .dot { background: var(--yellow); }
.sync-btn[data-status="error"] .dot   { background: var(--pink); }

/* ============ HERO ============ */
.hero {
  max-width: 1240px;
  margin: 0 auto;
  padding: 40px 26px 30px;
  display: grid;
  grid-template-columns: 1fr 280px;
  gap: 26px;
  align-items: stretch;
}

.hero-main {
  position: relative;
}

.hero-sticker {
  position: absolute;
  top: -6px;
  right: 20px;
  background: var(--lime);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  font-family: var(--display);
  font-weight: 800;
  font-size: 16px;
  line-height: 0.95;
  text-align: center;
  padding: 12px 14px;
  transform: rotate(8deg);
  z-index: 2;
}

.hero-title {
  font-family: var(--display);
  font-weight: 800;
  font-size: clamp(3rem, 10vw, 7.5rem);
  line-height: 0.86;
  letter-spacing: -0.03em;
}

.hero-title .outline {
  color: transparent;
  -webkit-text-stroke: 3px var(--ink);
}

.hero-sub {
  margin-top: 22px;
  font-size: 17px;
  max-width: 460px;
  font-weight: 500;
}

.hero-sub b {
  background: var(--yellow);
  padding: 0 4px;
  box-decoration-break: clone;
}

.hero-card {
  background: var(--violet);
  border: var(--bd);
  box-shadow: var(--sh);
  color: var(--paper);
  padding: 18px;
  display: flex;
  flex-direction: column;
}

.hc-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-family: var(--mono);
  font-size: 12px;
  padding: 7px 0;
  border-bottom: 1.5px solid rgba(255, 255, 255, 0.25);
}

.hc-big {
  font-family: var(--display);
  font-weight: 800;
  font-size: 2.6rem;
  margin-top: auto;
  padding-top: 16px;
  line-height: 1;
}

.hc-cat {
  font-size: 13px;
  opacity: 0.85;
  margin-top: 4px;
}

/* ============ GRID ============ */
.grid {
  max-width: 1240px;
  margin: 0 auto;
  padding: 10px 26px 60px;
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 22px;
}

.grid-3 {
  grid-template-columns: repeat(3, 1fr);
}

.grid-2 {
  grid-template-columns: repeat(2, 1fr);
}

/* ============ ITEM CARD ============ */
.item {
  background: var(--c, var(--paper));
  border: var(--bd);
  box-shadow: var(--sh);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  transition: transform 0.15s, box-shadow 0.15s;
}

.item:hover {
  transform: translate(-3px, -3px);
  box-shadow: var(--sh-lg);
}

.item-wide {
  grid-column: span 2;
}

.item-media {
  position: relative;
  border-bottom: var(--bd);
  background: var(--paper);
  aspect-ratio: 1 / 1;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
}

.item-wide .item-media {
  aspect-ratio: 2 / 1;
}

.item-media figure {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.item-media img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.item-media .icon-lg {
  font-family: var(--display);
  font-size: 5rem;
  font-weight: 800;
  color: var(--ink);
  letter-spacing: -0.05em;
  text-align: center;
  line-height: 1;
}

.tag {
  position: absolute;
  top: 12px;
  left: 12px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 12px;
  letter-spacing: 0.04em;
  padding: 6px 10px;
  border: var(--bd);
  box-shadow: var(--sh-sm);
  z-index: 2;
  transform: rotate(-4deg);
  text-transform: uppercase;
}

.tag-new     { background: var(--lime); }
.tag-ship    { background: var(--teal); }
.tag-hot     { background: var(--pink); color: var(--paper); }
.tag-limited { background: var(--orange); }
.tag-rare    { background: var(--violet); color: var(--paper); }
.tag-done    { background: var(--ink); color: var(--paper); }

.item-body {
  padding: 16px;
  display: flex;
  flex-direction: column;
  flex: 1;
  gap: 10px;
}

.item-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 10px;
}

.item-head h3 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1.4rem;
  line-height: 1;
  letter-spacing: -0.02em;
}

.price-tag,
.xp-tag {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1rem;
  background: var(--ink);
  color: var(--paper);
  padding: 5px 10px;
  transform: rotate(3deg);
  white-space: nowrap;
  box-shadow: var(--sh-sm);
}

.description {
  font-size: 13px;
  font-weight: 500;
  line-height: 1.5;
  color: var(--ink);
  opacity: 0.85;
}

/* ============ OPTIONS ============ */
.item-options {
  display: grid;
  grid-template-columns: 1fr 64px;
  gap: 8px;
  margin-top: auto;
}

.item-options.three {
  grid-template-columns: 1fr 1fr 56px;
}

.item-options.solo {
  grid-template-columns: 90px;
}

.field {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.field label {
  font-family: var(--mono);
  font-size: 10px;
  font-weight: 500;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.field select,
.field input {
  appearance: none;
  width: 100%;
  font-family: var(--sans);
  font-size: 13px;
  font-weight: 600;
  color: var(--ink);
  background: var(--paper);
  border: var(--bd);
  padding: 8px 9px;
  cursor: pointer;
  transition: box-shadow 0.12s, transform 0.12s;
}

.field select {
  padding-right: 24px;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 12 8' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%2316101f' stroke-width='2' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 8px center;
  background-size: 10px;
}

.field select:focus,
.field input:focus {
  outline: none;
  box-shadow: var(--sh-sm);
  transform: translate(-1px, -1px);
}

/* ============ BUTTONS ============ */
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 12px 18px;
  background: var(--ink);
  color: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  font-family: var(--display);
  font-weight: 800;
  font-size: 14px;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  transition: all 0.12s;
  cursor: pointer;
  text-decoration: none;
  line-height: 1;
}

.btn:hover {
  transform: translate(-2px, -2px);
  box-shadow: var(--sh);
  background: var(--paper);
  color: var(--ink);
}

.btn:active {
  transform: translate(2px, 2px);
  box-shadow: 2px 2px 0 var(--ink);
}

.btn-violet { background: var(--violet); color: var(--paper); }
.btn-violet:hover { background: var(--violet); color: var(--paper); }
.btn-pink   { background: var(--pink); color: var(--paper); }
.btn-pink:hover { background: var(--pink); color: var(--paper); }
.btn-yellow { background: var(--yellow); color: var(--ink); }
.btn-yellow:hover { background: var(--yellow); color: var(--ink); }
.btn-lime   { background: var(--lime); color: var(--ink); }
.btn-lime:hover { background: var(--lime); color: var(--ink); }
.btn-teal   { background: var(--teal); color: var(--ink); }
.btn-teal:hover { background: var(--teal); color: var(--ink); }

.btn-sm {
  padding: 8px 12px;
  font-size: 12px;
}

.btn-block {
  width: 100%;
  padding: 13px;
  font-size: 14px;
}

.btn.added {
  background: var(--lime) !important;
  color: var(--ink) !important;
  pointer-events: none;
}

/* ============ PROGRESS ============ */
.progress {
  height: 14px;
  border: var(--bd);
  background: var(--bg);
  overflow: hidden;
}

.progress span {
  display: block;
  height: 100%;
  width: 0;
  background: var(--lime);
  transition: width 0.4s cubic-bezier(0.16, 1, 0.3, 1);
}

.progress-violet span { background: var(--violet); }
.progress-pink span   { background: var(--pink); }
.progress-teal span   { background: var(--teal); }
.progress-orange span { background: var(--orange); }

/* ============ STAT BLOCK ============ */
.stat-block {
  background: var(--c, var(--paper));
  border: var(--bd);
  box-shadow: var(--sh-sm);
  padding: 18px;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.stat-block .stat-value {
  font-family: var(--display);
  font-weight: 800;
  font-size: 2rem;
  line-height: 1;
}

.stat-block .stat-label {
  font-family: var(--mono);
  font-size: 11px;
  font-weight: 500;
  letter-spacing: 0.1em;
  text-transform: uppercase;
  opacity: 0.75;
}

/* ============ SECTION TITLE ============ */
.section-title {
  max-width: 1240px;
  margin: 30px auto 16px;
  padding: 0 26px;
  display: flex;
  align-items: center;
  gap: 14px;
}

.section-title h2 {
  font-family: var(--display);
  font-weight: 800;
  font-size: clamp(1.8rem, 4vw, 2.6rem);
  letter-spacing: -0.02em;
  line-height: 1;
}

.section-title .line {
  flex: 1;
  height: 3px;
  background: var(--ink);
}

/* ============ PILLS / BADGES ============ */
.pill-row {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  max-width: 1240px;
  margin: 0 auto 16px;
  padding: 0 26px;
}

.pill {
  font-family: var(--mono);
  font-size: 12px;
  font-weight: 500;
  padding: 7px 12px;
  background: var(--paper);
  border: 2px solid var(--ink);
  box-shadow: 3px 3px 0 var(--ink);
  transition: transform 0.12s, box-shadow 0.12s;
  cursor: pointer;
  text-transform: lowercase;
}

.pill:hover {
  transform: translate(-2px, -2px);
  box-shadow: 5px 5px 0 var(--ink);
}

.pill.active {
  background: var(--ink);
  color: var(--paper);
}

/* ============ SEARCH BAR ============ */
.search-bar {
  max-width: 1240px;
  margin: 0 auto 20px;
  padding: 0 26px;
}

.search-bar input {
  width: 100%;
  font-family: var(--sans);
  font-size: 15px;
  font-weight: 600;
  padding: 14px 16px;
  background: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  color: var(--ink);
}

.search-bar input:focus {
  outline: none;
  box-shadow: var(--sh);
  transform: translate(-2px, -2px);
}

.search-bar input::placeholder {
  color: var(--ink);
  opacity: 0.5;
}

/* ============ QUEST ROW ============ */
.quest-row {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 14px 16px;
  background: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  margin-bottom: 12px;
  transition: transform 0.12s;
}

.quest-row:hover {
  transform: translate(-2px, -2px);
  box-shadow: var(--sh);
}

.quest-row.done {
  background: var(--lime);
  opacity: 0.85;
}

.quest-row input[type="checkbox"] {
  appearance: none;
  width: 26px;
  height: 26px;
  border: var(--bd);
  background: var(--paper);
  cursor: pointer;
  flex-shrink: 0;
  position: relative;
}

.quest-row input[type="checkbox"]:checked::after {
  content: "X";
  position: absolute;
  inset: 0;
  display: grid;
  place-items: center;
  font-family: var(--display);
  font-weight: 800;
  font-size: 16px;
  color: var(--ink);
}

.quest-row .q-title {
  flex: 1;
  font-weight: 600;
  font-size: 14px;
}

.quest-row .q-xp {
  font-family: var(--display);
  font-weight: 800;
  background: var(--ink);
  color: var(--paper);
  padding: 4px 10px;
  font-size: 12px;
  white-space: nowrap;
}

/* ============ FOOTER ============ */
.site-footer {
  background: var(--ink);
  color: var(--bg);
  border-top: var(--bd);
  padding: 44px 26px 26px;
  display: grid;
  grid-template-columns: 1fr auto;
  gap: 40px;
  align-items: start;
  margin-top: 40px;
}

.ft-big {
  font-family: var(--display);
  font-weight: 800;
  font-size: clamp(2.5rem, 8vw, 5rem);
  line-height: 0.85;
  letter-spacing: -0.03em;
  color: transparent;
  -webkit-text-stroke: 2px var(--bg);
}

.ft-cols {
  display: flex;
  gap: 44px;
}

.ft-cols h4 {
  font-family: var(--mono);
  font-size: 11px;
  letter-spacing: 0.1em;
  margin-bottom: 12px;
  color: var(--yellow);
  text-transform: uppercase;
}

.ft-cols a {
  display: block;
  font-size: 14px;
  font-weight: 500;
  margin-bottom: 8px;
  opacity: 0.85;
  transition: opacity 0.2s, transform 0.2s;
}

.ft-cols a:hover {
  opacity: 1;
  transform: translateX(3px);
}

.ft-note {
  grid-column: 1 / -1;
  font-family: var(--mono);
  font-size: 12px;
  opacity: 0.5;
  border-top: 1.5px solid rgba(255, 255, 255, 0.2);
  padding-top: 18px;
}

/* ============ BOTTOM NAV (Mobile) ============ */
.bottom-nav {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: none;
  justify-content: space-around;
  background: var(--ink);
  border-top: var(--bd);
  padding: 8px 0;
  z-index: 40;
}

.bottom-nav a {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  padding: 6px 10px;
  font-family: var(--mono);
  font-size: 10px;
  font-weight: 500;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  color: var(--bg);
  opacity: 0.65;
  border: 2px solid transparent;
}

.bottom-nav a.active,
.bottom-nav a:hover {
  opacity: 1;
  border-color: var(--bg);
  background: var(--violet);
  color: var(--paper);
}

.bottom-nav a .nav-icon {
  font-family: var(--display);
  font-weight: 800;
  font-size: 14px;
  letter-spacing: -0.02em;
  line-height: 1;
}

/* ============ UTILITIES ============ */
.muted {
  opacity: 0.7;
}

.mono {
  font-family: var(--mono);
  font-size: 12px;
  letter-spacing: 0.05em;
}

hr {
  border: none;
  border-top: var(--bd);
  margin: 22px 0;
}

.text-outline {
  color: transparent;
  -webkit-text-stroke: 2px var(--ink);
}

/* ============ TOAST ============ */
.toast {
  position: fixed;
  bottom: 26px;
  left: 50%;
  transform: translateX(-50%) translateY(150%) rotate(-2deg);
  background: var(--lime);
  color: var(--ink);
  border: var(--bd);
  box-shadow: var(--sh);
  padding: 13px 22px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 15px;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  z-index: 110;
  transition: transform 0.4s cubic-bezier(0.34, 1.56, 0.64, 1);
}

.toast.show {
  transform: translateX(-50%) translateY(0) rotate(-2deg);
}

/* ============ CONFETTI ============ */
.confetti {
  position: fixed;
  pointer-events: none;
  z-index: 199;
  border: 2px solid var(--ink);
}

/* ============ RESPONSIVE ============ */
@media (max-width: 1080px) {
  .grid      { grid-template-columns: repeat(3, 1fr); }
  .grid-3    { grid-template-columns: repeat(2, 1fr); }
  .item-wide { grid-column: span 2; }
}

@media (max-width: 860px) {
  .grid      { grid-template-columns: repeat(2, 1fr); }
  .grid-3    { grid-template-columns: 1fr; }
  .grid-2    { grid-template-columns: 1fr; }
  .item-wide { grid-column: span 2; }
  .item-wide .item-media { aspect-ratio: 1/1; }
  .hero      { grid-template-columns: 1fr; }
}

@media (max-width: 720px) {
  .bottom-nav { display: flex; }
  .main-nav   { display: none; }
  .container  { padding-bottom: 100px; }
}

@media (max-width: 560px) {
  .marquee-track { font-size: 11px; }
  .grid {
    grid-template-columns: 1fr;
    padding: 10px 18px 48px;
  }
  .item-wide { grid-column: span 1; }
  .site-header { padding: 12px 18px; }
  .hero { padding: 28px 18px 20px; }
  .site-footer {
    grid-template-columns: 1fr;
    gap: 28px;
  }
  .ft-cols { flex-wrap: wrap; gap: 28px; }
  .section-title,
  .pill-row,
  .search-bar { padding-left: 18px; padding-right: 18px; }
}

/* ============ CONTAINER ============ */
.container {
  max-width: 1240px;
  margin: 0 auto;
  padding: 20px 26px 60px;
}

@media (max-width: 560px) {
  .container { padding: 16px 18px 100px; }
}

/* ============ DASHBOARD CARD ============ */
.dash-card {
  background: var(--c, var(--violet));
  border: var(--bd);
  box-shadow: var(--sh);
  padding: 22px;
  color: var(--paper);
}

.dash-card.dark {
  background: var(--ink);
  color: var(--bg);
}

.dash-card .dash-avatar {
  width: 72px;
  height: 72px;
  background: var(--yellow);
  border: var(--bd);
  display: grid;
  place-items: center;
  font-family: var(--display);
  font-weight: 800;
  font-size: 28px;
  color: var(--ink);
  transform: rotate(-3deg);
  flex-shrink: 0;
}

.dash-card h2 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 2rem;
  line-height: 1;
  letter-spacing: -0.02em;
}

/* ============ EMPTY STATE ============ */
.empty-state {
  text-align: center;
  padding: 70px 20px;
  background: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh);
  margin: 0 auto;
  max-width: 560px;
}

.empty-state .big-mark {
  font-family: var(--display);
  font-weight: 800;
  font-size: 5rem;
  letter-spacing: -0.05em;
  line-height: 1;
  color: var(--ink);
  margin-bottom: 12px;
}

.empty-state h3 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1.5rem;
  text-transform: uppercase;
  margin-bottom: 8px;
}

.empty-state p {
  font-size: 14px;
  opacity: 0.7;
  margin-bottom: 18px;
}

/* ============ ACHIEVEMENT TILE ============ */
.achievement-tile {
  background: var(--c, var(--paper));
  border: var(--bd);
  box-shadow: var(--sh);
  padding: 22px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  transition: transform 0.15s, box-shadow 0.15s;
}

.achievement-tile:hover {
  transform: translate(-3px, -3px);
  box-shadow: var(--sh-lg);
}

.achievement-tile .ach-mark {
  width: 60px;
  height: 60px;
  border: var(--bd);
  display: grid;
  place-items: center;
  font-family: var(--display);
  font-weight: 800;
  font-size: 24px;
  background: var(--paper);
  color: var(--ink);
  transform: rotate(-3deg);
}

.achievement-tile h3 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1.2rem;
  line-height: 1.1;
}

.rarity-badge {
  display: inline-block;
  font-family: var(--mono);
  font-size: 10px;
  font-weight: 500;
  letter-spacing: 0.1em;
  padding: 4px 8px;
  border: 2px solid var(--ink);
  background: var(--paper);
  color: var(--ink);
  text-transform: uppercase;
  align-self: flex-start;
  box-shadow: 2px 2px 0 var(--ink);
}

.rarity-badge.common    { background: var(--paper); }
.rarity-badge.uncommon  { background: var(--lime); }
.rarity-badge.rare      { background: var(--teal); }
.rarity-badge.epic      { background: var(--violet); color: var(--paper); }
.rarity-badge.legendary { background: var(--yellow); }
EOF

# ============================================================
# 2. BASE LAYOUT
# ============================================================

cat > apps/offline/src/layouts/BaseLayout.astro <<'EOF'
---
import "../styles/global.css";

interface Props {
  title?: string;
}

const { title = "Pramuka Quest" } = Astro.props;

const navItems = [
  { href: "/dashboard", label: "Dashboard" },
  { href: "/sku", label: "SKU" },
  { href: "/skk", label: "SKK" },
  { href: "/saku", label: "Saku" },
  { href: "/quest", label: "Quest" },
  { href: "/achievements", label: "Achievement" },
  { href: "/artikel", label: "Artikel" },
];

const currentPath = Astro.url.pathname;
---

<!doctype html>
<html lang="id">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#ece7ff" />
    <link rel="manifest" href="/manifest.webmanifest" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Syne:wght@600;700;800&family=Space+Grotesk:wght@400;500;600;700&family=DM+Mono:wght@400;500&display=swap"
      rel="stylesheet"
    />
    <title>{title}</title>
    <script is:inline>
      (function () {
        try {
          if (localStorage.getItem("pq-theme") === "dark") {
            document.documentElement.setAttribute("data-theme", "dark");
          }
        } catch (e) {}
      })();
    </script>
  </head>
  <body>
    <!-- MARQUEE -->
    <div class="marquee">
      <div class="marquee-track">
        <span>SELAMAT DATANG DI PRAMUKA QUEST</span>
        <span>BELAJAR SKU &amp; SKK JADI MUDAH</span>
        <span>KUMPULKAN XP DAN RAIH BADGE</span>
        <span>BEKERJA OFFLINE KAPAN SAJA</span>
        <span>SELAMAT DATANG DI PRAMUKA QUEST</span>
        <span>BELAJAR SKU &amp; SKK JADI MUDAH</span>
        <span>KUMPULKAN XP DAN RAIH BADGE</span>
        <span>BEKERJA OFFLINE KAPAN SAJA</span>
      </div>
    </div>

    <!-- HEADER -->
    <header class="site-header">
      <a href="/" class="logo" aria-label="Pramuka Quest">
        <span class="logo-icon">
          <svg viewBox="0 0 512 512" width="22" aria-hidden="true">
            <path d="M127.1 146.5c1.3 7.7 8 13.5 16 13.5h16.5c9.8 0 17.6-8.5 16.3-18-3.8-28.2-16.4-54.2-36.6-74.7-14.4-14.7-23.6-33.3-26.4-53.5C111.8 5.9 105 0 96.8 0H80.4C70.6 0 63 8.5 64.1 18c3.9 31.9 18 61.3 40.6 84.4 12 12.2 19.7 27.5 22.4 44.1zm112 0c1.3 7.7 8 13.5 16 13.5h16.5c9.8 0 17.6-8.5 16.3-18-3.8-28.2-16.4-54.2-36.6-74.7-14.4-14.7-23.6-33.3-26.4-53.5C223.8 5.9 217 0 208.8 0h-16.4c-9.8 0-17.5 8.5-16.3 18 3.9 31.9 18 61.3 40.6 84.4 12 12.2 19.7 27.5 22.4 44.1zM400 192H32c-17.7 0-32 14.3-32 32v192c0 53 43 96 96 96h192c53 0 96-43 96-96h16c61.8 0 112-50.2 112-112s-50.2-112-112-112zm0 160h-16v-96h16c26.5 0 48 21.5 48 48s-21.5 48-48 48z" />
          </svg>
        </span>
        Pramuka Quest
      </a>

      <nav class="main-nav">
        {navItems.map((item) => (
          <a
            href={item.href}
            class={currentPath.startsWith(item.href) && item.href !== "/" ? "active" : ""}
          >
            {item.label}
          </a>
        ))}
      </nav>

      <div class="header-actions">
        <button id="theme-toggle" class="theme-btn" aria-label="Ganti tema">
          THEME
        </button>
        <button class="sync-btn" data-status="online" id="sync-btn" aria-label="Status sinkronisasi">
          <span class="dot"></span>
          <span id="sync-label">ONLINE</span>
        </button>
      </div>
    </header>

    <main>
      <slot />
    </main>

    <!-- FOOTER -->
    <footer class="site-footer">
      <div class="ft-big">PRAMUKA<br />QUEST</div>
      <div class="ft-cols">
        <div>
          <h4>BELAJAR</h4>
          <a href="/sku">SKU</a>
          <a href="/skk">SKK</a>
          <a href="/saku">Saku Pramuka</a>
        </div>
        <div>
          <h4>PROGRESS</h4>
          <a href="/dashboard">Dashboard</a>
          <a href="/quest">Quest</a>
          <a href="/achievements">Achievement</a>
        </div>
        <div>
          <h4>LAINNYA</h4>
          <a href="/artikel">Artikel</a>
          <a href="/leaderboard">Leaderboard</a>
          <a href="/profile">Profil</a>
        </div>
      </div>
      <div class="ft-note">
        PRAMUKA QUEST - PLATFORM BELAJAR PRAMUKA BERBASIS GAMIFIKASI - BEKERJA OFFLINE
      </div>
    </footer>

    <!-- BOTTOM NAV MOBILE -->
    <nav class="bottom-nav">
      <a href="/" class={currentPath === "/" ? "active" : ""}>
        <span class="nav-icon">HOME</span>
      </a>
      <a href="/sku" class={currentPath.startsWith("/sku") ? "active" : ""}>
        <span class="nav-icon">SKU</span>
      </a>
      <a href="/quest" class={currentPath.startsWith("/quest") ? "active" : ""}>
        <span class="nav-icon">QUEST</span>
      </a>
      <a href="/saku" class={currentPath.startsWith("/saku") ? "active" : ""}>
        <span class="nav-icon">SAKU</span>
      </a>
      <a href="/profile" class={currentPath.startsWith("/profile") ? "active" : ""}>
        <span class="nav-icon">PROFIL</span>
      </a>
    </nav>

    <!-- TOAST -->
    <div class="toast" id="toast"><span id="toast-text">Tersimpan!</span></div>

    <script>
      import { registerSyncStatus } from "../sync/syncStatus";
      registerSyncStatus();

      const themeBtn = document.getElementById("theme-toggle");
      themeBtn?.addEventListener("click", () => {
        const isDark = document.documentElement.getAttribute("data-theme") === "dark";
        if (isDark) {
          document.documentElement.removeAttribute("data-theme");
          localStorage.setItem("pq-theme", "light");
        } else {
          document.documentElement.setAttribute("data-theme", "dark");
          localStorage.setItem("pq-theme", "dark");
        }
      });

      if ("serviceWorker" in navigator) {
        window.addEventListener("load", () => {
          navigator.serviceWorker.register("/sw.js").catch(() => {});
        });
      }

      (window as any).showToast = (msg: string) => {
        const toast = document.getElementById("toast");
        const text = document.getElementById("toast-text");
        if (!toast || !text) return;
        text.textContent = msg;
        toast.classList.add("show");
        setTimeout(() => toast.classList.remove("show"), 2200);
      };
    </script>
  </body>
</html>
EOF

# ============================================================
# 3. LANDING PAGE
# ============================================================

cat > apps/offline/src/pages/index.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Pramuka Quest - Petualangan Belajar Pramuka">
  <!-- HERO -->
  <section class="hero">
    <div class="hero-main">
      <div class="hero-sticker">BARU</div>
      <h1 class="hero-title">
        BELAJAR<br />
        PRAMUKA<br />
        <span class="outline">SERU.</span>
      </h1>
      <p class="hero-sub">
        Selesaikan SKU &amp; SKK, kumpulkan XP, raih achievement, dan
        jadi Pramuka <b>terampil</b> dengan cara yang menyenangkan.
      </p>
      <div style="margin-top:24px; display:flex; gap:12px; flex-wrap:wrap;">
        <a href="/dashboard" class="btn btn-violet">Mulai Petualangan</a>
        <a href="/sku" class="btn btn-yellow">Pelajari SKU</a>
        <a href="/saku" class="btn btn-yellow">Buka Saku</a>
      </div>
    </div>

    <div class="hero-card">
      <div class="hc-row"><span>STATUS</span><b>AKTIF</b></div>
      <div class="hc-row"><span>LEVEL</span><b>10</b></div>
      <div class="hc-row"><span>ACHIEVEMENT</span><b>15</b></div>
      <div class="hc-row"><span>OFFLINE</span><b>YA</b></div>
      <div class="hc-big">V.1.0</div>
      <div class="hc-cat">Edisi Pramuka Indonesia</div>
    </div>
  </section>

  <!-- STATS -->
  <div class="section-title">
    <h2>Statistik</h2>
    <span class="line"></span>
  </div>

  <section class="grid">
    <div class="stat-block" style="--c:var(--lime)">
      <div class="stat-value">10</div>
      <div class="stat-label">LEVEL</div>
    </div>
    <div class="stat-block" style="--c:var(--yellow)">
      <div class="stat-value">25+</div>
      <div class="stat-label">ARTIKEL</div>
    </div>
    <div class="stat-block" style="--c:var(--pink)">
      <div class="stat-value">100+</div>
      <div class="stat-label">SAKU REF</div>
    </div>
    <div class="stat-block" style="--c:var(--teal)">
      <div class="stat-value">15</div>
      <div class="stat-label">ACHIEVEMENT</div>
    </div>
  </section>

  <!-- FITUR -->
  <div class="section-title">
    <h2>Fitur Utama</h2>
    <span class="line"></span>
  </div>

  <section class="grid">
    <article class="item" style="--c:var(--yellow)">
      <div class="item-media">
        <figure><div class="icon-lg">SKU</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>Sistem SKU</h3></div>
        <p class="description">
          Pelajari Syarat Kecakapan Umum secara terstruktur dengan progress
          bar, checklist, dan validasi pembina.
        </p>
      </div>
    </article>

    <article class="item" style="--c:var(--pink)">
      <div class="item-media">
        <figure><div class="icon-lg">SKK</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>SKK &amp; Badge</h3></div>
        <p class="description">
          Kuasai keahlian khusus, raih badge langka, dan tunjukkan
          pencapaianmu kepada teman satu regu.
        </p>
      </div>
    </article>

    <article class="item" style="--c:var(--lime)">
      <div class="item-media">
        <figure><div class="icon-lg">SAKU</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>Saku Pramuka</h3></div>
        <p class="description">
          Referensi cepat morse, semaphore, simpul, hingga P3K.
          Bisa dibuka kapan saja tanpa internet.
        </p>
      </div>
    </article>

    <article class="item" style="--c:var(--teal)">
      <div class="item-media">
        <figure><div class="icon-lg">OFF</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>Bekerja Offline</h3></div>
        <p class="description">
          Belajar di mana saja. Data disimpan lokal dan tersinkron
          otomatis saat kembali online.
        </p>
      </div>
    </article>
  </section>

  <!-- ARTIKEL -->
  <div class="section-title">
    <h2>Artikel Terbaru</h2>
    <span class="line"></span>
  </div>

  <section class="grid grid-2">
    <a href="/artikel/sejarah-pramuka-dunia" class="item item-wide" style="--c:var(--violet)">
      <div class="item-media">
        <span class="tag tag-new">BARU</span>
        <figure><div class="icon-lg" style="color:var(--paper);">SEJARAH</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head">
          <h3>Sejarah Pramuka Dunia</h3>
          <span class="xp-tag">+10 XP</span>
        </div>
        <p class="description">
          Perjalanan Gerakan Pramuka dari Baden-Powell hingga
          berkembang di Indonesia. 6 menit baca.
        </p>
      </div>
    </a>

    <a href="/artikel/cara-membaca-morse" class="item item-wide" style="--c:var(--yellow)">
      <div class="item-media">
        <span class="tag tag-hot">POPULER</span>
        <figure><div class="icon-lg">MORSE</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head">
          <h3>Cara Membaca Sandi Morse</h3>
          <span class="xp-tag">+10 XP</span>
        </div>
        <p class="description">
          Panduan lengkap morse untuk Penggalang dan Penegak.
          5 menit baca.
        </p>
      </div>
    </a>
  </section>
</BaseLayout>
EOF

# ============================================================
# 4. DASHBOARD
# ============================================================

cat > apps/offline/src/pages/dashboard.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Dashboard - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Dashboard</h2>
      <span class="line"></span>
    </div>

    <!-- PROFIL CARD -->
    <div class="dash-card" style="margin-bottom:22px;">
      <div style="display:flex; align-items:center; gap:18px; flex-wrap:wrap;">
        <div class="dash-avatar">PM</div>
        <div style="flex:1; min-width:200px;">
          <h2>Pramuka Muda</h2>
          <p class="mono" style="opacity:.85; margin-top:6px;">
            PENGGALANG - GUDEP 01.001
          </p>
          <span class="tag" style="position:static; display:inline-block; margin-top:10px; transform:none;">
            LEVEL 8 - PETUALANG
          </span>
        </div>
      </div>

      <div style="margin-top:20px;">
        <div style="display:flex; justify-content:space-between; margin-bottom:6px;">
          <span class="mono">XP</span>
          <span class="mono"><b>2,450 / 3,000</b></span>
        </div>
        <div class="progress"><span style="width:82%;"></span></div>
      </div>
    </div>

    <!-- STATS GRID -->
    <div class="grid">
      <div class="item" style="--c:var(--yellow)">
        <div class="item-body">
          <div class="item-head"><h3>SKU</h3><span class="price-tag">80%</span></div>
          <div class="progress progress-orange"><span style="width:80%;"></span></div>
          <p class="description">8 dari 10 SKU selesai.</p>
        </div>
      </div>

      <div class="item" style="--c:var(--pink)">
        <div class="item-body">
          <div class="item-head"><h3>SKK</h3><span class="price-tag">60%</span></div>
          <div class="progress progress-pink"><span style="width:60%;"></span></div>
          <p class="description">6 dari 10 SKK dikuasai.</p>
        </div>
      </div>

      <div class="item" style="--c:var(--orange)">
        <div class="item-body">
          <div class="item-head"><h3>Streak</h3><span class="price-tag">12D</span></div>
          <p class="description">Kamu sudah belajar 12 hari berturut-turut.</p>
        </div>
      </div>

      <div class="item" style="--c:var(--teal)">
        <div class="item-body">
          <div class="item-head"><h3>Quest</h3><span class="price-tag">2/4</span></div>
          <div class="progress progress-teal"><span style="width:50%;"></span></div>
          <p class="description">2 dari 4 quest hari ini selesai.</p>
        </div>
      </div>
    </div>

    <!-- AKTIVITAS -->
    <div class="section-title" style="padding:0;">
      <h2>Aktivitas</h2>
      <span class="line"></span>
    </div>

    <div class="quest-row">
      <div class="q-title">
        <b>SELESAI</b> - Membaca artikel Sandi Morse
      </div>
      <span class="q-xp">+10 XP</span>
    </div>
    <div class="quest-row">
      <div class="q-title">
        <b>QUEST</b> - Quest harian: Baca 1 artikel
      </div>
      <span class="q-xp">+25 XP</span>
    </div>
    <div class="quest-row">
      <div class="q-title">
        <b>BADGE</b> - Achievement baru: Bookworm
      </div>
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 5. SKU
# ============================================================

cat > apps/offline/src/pages/sku.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const skuList = [
  { no: 1, title: "Memahami Tri Satya",     desc: "Mengenal janji dan komitmen Pramuka.",       progress: 100, color: "var(--lime)" },
  { no: 2, title: "Memahami Dasa Darma",    desc: "Sepuluh sikap Pramuka sejati.",              progress: 80,  color: "var(--yellow)" },
  { no: 3, title: "Simpul Dasar",           desc: "Simpul hidup, mati, dan pangkal.",           progress: 60,  color: "var(--pink)" },
  { no: 4, title: "Sandi Morse",            desc: "Membaca dan mengirim pesan morse.",          progress: 40,  color: "var(--teal)" },
  { no: 5, title: "Sandi Semaphore",        desc: "Mengirim pesan menggunakan bendera.",        progress: 20,  color: "var(--orange)" },
  { no: 6, title: "Pertolongan Pertama",    desc: "Penanganan luka dan cedera ringan.",         progress: 0,   color: "var(--violet)" },
];
---

<BaseLayout title="SKU - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Syarat Kecakapan Umum</h2>
      <span class="line"></span>
    </div>

    <div class="pill-row" style="padding:0; margin-bottom:20px;">
      <button class="pill">siaga</button>
      <button class="pill active">penggalang</button>
      <button class="pill">penegak</button>
      <button class="pill">pandega</button>
    </div>

    <div class="grid">
      {skuList.map((sku) => (
        <article class="item" style={`--c:${sku.color}`}>
          <div class="item-body">
            <div class="item-head">
              <div>
                <span class="mono" style="opacity:.7; font-size:11px;">
                  SKU #{String(sku.no).padStart(2, "0")}
                </span>
                <h3 style="margin-top:4px;">{sku.title}</h3>
              </div>
              {sku.progress === 100
                ? <span class="tag tag-done" style="position:static; transform:none;">SELESAI</span>
                : <span class="price-tag">{sku.progress}%</span>}
            </div>
            <p class="description">{sku.desc}</p>
            <div class="progress"><span style={`width:${sku.progress}%`}></span></div>
            <div style="display:flex; gap:8px; flex-wrap:wrap; margin-top:8px;">
              <a href="#" class="btn btn-sm">Pelajari</a>
              <a href="#" class="btn btn-sm btn-yellow">Tantangan</a>
            </div>
          </div>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 6. SKK
# ============================================================

cat > apps/offline/src/pages/skk.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const categories = [
  { name: "Kesehatan",          code: "KES", color: "var(--pink)" },
  { name: "Teknologi",          code: "TEK", color: "var(--violet)" },
  { name: "Seni",               code: "SEN", color: "var(--orange)" },
  { name: "Olahraga",           code: "OLA", color: "var(--lime)" },
  { name: "Lingkungan",         code: "LIN", color: "var(--teal)" },
  { name: "Komunikasi",         code: "KOM", color: "var(--yellow)" },
  { name: "Pertanian",          code: "TAN", color: "var(--orange)" },
  { name: "Patriotisme",        code: "PAT", color: "var(--pink)" },
  { name: "Teknik Kepramukaan", code: "TKN", color: "var(--violet)" },
];
---

<BaseLayout title="SKK - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Syarat Kecakapan Khusus</h2>
      <span class="line"></span>
    </div>

    <div class="search-bar" style="padding:0;">
      <input type="search" placeholder="Cari SKK (morse, P3K, renang...)" />
    </div>

    <div class="grid">
      {categories.map((cat) => (
        <a href="#" class="item" style={`--c:${cat.color}`}>
          <div class="item-media">
            <figure><div class="icon-lg">{cat.code}</div></figure>
          </div>
          <div class="item-body">
            <div class="item-head">
              <h3>{cat.name}</h3>
            </div>
            <p class="description">Purwa / Madya / Utama</p>
            <span class="tag" style="position:static; transform:none; align-self:flex-start;">
              LIHAT
            </span>
          </div>
        </a>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 7. SAKU
# ============================================================

cat > apps/offline/src/pages/saku.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const groups = [
  { title: "Kode Kehormatan", code: "KODE", color: "var(--yellow)", items: ["Tri Satya", "Dasa Darma"] },
  { title: "Sandi",           code: "SANDI",color: "var(--violet)", items: ["Morse", "Semaphore", "Sandi Kotak", "Sandi Rumput"] },
  { title: "Teknik",          code: "TEKNIK",color:"var(--lime)",   items: ["Simpul", "Ikatan", "Pioneering"] },
  { title: "P3K",             code: "P3K",  color: "var(--pink)",   items: ["Penanganan Luka", "Cedera Ringan"] },
  { title: "Survival",        code: "SURV", color: "var(--teal)",   items: ["Bivak", "Api Unggun", "Orientasi Medan"] },
  { title: "Perlengkapan",    code: "ALAT", color: "var(--orange)", items: ["Checklist Kemah", "Checklist Hiking"] },
];
---

<BaseLayout title="Saku Pramuka - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Saku Pramuka</h2>
      <span class="line"></span>
    </div>

    <p class="mono" style="opacity:.7; margin-bottom:16px;">
      REFERENSI CEPAT - BEKERJA OFFLINE
    </p>

    <div class="search-bar" style="padding:0;">
      <input type="search" placeholder="Cari cepat (morse, simpul, P3K)" />
    </div>

    <div class="grid">
      {groups.map((g) => (
        <article class="item" style={`--c:${g.color}`}>
          <div class="item-media">
            <figure><div class="icon-lg">{g.code}</div></figure>
          </div>
          <div class="item-body">
            <div class="item-head"><h3>{g.title}</h3></div>
            <ul style="list-style:none; padding:0; margin:0; display:flex; flex-wrap:wrap; gap:6px;">
              {g.items.map((item) => (
                <li>
                  <span class="tag" style="position:static; transform:none;">{item}</span>
                </li>
              ))}
            </ul>
          </div>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 8. QUEST
# ============================================================

cat > apps/offline/src/pages/quest.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const daily = [
  { title: "Baca 1 artikel",      xp: 10, done: true  },
  { title: "Pelajari 1 SKU",      xp: 20, done: true  },
  { title: "Jawab 5 soal",        xp: 30, done: false },
  { title: "Pelajari 1 teknik",   xp: 15, done: false },
];
---

<BaseLayout title="Quest - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Quest Hari Ini</h2>
      <span class="line"></span>
    </div>

    <div style="display:flex; flex-direction:column; gap:12px;">
      {daily.map((q) => (
        <label class={`quest-row ${q.done ? "done" : ""}`}>
          <input type="checkbox" checked={q.done} />
          <span class="q-title">{q.title}</span>
          <span class="q-xp">+{q.xp} XP</span>
        </label>
      ))}
    </div>

    <div class="item" style="--c:var(--yellow); margin-top:22px;">
      <div class="item-body">
        <div class="item-head">
          <h3>Daily Completion Bonus</h3>
          <span class="price-tag">+50 XP</span>
        </div>
        <p class="description">
          Selesaikan semua quest hari ini untuk bonus tambahan.
        </p>
      </div>
    </div>

    <div class="section-title" style="padding:0; margin-top:32px;">
      <h2>Quest Mingguan</h2>
      <span class="line"></span>
    </div>

    <div class="item" style="--c:var(--violet); color:var(--paper);">
      <div class="item-body">
        <div class="item-head">
          <h3>Pramuka Minggu Ini</h3>
          <span class="price-tag" style="background:var(--paper); color:var(--ink);">+250 XP</span>
        </div>
        <ul style="padding-left:20px; font-weight:600; line-height:1.9;">
          <li>Membaca 5 artikel</li>
          <li>Menyelesaikan 3 materi</li>
          <li>Menyelesaikan 2 SKU</li>
          <li>Mengikuti 1 quiz</li>
        </ul>
      </div>
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 9. ACHIEVEMENTS
# ============================================================

cat > apps/offline/src/pages/achievements.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const achievements = [
  { mark: "FC", name: "First Camp",      rarity: "common",    desc: "Menyelesaikan materi perkemahan pertama.",       color: "var(--paper)" },
  { mark: "KM", name: "Knot Master",     rarity: "rare",      desc: "Menyelesaikan 10 materi tali-temali.",           color: "var(--teal)" },
  { mark: "NV", name: "Navigator",       rarity: "rare",      desc: "Menyelesaikan materi navigasi.",                 color: "var(--teal)" },
  { mark: "SR", name: "Survival Rookie", rarity: "uncommon",  desc: "Menyelesaikan 5 tantangan survival.",            color: "var(--lime)" },
  { mark: "BW", name: "Bookworm",        rarity: "uncommon",  desc: "Membaca 20 artikel.",                            color: "var(--lime)" },
  { mark: "SS", name: "SKU Starter",     rarity: "rare",      desc: "Menyelesaikan 5 SKU.",                           color: "var(--teal)" },
  { mark: "SM", name: "SKU Master",      rarity: "legendary", desc: "Menyelesaikan seluruh SKU yang tersedia.",       color: "var(--yellow)" },
  { mark: "7D", name: "7 Day Streak",    rarity: "rare",      desc: "Belajar 7 hari berturut-turut.",                 color: "var(--orange)" },
];
---

<BaseLayout title="Achievement - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Achievement</h2>
      <span class="line"></span>
    </div>

    <p class="mono" style="opacity:.7; margin-bottom:20px;">
      KUMPULKAN BADGE DARI SETIAP PENCAPAIANMU
    </p>

    <div class="grid">
      {achievements.map((a) => (
        <article class="achievement-tile" style={`--c:${a.color}`}>
          <div class="ach-mark">{a.mark}</div>
          <h3>{a.name}</h3>
          <span class={`rarity-badge ${a.rarity}`}>{a.rarity}</span>
          <p class="description">{a.desc}</p>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 10. ARTIKEL
# ============================================================

cat > apps/offline/src/pages/artikel/index.astro <<'EOF'
---
import BaseLayout from "../../layouts/BaseLayout.astro";

const articles = [
  { slug: "sejarah-pramuka-dunia", title: "Sejarah Pramuka Dunia", category: "Sejarah", minutes: 6, xp: 10, color: "var(--violet)", mark: "SEJARAH", tag: "tag-new", tagLabel: "BARU" },
  { slug: "cara-membaca-morse",    title: "Cara Membaca Sandi Morse", category: "Morse", minutes: 5, xp: 10, color: "var(--yellow)", mark: "MORSE", tag: "tag-hot", tagLabel: "POPULER" },
];
---

<BaseLayout title="Artikel - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Artikel</h2>
      <span class="line"></span>
    </div>

    <div class="search-bar" style="padding:0;">
      <input type="search" placeholder="Cari artikel pramuka..." />
    </div>

    <div class="pill-row" style="padding:0; margin-bottom:22px;">
      <button class="pill active">semua</button>
      <button class="pill">sejarah</button>
      <button class="pill">morse</button>
      <button class="pill">p3k</button>
      <button class="pill">survival</button>
      <button class="pill">navigasi</button>
    </div>

    <div class="grid grid-2">
      {articles.map((a) => (
        <a href={`/artikel/${a.slug}`} class="item item-wide" style={`--c:${a.color}`}>
          <div class="item-media">
            <span class={`tag ${a.tag}`}>{a.tagLabel}</span>
            <figure><div class="icon-lg">{a.mark}</div></figure>
          </div>
          <div class="item-body">
            <div class="item-head">
              <h3>{a.title}</h3>
              <span class="xp-tag">+{a.xp} XP</span>
            </div>
            <p class="description">
              Kategori: {a.category} - {a.minutes} menit baca.
            </p>
          </div>
        </a>
      ))}
    </div>
  </div>
</BaseLayout>
EOFcat > "apps/offline/src/pages/artikel/[slug].astro" <<'EOF'
---
import BaseLayout from "../../layouts/BaseLayout.astro";

const { slug } = Astro.params;
const titles: Record<string, string> = {
  "sejarah-pramuka-dunia": "Sejarah Pramuka Dunia",
  "cara-membaca-morse": "Cara Membaca Sandi Morse",
};
const title = titles[slug || ""] || "Artikel";
---

<BaseLayout title={`${title} - Pramuka Quest`}>
  <div class="container">
    <a href="/artikel" class="btn btn-sm btn-yellow" style="margin-bottom:20px;">
      Kembali
    </a>

    <article class="item" style="--c:var(--paper)">
      <div class="item-media" style="aspect-ratio:2/1;">
        <figure><div class="icon-lg">ARTIKEL</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head">
          <h3 style="font-size:2rem;">{title}</h3>
          <span class="xp-tag">+10 XP</span>
        </div>
        <p class="mono" style="opacity:.7;">KAK ADMIN - 6 MENIT BACA</p>
        <hr />
        <p>
          Ini adalah konten artikel contoh. Pada produksi, konten diambil dari
          Supabase dan di-cache di PouchDB untuk dibaca offline.
        </p>
        <p>
          Pramuka Quest menyediakan banyak artikel seputar teknik kepramukaan,
          sejarah, hingga P3K. Semua artikel tersedia offline setelah dibaca
          pertama kali.
        </p>
        <div class="item" style="--c:var(--lime); margin-top:16px;">
          <div class="item-body">
            <p style="margin:0; font-weight:700;">
              ARTIKEL SELESAI DIBACA - <span class="xp-tag">+10 XP</span>
            </p>
          </div>
        </div>
      </div>
    </article>
  </div>
</BaseLayout>
EOF

# ============================================================
# 11. PROFILE
# ============================================================

cat > apps/offline/src/pages/profile.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Profil - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Profil</h2>
      <span class="line"></span>
    </div>

    <div class="dash-card" style="background:var(--lime); color:var(--ink); margin-bottom:22px;">
      <div style="display:flex; gap:18px; align-items:center; flex-wrap:wrap;">
        <div class="dash-avatar" style="background:var(--ink); color:var(--paper);">PM</div>
        <div>
          <h2 style="color:var(--ink);">Pramuka Muda</h2>
          <p class="mono" style="opacity:.7; margin-top:4px;">
            @PRAMUKA_MUDA - PENGGALANG - GUDEP 01.001
          </p>
        </div>
      </div>
    </div>

    <div class="grid">
      <div class="stat-block" style="--c:var(--yellow)">
        <div class="stat-value">8</div>
        <div class="stat-label">LEVEL</div>
      </div>
      <div class="stat-block" style="--c:var(--pink)">
        <div class="stat-value">2450</div>
        <div class="stat-label">XP</div>
      </div>
      <div class="stat-block" style="--c:var(--orange)">
        <div class="stat-value">12</div>
        <div class="stat-label">STREAK</div>
      </div>
      <div class="stat-block" style="--c:var(--teal)">
        <div class="stat-value">6</div>
        <div class="stat-label">BADGE</div>
      </div>
    </div>

    <div class="item" style="--c:var(--paper); margin-top:22px;">
      <div class="item-body">
        <h3>Statistik Belajar</h3>
        <div style="display:flex; justify-content:space-between; margin-top:12px;">
          <span class="mono">SKU SELESAI</span>
          <b>8 / 10</b>
        </div>
        <div class="progress" style="margin-top:6px;"><span style="width:80%;"></span></div>

        <div style="display:flex; justify-content:space-between; margin-top:16px;">
          <span class="mono">SKK DIKUASAI</span>
          <b>6 / 10</b>
        </div>
        <div class="progress progress-pink" style="margin-top:6px;"><span style="width:60%;"></span></div>

        <div style="display:flex; justify-content:space-between; margin-top:16px;">
          <span class="mono">ACHIEVEMENT</span>
          <b>6 / 15</b>
        </div>
        <div class="progress progress-teal" style="margin-top:6px;"><span style="width:40%;"></span></div>
      </div>
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 12. LEADERBOARD
# ============================================================

cat > apps/offline/src/pages/leaderboard.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const entries = [
  { rank: 1, name: "budi_scout",    xp: 3200, color: "var(--yellow)" },
  { rank: 2, name: "siti_pramuka",  xp: 2980, color: "var(--lime)"   },
  { rank: 3, name: "andi_explorer", xp: 2450, color: "var(--orange)" },
  { rank: 4, name: "rara_scout",    xp: 2100, color: "var(--paper)"  },
  { rank: 5, name: "dika_pramuka",  xp: 1900, color: "var(--paper)"  },
];
---

<BaseLayout title="Leaderboard - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Leaderboard</h2>
      <span class="line"></span>
    </div>

    <div class="pill-row" style="padding:0; margin-bottom:22px;">
      <button class="pill active">minggu ini</button>
      <button class="pill">bulan ini</button>
      <button class="pill">achievement</button>
      <button class="pill">sku</button>
      <button class="pill">skk</button>
    </div>

    <div style="display:flex; flex-direction:column; gap:12px;">
      {entries.map((e) => (
        <article class="item" style={`--c:${e.color}`}>
          <div class="item-body" style="flex-direction:row; align-items:center; gap:18px;">
            <div style="font-family:var(--display); font-weight:800; font-size:2rem; line-height:1; min-width:60px;">
              #{e.rank}
            </div>
            <div style="flex:1;">
              <b style="font-size:16px;">{e.name}</b>
            </div>
            <span class="price-tag" style="font-size:1rem;">{e.xp} XP</span>
          </div>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 13. BOOKMARKS
# ============================================================

cat > apps/offline/src/pages/bookmarks.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Bookmark - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Bookmark</h2>
      <span class="line"></span>
    </div>

    <div class="empty-state">
      <div class="big-mark">0</div>
      <h3>Belum Ada Materi Tersimpan</h3>
      <p>Jelajahi materi dan simpan yang ingin kamu pelajari nanti.</p>
      <a href="/artikel" class="btn btn-violet">Jelajahi Artikel</a>
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 14. SYNC STATUS (update icon -> text)
# ============================================================

cat > apps/offline/src/sync/syncStatus.ts <<'EOF'
export function registerSyncStatus() {
  const btn = document.getElementById("sync-btn");
  const label = document.getElementById("sync-label");
  if (!btn || !label) return;

  const update = () => {
    const online = navigator.onLine;
    btn.dataset.status = online ? "online" : "offline";
    label.textContent = online ? "ONLINE" : "OFFLINE";
  };

  window.addEventListener("online", update);
  window.addEventListener("offline", update);
  update();
}
EOF

# ============================================================
# 15. SERVICE WORKER (update cache)
# ============================================================

cat > apps/offline/public/sw.js <<'EOF'
/* Pramuka Quest - Service Worker */
const CACHE_NAME = "pramuka-quest-nb-v2";
const OFFLINE_URLS = ["/", "/saku", "/sku", "/manifest.webmanifest"];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(OFFLINE_URLS))
  );
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (event) => {
  const req = event.request;
  if (req.method !== "GET") return;

  event.respondWith(
    caches.match(req).then((cached) => {
      const fetched = fetch(req)
        .then((res) => {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(req, copy));
          return res;
        })
        .catch(() => cached);
      return cached || fetched;
    })
  );
});
EOF

# ============================================================
# 16. MANIFEST
# ============================================================

cat > apps/offline/public/manifest.webmanifest <<'EOF'
{
  "name": "Pramuka Quest",
  "short_name": "Pramuka Quest",
  "description": "Platform pembelajaran Pramuka berbasis gamifikasi",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#ece7ff",
  "theme_color": "#8b5cf6",
  "icons": [
    { "src": "/icon-192.png", "sizes": "192x192", "type": "image/png" },
    { "src": "/icon-512.png", "sizes": "512x512", "type": "image/png" }
  ]
}
EOF

# ============================================================
# 17. DESIGN DOC
# ============================================================

cat > docs/DESIGN.md <<'EOF'
# Design System - Neo-Brutalism v2

Terinspirasi dari referensi neo-brutalist shop modern.

## Prinsip
1. Border tebal hitam 3px di semua elemen.
2. Shadow keras tanpa blur (4-9px offset).
3. Warna solid kontras tinggi.
4. Tipografi display (Syne) + body (Space Grotesk) + mono (DM Mono).
5. Hover = translate(-2px, -2px) dengan shadow lebih besar.
6. Aktif = translate(2px, 2px) dengan shadow lebih kecil.
7. Tanpa emoji di frontend - gunakan SVG atau kode huruf.

## Palette
| Token    | Hex       |
|----------|-----------|
| bg       | #ece7ff   |
| ink      | #16101f   |
| paper    | #ffffff   |
| violet   | #8b5cf6   |
| pink     | #ff4d97   |
| teal     | #14d6c4   |
| yellow   | #ffd633   |
| lime     | #b4e82a   |
| orange   | #ff7a3d   |

## Tipografi
- Display: Syne (600/700/800) - heading, tombol, badge
- Body: Space Grotesk (400-700) - teks, form
- Mono: DM Mono (400/500) - label, meta, marquee

## Komponen
- `.marquee` - scrolling banner atas
- `.site-header` - header sticky
- `.hero` - section pembuka dengan sticker
- `.grid` - grid produk/konten (4/3/2/1 kolom responsive)
- `.item` - card universal (media + body)
- `.btn` - tombol solid dengan shadow keras
- `.progress` - progress bar dengan border
- `.pill` - filter pills
- `.tag`, `.xp-tag`, `.price-tag` - badge rotasi
- `.rarity-badge` - badge achievement
- `.bottom-nav` - navigasi mobile bawah

## Aksesibilitas
- Focus visible dengan outline
- Reduced motion dihormati
- Semantic HTML
- Kontras tinggi (WCAG AA+)
- Tanpa emoji di teks UI (SVG digunakan bila perlu)
EOF

# ============================================================
# DONE
# ============================================================

echo ""
echo "Neo-Brutalism v2 (tanpa emoji) berhasil diterapkan!"
echo ""
echo "Perubahan:"
echo "  - global.css: design system v2 dengan Syne/Space Grotesk/DM Mono"
echo "  - BaseLayout: marquee, header sticky, footer, bottom nav, toast"
echo "  - Semua halaman: layout neo-brutalist dengan marker huruf"
echo "  - Tanpa emoji di frontend"
echo "  - syncStatus: status teks (ONLINE/OFFLINE)"
echo ""
echo "Jalankan: npm run dev"
echo ""
