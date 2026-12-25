import { db } from "../db/pouch";

export async function runSync(apiUrl: string, token?: string) {
  if (!navigator.onLine) return { skipped: true };

  const changes = await db.changes({ since: 0, include_docs: true });
  const payload = changes.results.map((c: any) => c.doc);

  try {
    const res = await fetch(`${apiUrl}/api/sync`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        ...(token ? { Authorization: `Bearer ${token}` } : {}),
      },
      body: JSON.stringify({ changes: payload }),
    });
    if (!res.ok) throw new Error("Sync failed");
    return await res.json();
  } catch (e) {
    console.warn("Sync error:", e);
    return { error: true };
  }
}
