import PouchDB from "pouchdb-browser";

export const db = new PouchDB("pramuka-quest");

export async function putLocal<T extends { _id: string }>(doc: T) {
  try {
    const existing = await db.get(doc._id).catch(() => null);
    if (existing) {
      await db.put({ ...existing, ...doc });
    } else {
      await db.put(doc);
    }
  } catch (e) {
    console.error("putLocal error", e);
  }
}

export async function getLocal<T>(id: string): Promise<T | null> {
  try {
    return (await db.get(id)) as T;
  } catch {
    return null;
  }
}

export async function allLocal<T>(prefix?: string): Promise<T[]> {
  const result = await db.allDocs({ include_docs: true });
  return result.rows
    .map((r) => r.doc as T)
    .filter((d: any) => (prefix ? d._id?.startsWith(prefix) : true));
}
