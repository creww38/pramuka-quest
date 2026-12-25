/* Sinkronisasi progress ke API (opsional, butuh login).
   Aplikasi tetap full berfungsi offline tanpa sinkronisasi ini. */

const STATE_KEY = "pramuka-quest-state-v1";

export async function pushProgress(apiUrl: string, token: string) {
  if (!navigator.onLine) return { skipped: true as const };
  let progress: unknown = null;
  try {
    progress = JSON.parse(localStorage.getItem(STATE_KEY) || "null");
  } catch {
    progress = null;
  }
  if (!progress) return { skipped: true as const };
  const res = await fetch(`${apiUrl.replace(/\/$/, "")}/api/sync`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${token}`,
    },
    body: JSON.stringify({ progress }),
  });
  if (!res.ok) throw new Error(`Sync gagal (${res.status})`);
  return res.json();
}

export async function pullProgress(apiUrl: string, token: string) {
  const res = await fetch(`${apiUrl.replace(/\/$/, "")}/api/sync`, {
    headers: { Authorization: `Bearer ${token}` },
  });
  if (!res.ok) throw new Error(`Ambil progress gagal (${res.status})`);
  const body = await res.json();
  if (body?.data?.progress) {
    localStorage.setItem(STATE_KEY, JSON.stringify(body.data.progress));
  }
  return body;
}

/** Kompatibilitas nama lama. */
export const runSync = pushProgress;
