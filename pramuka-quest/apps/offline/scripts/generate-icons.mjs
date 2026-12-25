/* Membuat ikon PWA PNG tanpa dependency tambahan.
   Dijalankan otomatis lewat script "prebuild" dan "predev". */
import { deflateSync } from "node:zlib";
import { mkdirSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const publicDir = join(dirname(fileURLToPath(import.meta.url)), "..", "public");

const COLORS = {
  yellow: [255, 214, 51],
  ink: [22, 16, 31],
  violet: [139, 92, 246],
  pink: [255, 77, 151],
};

function crc32(buf) {
  let table = crc32.table;
  if (!table) {
    table = crc32.table = new Int32Array(256);
    for (let n = 0; n < 256; n++) {
      let c = n;
      for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
      table[n] = c;
    }
  }
  let crc = -1;
  for (let i = 0; i < buf.length; i++) crc = (crc >>> 8) ^ table[(crc ^ buf[i]) & 0xff];
  return (crc ^ -1) >>> 0;
}

function chunk(type, data) {
  const len = Buffer.alloc(4);
  len.writeUInt32BE(data.length);
  const body = Buffer.concat([Buffer.from(type, "ascii"), data]);
  const crc = Buffer.alloc(4);
  crc.writeUInt32BE(crc32(body));
  return Buffer.concat([len, body, crc]);
}

function encodePng(size, pixelAt) {
  const raw = Buffer.alloc(size * (size * 3 + 1));
  let offset = 0;
  for (let y = 0; y < size; y++) {
    raw[offset++] = 0; // filter: none
    for (let x = 0; x < size; x++) {
      const [r, g, b] = pixelAt(x / size, y / size);
      raw[offset++] = r;
      raw[offset++] = g;
      raw[offset++] = b;
    }
  }
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(size, 0);
  ihdr.writeUInt32BE(size, 4);
  ihdr[8] = 8; // bit depth
  ihdr[9] = 2; // color type: RGB
  return Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk("IHDR", ihdr),
    chunk("IDAT", deflateSync(raw, { level: 9 })),
    chunk("IEND", Buffer.alloc(0)),
  ]);
}

function inTriangle(x, y, ax, ay, bx, by, cx, cy) {
  const d = (by - cy) * (ax - cx) + (cx - bx) * (ay - cy);
  const a = ((by - cy) * (x - cx) + (cx - bx) * (y - cy)) / d;
  const b = ((cy - ay) * (x - cx) + (ax - cx) * (y - cy)) / d;
  const c = 1 - a - b;
  return a >= 0 && b >= 0 && c >= 0;
}

function drawIcon(maskable) {
  // maskable: beri ruang aman lebih besar di tepi
  const pad = maskable ? 0.14 : 0.035;
  const s = 1 - pad * 2;
  return (x, y) => {
    const u = (x - pad) / s;
    const v = (y - pad) / s;
    if (u < 0 || u > 1 || v < 0 || v > 1) return COLORS.yellow;
    // bendera
    if (inTriangle(u, v, 0.52, 0.1, 0.67, 0.145, 0.52, 0.19)) return COLORS.pink;
    // tiang bendera
    if (u > 0.48 && u < 0.52 && v > 0.1 && v < 0.24) return COLORS.ink;
    // pintu tenda
    if (inTriangle(u, v, 0.5, 0.465, 0.655, 0.765, 0.345, 0.765)) return COLORS.ink;
    // tenda
    if (inTriangle(u, v, 0.5, 0.18, 0.84, 0.765, 0.16, 0.765)) {
      // garis tepi tenda
      const edge =
        inTriangle(u, v, 0.5, 0.245, 0.775, 0.72, 0.225, 0.72) ? COLORS.violet : COLORS.ink;
      return edge;
    }
    // bingkai
    const border = 0.055;
    if (u < border || u > 1 - border || v < border || v > 1 - border) return COLORS.ink;
    return COLORS.yellow;
  };
}

mkdirSync(publicDir, { recursive: true });
for (const [file, size, maskable] of [
  ["icon-192.png", 192, false],
  ["icon-512.png", 512, false],
  ["icon-maskable-512.png", 512, true],
]) {
  writeFileSync(join(publicDir, file), encodePng(size, drawIcon(maskable)));
  console.log(`ikon dibuat: public/${file} (${size}x${size})`);
}
