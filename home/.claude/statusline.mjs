// Claude Code status line (kawaii): model / ctx使用率 / 5h・7d 利用制限消費率
//
// Windows と WSL の両方で mise の node だけで動かすため JS で書いている (bash や python3 に依存しない)。
import { readFileSync } from "node:fs";

let d = {};
try {
  d = JSON.parse(readFileSync(0, "utf8"));
} catch {}

// 値が無いことを 0% と混同しないよう、辿れなければ null を返す
const pct = (...path) => {
  let cur = d;
  for (const k of path) {
    if (cur === null || typeof cur !== "object") return null;
    cur = cur[k];
  }
  return typeof cur === "number" ? cur : null;
};

const pick = (p, [low, mid, high]) => (p < 50 ? low : p < 80 ? mid : high);

const part = (label, p, faces, unknown) =>
  p === null ? `${label} ${unknown} --%` : `${label} ${pick(p, faces)} ${Math.round(p)}%`;

const model = d.model?.display_name || "?";
const ctx = part("ctx", pct("context_window", "used_percentage"), ["(◕‿◕)", "(・_・;)", "(>_<)"], "(・-・)");
const five = part("5h", pct("rate_limits", "five_hour", "used_percentage"), ["✨", "⏳", "🔥"], "💤");
const week = part("7d", pct("rate_limits", "seven_day", "used_percentage"), ["💗", "💦", "😵"], "💤");

const C = { model: "\x1b[2;35m", ctx: "\x1b[2;36m", "5h": "\x1b[2;33m", "7d": "\x1b[2;95m" };
const R = "\x1b[0m";
process.stdout.write(
  `${C.model}🌸 ${model}${R} ｜ ${C.ctx}${ctx}${R} ｜ ${C["5h"]}${five}${R} ｜ ${C["7d"]}${week}${R}`,
);
