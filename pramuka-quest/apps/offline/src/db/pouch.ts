/* Penyimpanan dokumen lokal sederhana berbasis localStorage.
   Path file dipertahankan dari versi PouchDB lama agar impor lama tetap
   bekerja, tetapi tidak lagi membutuhkan dependency PouchDB.
   Progress utama aplikasi disimpan oleh src/lib/app.ts. */

const PREFIX = "pramuka-quest-doc:";

export async function putLocal<T extends { _id: string }>(doc: T) {
  try {
    localStorage.setItem(PREFIX + doc._id, JSON.stringify(doc));
  } catch (e) {
    console.error("putLocal error", e);
  }
}

export async function getLocal<T>(id: string): Promise<T | null> {
  try {
    const raw = localStorage.getItem(PREFIX + id);
    return raw ? (JSON.parse(raw) as T) : null;
  } catch {
    return null;
  }
}

export async function allLocal<T>(prefix?: string): Promise<T[]> {
  const results: T[] = [];
  try {
    for (let i = 0; i < localStorage.length; i++) {
      const key = localStorage.key(i);
      if (!key?.startsWith(PREFIX)) continue;
      const id = key.slice(PREFIX.length);
      if (prefix && !id.startsWith(prefix)) continue;
      const raw = localStorage.getItem(key);
      if (raw) results.push(JSON.parse(raw) as T);
    }
  } catch (e) {
    console.error("allLocal error", e);
  }
  return results;
}
