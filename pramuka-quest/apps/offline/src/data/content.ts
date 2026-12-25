/* Konten Pramuka Quest.
   Semua materi di bawah ini adalah ringkasan belajar mandiri.
   Penilaian SKU/SKK resmi tetap dilakukan pembina di gugus depan. */

export type Golongan = "siaga" | "penggalang" | "penegak" | "pandega";

export const GOLONGAN: { id: Golongan; label: string; usia: string }[] = [
  { id: "siaga", label: "Siaga", usia: "7-10 tahun" },
  { id: "penggalang", label: "Penggalang", usia: "11-15 tahun" },
  { id: "penegak", label: "Penegak", usia: "16-20 tahun" },
  { id: "pandega", label: "Pandega", usia: "21-25 tahun" },
];

export interface Materi {
  id: string;
  title: string;
  desc: string;
  detail: string;
  steps: string[];
  xp: number;
  color: string;
}

export interface SkuItem extends Materi {
  golongan: Golongan;
  no: number;
}

const sku = (
  golongan: Golongan,
  no: number,
  title: string,
  desc: string,
  detail: string,
  steps: string[],
  color: string,
): SkuItem => ({
  id: `sku-${golongan}-${no}`,
  golongan,
  no,
  title,
  desc,
  detail,
  steps,
  xp: 50,
  color,
});

export const SKU: SkuItem[] = [
  // Siaga
  sku("siaga", 1, "Mengenal Tri Satya Siaga", "Janji Pramuka Siaga dan maknanya.", "Tri Satya Siaga adalah janji untuk bersungguh-sungguh menjalankan kewajiban kepada Tuhan, Negara Kesatuan Republik Indonesia, dan mengikuti tata krama keluarga.", ["Hafalkan bunyi Tri Satya Siaga.", "Ceritakan satu contoh menepati janji di rumah.", "Tunjukkan sikap siap saat mengucapkannya."], "var(--lime)"),
  sku("siaga", 2, "Mengenal Dwi Darma", "Dua sikap utama Pramuka Siaga.", "Dwi Darma: Siaga berbakti kepada ayah dan ibundanya, Siaga berani dan tidak putus asa.", ["Hafalkan Dwi Darma.", "Sebutkan contoh berbakti kepada orang tua.", "Sebutkan contoh berani dan tidak putus asa."], "var(--yellow)"),
  sku("siaga", 3, "Salam dan Tanda Pengenal", "Salam Pramuka dan arti seragam.", "Salam Pramuka dilakukan dengan tangan kanan, tiga jari tegak sebagai lambang Tri Satya. Seragam dikenakan rapi sebagai tanda pengenal anggota Gerakan Pramuka.", ["Praktikkan salam Pramuka yang benar.", "Sebutkan bagian seragam Pramuka.", "Jaga kerapian seragam sebelum latihan."], "var(--pink)"),
  sku("siaga", 4, "Mengenal Lambang Pramuka", "Tunas kelapa dan maknanya.", "Lambang Gerakan Pramuka adalah tunas kelapa, melambangkan Pramuka yang berguna, kuat, dan dapat tumbuh di mana saja.", ["Gambar tunas kelapa sederhana.", "Sebutkan tiga makna tunas kelapa.", "Ceritakan mengapa kelapa disebut serbaguna."], "var(--teal)"),
  sku("siaga", 5, "Baris-Berbaris Dasar", "Siap, istirahat, dan hadap kanan-kiri.", "Baris-berbaris melatih disiplin dan kekompakan barung. Gerakan dasar: sikap sempurna, istirahat di tempat, lencang kanan, hadap kanan, dan hadap kiri.", ["Ikuti aba-aba sikap sempurna.", "Praktikkan hadap kanan dan kiri.", "Berbaris rapi bersama barung."], "var(--orange)"),
  sku("siaga", 6, "Menjaga Kebersihan Diri", "Cuci tangan, sikat gigi, dan mandi teratur.", "Kebersihan diri menjaga tubuh sehat dan siap berlatih. Cuci tangan pakai sabun sebelum makan dan sesudah bermain.", ["Praktikkan cuci tangan 6 langkah.", "Sebutkan waktu menyikat gigi.", "Rapikan perlengkapan pribadi sendiri."], "var(--violet)"),
  sku("siaga", 7, "Mengenal Alam Sekitar", "Pohon, hewan, dan menjaga lingkungan.", "Pramuka Siaga belajar mencintai alam: mengenal pohon di sekitar sekolah, tidak membuang sampah sembarangan, dan menyiram tanaman.", ["Sebutkan lima pohon di sekitar sekolah.", "Pilah sampah organik dan anorganik.", "Siram satu tanaman dan catat pertumbuhannya."], "var(--lime)"),
  sku("siaga", 8, "Bermain dan Bernyanyi Bersama", "Lagu Pramuka dan permainan barung.", "Bermain dan bernyanyi melatih keberanian tampil dan kekompakan. Hafalkan lagu Hymne Pramuka dan satu lagu permainan.", ["Nyanyikan Hymne Pramuka bersama barung.", "Ikuti satu permainan kelompok dengan sportif.", "Tampil berani di depan barung."], "var(--yellow)"),

  // Penggalang
  sku("penggalang", 1, "Memahami Tri Satya", "Mengenal janji dan komitmen Pramuka.", "Tri Satya adalah janji Pramuka Penggalang, Penegak, dan Pandega: menjalankan kewajiban kepada Tuhan dan NKRI, menolong sesama hidup, serta menepati Dasa Darma.", ["Hafalkan Tri Satya dengan benar.", "Jelaskan makna tiap bait dengan bahasa sendiri.", "Tulis satu komitmen yang akan dijalankan minggu ini."], "var(--lime)"),
  sku("penggalang", 2, "Memahami Dasa Darma", "Sepuluh sikap Pramuka sejati.", "Dasa Darma adalah sepuluh sikap hidup Pramuka, dari takwa kepada Tuhan Yang Maha Esa sampai suci dalam pikiran, perkataan, dan perbuatan.", ["Hafalkan sepuluh Dasa Darma berurutan.", "Pilih tiga darma dan beri contoh nyata.", "Diskusikan penerapannya di regu."], "var(--yellow)"),
  sku("penggalang", 3, "Simpul Dasar", "Simpul hidup, mati, pangkal, dan jangkar.", "Simpul dasar adalah fondasi tali-temali. Simpul mati menyambung dua tali sama besar, simpul hidup mudah dilepas, simpul pangkal mengawali ikatan pada tongkat.", ["Buat simpul mati dan simpul hidup.", "Buat simpul pangkal pada tongkat.", "Sebutkan kegunaan tiap simpul."], "var(--pink)"),
  sku("penggalang", 4, "Sandi Morse", "Membaca dan mengirim pesan morse.", "Morse mewakili huruf dengan titik dan garis. Kuasai huruf vokal dan huruf yang sering dipakai lebih dulu, lalu latih menerima kata pendek.", ["Hafalkan morse A-Z.", "Terima pesan 5 kata dari teman.", "Kirim namamu dengan peluit atau senter."], "var(--teal)"),
  sku("penggalang", 5, "Sandi Semaphore", "Mengirim pesan menggunakan bendera.", "Semaphore memakai dua bendera pada delapan arah mata angin. Setiap huruf adalah kombinasi dua posisi bendera.", ["Hafalkan posisi huruf A-Z.", "Kirim kata pendek ke regu lain.", "Terima dan catat pesan semaphore."], "var(--orange)"),
  sku("penggalang", 6, "Pertolongan Pertama", "Penanganan luka dan cedera ringan.", "P3K dasar: bersihkan luka dengan air bersih, tutup dengan kasa steril, tekan untuk menghentikan perdarahan, dan segera minta bantuan orang dewasa untuk cedera serius.", ["Sebutkan isi kotak P3K regu.", "Praktikkan membalut luka ringan.", "Sebutkan tanda cedera yang harus dirujuk."], "var(--violet)"),
  sku("penggalang", 7, "Navigasi Kompas", "Arah mata angin dan menentukan azimut.", "Kompas menunjukkan arah utara magnetis. Dengan kompas dan peta sederhana, Pramuka dapat menentukan arah perjalanan dan kembali ke titik awal.", ["Sebutkan 8 arah mata angin.", "Tentukan azimut sebuah benda.", "Berjalan mengikuti azimut dan kembali."], "var(--lime)"),
  sku("penggalang", 8, "Ikatan dan Pioneering", "Ikatan palang, silang, dan kaki tiga.", "Pioneering membangun konstruksi dari tongkat dan tali: ikatan palang untuk dua tongkat bersilangan, ikatan kaki tiga untuk tiang bendera dan menara pandang sederhana.", ["Buat ikatan palang yang kuat.", "Buat kaki tiga berdiri sendiri.", "Bangun satu konstruksi bersama regu."], "var(--yellow)"),
  sku("penggalang", 9, "Perkemahan dan Bivak", "Mendirikan tenda dan bivak darurat.", "Bivak adalah tempat berlindung sementara dari ponco, tali, dan dahan. Pilih tempat kering, aman dari aliran air, dan tidak di bawah pohon rapuh.", ["Dirikan tenda regu dengan benar.", "Buat bivak dari ponco.", "Susun checklist perlengkapan kemah."], "var(--pink)"),
  sku("penggalang", 10, "Kepemimpinan Regu", "Memimpin musyawarah dan membagi tugas.", "Pemimpin regu mengatur musyawarah, membagi tugas piket, dan memastikan semua anggota terlibat. Keputusan diambil bersama, bukan sendiri.", ["Pimpin musyawarah regu 15 menit.", "Buat jadwal piket yang adil.", "Evaluasi kegiatan bersama anggota."], "var(--teal)"),

  // Penegak
  sku("penegak", 1, "Menghayati Tri Satya dan Dasa Darma", "Kode kehormatan sebagai pedoman hidup.", "Bagi Penegak, Tri Satya dan Dasa Darma bukan hafalan, melainkan pedoman mengambil keputusan di sekolah, sangga, dan masyarakat.", ["Tulis refleksi penerapan Dasa Darma.", "Diskusikan dilema moral bersama sangga.", "Tunjukkan konsistensi sikap dalam kegiatan."], "var(--violet)"),
  sku("penegak", 2, "Manajemen Sangga dan Ambalan", "Struktur, program kerja, dan administrasi.", "Ambalan dikelola Dewan Ambalan dengan program kerja semesteran, administrasi keuangan transparan, dan evaluasi berkala.", ["Susun program kerja satu semester.", "Buat laporan keuangan sederhana.", "Pimpin rapat Dewan Ambalan."], "var(--lime)"),
  sku("penegak", 3, "Pioneering Lanjut", "Menara pandang dan jembatan darurat.", "Konstruksi pioneering lanjut menuntut perhitungan beban, ikatan yang rapi, dan keselamatan kerja. Selalu uji konstruksi sebelum dipakai.", ["Rancang sketsa konstruksi.", "Bangun menara pandang bersama sangga.", "Uji keamanan sebelum digunakan."], "var(--yellow)"),
  sku("penegak", 4, "Navigasi Darat dan Peta", "Membaca peta topografi dan resection.", "Navigasi darat menggabungkan peta, kompas, dan tanda medan untuk menentukan posisi dan rute perjalanan jauh.", ["Baca simbol peta topografi.", "Tentukan posisi dengan resection.", "Susun rencana rute perjalanan."], "var(--pink)"),
  sku("penegak", 5, "Survival dan SAR Dasar", "Bertahan hidup dan pertolongan di alam.", "Survival dasar meliputi air, api, tempat berlindung, dan sinyal pertolongan. Keselamatan tim selalu di atas target perjalanan.", ["Sebutkan prioritas survival.", "Buat sinyal pertolongan yang terlihat.", "Susun rencana evakuasi sederhana."], "var(--teal)"),
  sku("penegak", 6, "Pengabdian Masyarakat", "Bakti sosial dan proyek kemanusiaan.", "Penegak mengabdi lewat proyek nyata: bakti sosial, donor darah, penghijauan, atau bantuan kebencanaan sesuai kemampuan.", ["Rancang satu proyek pengabdian.", "Laksanakan bersama ambalan.", "Buat laporan dan evaluasi kegiatan."], "var(--orange)"),
  sku("penegak", 7, "Kewirausahaan Pramuka", "Mengelola usaha kecil ambalan.", "Kewirausahaan melatih kemandirian dana kegiatan: merancang produk, menghitung modal, dan mencatat penjualan dengan jujur.", ["Hitung modal dan harga jual.", "Jalankan penjualan di kegiatan sekolah.", "Catat laba dan penggunaannya."], "var(--violet)"),
  sku("penegak", 8, "Komunikasi dan Jurnalistik", "Menulis berita dan mengelola media ambalan.", "Penegak mampu menulis berita kegiatan yang akurat, mengambil foto yang layak, dan mengelola media sosial ambalan dengan etika.", ["Tulis berita kegiatan 5W+1H.", "Ambil foto dokumentasi yang baik.", "Publikasikan dengan izin pembina."], "var(--lime)"),

  // Pandega
  sku("pandega", 1, "Kepemimpinan Racana", "Memimpin racana dan membina Penegak.", "Pandega membina Penegak sebagai mitra, mengelola racana secara demokratis, dan menjadi teladan kode kehormatan.", ["Susun program racana tahunan.", "Dampingi satu kegiatan Penegak.", "Evaluasi kepemimpinan bersama anggota."], "var(--yellow)"),
  sku("pandega", 2, "Manajemen Proyek Pengabdian", "Merancang dan mengevaluasi proyek besar.", "Proyek pengabdian Pandega dirancang dengan analisis kebutuhan, anggaran, kemitraan, dan indikator keberhasilan yang terukur.", ["Buat proposal proyek lengkap.", "Jalin kemitraan dengan pihak terkait.", "Ukur dampak dan laporkan hasilnya."], "var(--pink)"),
  sku("pandega", 3, "Pembinaan dan Pelatihan", "Menjadi instruktur materi kepramukaan.", "Pandega mampu merancang sesi latihan, menyampaikan materi dengan metode yang sesuai usia, dan menilai hasil belajar peserta.", ["Susun rencana sesi latihan.", "Sampaikan materi di depan peserta.", "Nilai dan beri umpan balik peserta."], "var(--teal)"),
  sku("pandega", 4, "Penelitian dan Pengembangan", "Meneliti kebutuhan gugus depan.", "Riset sederhana membantu racana mengambil keputusan berdasarkan data, bukan sekadar kebiasaan.", ["Rumuskan pertanyaan penelitian.", "Kumpulkan data dengan kuesioner.", "Sajikan temuan dan rekomendasi."], "var(--orange)"),
  sku("pandega", 5, "Kesiapsiagaan Bencana", "Mitigasi dan tanggap darurat komunitas.", "Pandega berperan dalam mitigasi bencana di lingkungan kampus dan masyarakat: pemetaan risiko, simulasi evakuasi, dan dapur umum.", ["Petakan risiko bencana sekitar.", "Ikuti simulasi evakuasi.", "Susun daftar relawan dan logistik."], "var(--violet)"),
  sku("pandega", 6, "Kemandirian dan Karier", "Merencanakan masa depan setelah racana.", "Pandega menyiapkan kemandirian ekonomi dan karier tanpa meninggalkan pengabdian kepramukaan.", ["Buat rencana karier 3 tahun.", "Kelola keuangan pribadi sederhana.", "Bangun jejaring alumni dan profesi."], "var(--lime)"),
];

export interface SkkItem extends Materi {
  category: string;
  level: "Purwa" | "Madya" | "Utama";
}

const skk = (
  id: string,
  category: string,
  title: string,
  level: SkkItem["level"],
  desc: string,
  detail: string,
  steps: string[],
  color: string,
): SkkItem => ({ id, category, title, level, desc, detail, steps, xp: 100, color });

export const SKK: SkkItem[] = [
  skk("skk-p3k", "Kesehatan", "Pertolongan Pertama", "Purwa", "Menangani luka, mimisan, dan cedera ringan.", "SKK P3K Purwa menilai kemampuan membersihkan dan membalut luka, menangani mimisan, serta mengenali keadaan yang harus segera dirujuk ke tenaga medis.", ["Siapkan kotak P3K standar.", "Balut luka ringan dengan benar.", "Tangani mimisan sesuai prosedur."], "var(--pink)"),
  skk("skk-renang", "Olahraga", "Renang", "Purwa", "Gaya bebas dan dada jarak pendek dengan aman.", "Renang Purwa menekankan keselamatan air: pemanasan, berenang gaya bebas dan dada, serta tidak berenang sendirian tanpa pengawasan.", ["Pemanasan sebelum masuk air.", "Renang gaya bebas 25 meter.", "Renang gaya dada 25 meter."], "var(--teal)"),
  skk("skk-menyanyi", "Seni", "Menyanyi", "Purwa", "Menyanyikan lagu wajib dan lagu Pramuka.", "SKK Menyanyi Purwa: menyanyikan Indonesia Raya, Hymne Pramuka, dan lagu daerah dengan nada dan tempo yang benar.", ["Nyanyikan Indonesia Raya.", "Nyanyikan Hymne Pramuka.", "Nyanyikan satu lagu daerah."], "var(--orange)"),
  skk("skk-komputer", "Teknologi", "Pengoperasian Komputer", "Madya", "Dokumen, presentasi, dan internet aman.", "SKK Komputer Madya menilai pembuatan dokumen dan presentasi, pengelolaan file, serta etika dan keamanan berinternet.", ["Buat dokumen terformat rapi.", "Buat presentasi 5 slide.", "Jelaskan cara menjaga kata sandi."], "var(--violet)"),
  skk("skk-fotografi", "Seni", "Fotografi", "Madya", "Komposisi dan dokumentasi kegiatan.", "Fotografi Madya: memahami cahaya, komposisi sepertiga, dan mendokumentasikan kegiatan Pramuka menjadi rangkaian foto bercerita.", ["Ambil foto dengan komposisi sepertiga.", "Dokumentasikan satu kegiatan.", "Susun 5 foto bercerita."], "var(--yellow)"),
  skk("skk-berkebun", "Lingkungan", "Berkebun", "Purwa", "Menanam dan merawat tanaman pangan.", "Berkebun Purwa: menyiapkan media tanam, menanam sayur cepat panen, menyiram teratur, dan mencatat pertumbuhan tanaman.", ["Siapkan media tanam.", "Tanam sayur cepat panen.", "Catat pertumbuhan selama 2 minggu."], "var(--lime)"),
  skk("skk-navigasi", "Teknik Kepramukaan", "Navigasi Darat", "Madya", "Kompas, peta, dan menentukan posisi.", "Navigasi Darat Madya menggabungkan pembacaan peta, azimut, dan resection untuk menentukan posisi di medan sebenarnya.", ["Baca simbol peta.", "Tentukan azimut dan back azimut.", "Tentukan posisi dengan resection."], "var(--teal)"),
  skk("skk-morse", "Komunikasi", "Sandi Morse dan Semaphore", "Madya", "Kirim-terima pesan sandi dengan lancar.", "SKK Komunikasi Madya menilai kecepatan dan ketepatan mengirim serta menerima pesan morse dan semaphore dalam kalimat utuh.", ["Kirim pesan morse 20 kata.", "Terima pesan semaphore 20 kata.", "Catat pesan tanpa kesalahan berarti."], "var(--yellow)"),
  skk("skk-jahit", "Keterampilan", "Menjahit", "Purwa", "Menjahit kancing dan memperbaiki seragam.", "Menjahit Purwa: memasang kancing, menjahit sobekan kecil, dan merawat seragam Pramuka agar selalu siap dipakai.", ["Pasang kancing dengan kuat.", "Jahit sobekan kecil rapi.", "Setrika dan lipat seragam."], "var(--pink)"),
  skk("skk-masak", "Keterampilan", "Memasak di Alam", "Madya", "Menu kemah bergizi dengan kompor lapangan.", "Memasak Madya menilai perencanaan menu kemah, kebersihan dapur lapangan, dan memasak nasi serta lauk untuk satu regu.", ["Susun menu kemah 2 hari.", "Masak nasi tanpa gosong.", "Jaga kebersihan dapur lapangan."], "var(--orange)"),
  skk("skk-bela-diri", "Olahraga", "Bela Diri", "Purwa", "Gerakan dasar dan sikap sportif.", "Bela Diri Purwa menekankan gerakan dasar, kuda-kuda, dan pengendalian diri. Bela diri untuk melindungi, bukan untuk berkelahi.", ["Praktikkan kuda-kuda dasar.", "Praktikkan tangkisan dasar.", "Tunjukkan sikap sportif saat latihan."], "var(--violet)"),
  skk("skk-lingkungan", "Lingkungan", "Konservasi Alam", "Utama", "Proyek pelestarian lingkungan berkelanjutan.", "Konservasi Alam Utama menuntut proyek nyata berkelanjutan: penghijauan, pengelolaan sampah, atau perlindungan sumber air bersama masyarakat.", ["Rancang proyek konservasi.", "Laksanakan bersama komunitas.", "Pantau dan laporkan hasilnya."], "var(--lime)"),
];

export interface SakuItem {
  id: string;
  category: string;
  title: string;
  code: string;
  color: string;
  summary: string;
  lines: string[];
}

export const SAKU: SakuItem[] = [
  {
    id: "saku-tri-satya", category: "Kode Kehormatan", title: "Tri Satya", code: "SATYA", color: "var(--yellow)",
    summary: "Janji Pramuka Penggalang, Penegak, dan Pandega.",
    lines: [
      "Demi kehormatanku aku berjanji akan bersungguh-sungguh:",
      "1. Menjalankan kewajibanku terhadap Tuhan dan Negara Kesatuan Republik Indonesia dan mengamalkan Pancasila.",
      "2. Menolong sesama hidup dan ikut serta membangun masyarakat.",
      "3. Menepati Dasa Darma.",
    ],
  },
  {
    id: "saku-dasa-darma", category: "Kode Kehormatan", title: "Dasa Darma", code: "DARMA", color: "var(--lime)",
    summary: "Sepuluh sikap hidup Pramuka.",
    lines: [
      "1. Takwa kepada Tuhan Yang Maha Esa.",
      "2. Cinta alam dan kasih sayang sesama manusia.",
      "3. Patriot yang sopan dan kesatria.",
      "4. Patuh dan suka bermusyawarah.",
      "5. Rela menolong dan tabah.",
      "6. Rajin, terampil, dan gembira.",
      "7. Hemat, cermat, dan bersahaja.",
      "8. Disiplin, berani, dan setia.",
      "9. Bertanggung jawab dan dapat dipercaya.",
      "10. Suci dalam pikiran, perkataan, dan perbuatan.",
    ],
  },
  {
    id: "saku-morse", category: "Sandi", title: "Tabel Morse", code: "MORSE", color: "var(--violet)",
    summary: "Titik dan garis untuk huruf A-Z dan angka.",
    lines: [
      "A .-   B -...   C -.-.   D -..   E .   F ..-.",
      "G --.   H ....   I ..   J .---   K -.-   L .-..",
      "M --   N -.   O ---   P .--.   Q --.-   R .-.",
      "S ...   T -   U ..-   V ...-   W .--   X -..-",
      "Y -.--   Z --..",
      "1 .----   2 ..---   3 ...--   4 ....-   5 .....",
      "6 -....   7 --...   8 ---..   9 ----.   0 -----",
      "SOS = ... --- ...",
    ],
  },
  {
    id: "saku-semaphore", category: "Sandi", title: "Semaphore", code: "SEMA", color: "var(--pink)",
    summary: "Posisi dua bendera mengikuti arah jam.",
    lines: [
      "Posisi bendera dibaca seperti arah jarum jam: 1 = bawah kiri, 2 = kiri, 3 = atas kiri, 4 = atas, 5 = atas kanan, 6 = kanan, 7 = bawah kanan, 8 = bawah.",
      "A 1-2, B 1-3, C 1-4, D 1-5, E 1-6, F 1-7, G 1-8.",
      "H 2-3, I 2-4, K 2-5, L 2-6, M 2-7, N 2-8.",
      "O 3-4, P 3-5, Q 3-6, R 3-7, S 3-8.",
      "T 4-5, U 4-6, V 5-7, W 6-7, X 6-8, Y 4-7, Z 7-8.",
      "Huruf J sama dengan angka, V untuk huruf sekaligus tanda huruf setelah angka.",
    ],
  },
  {
    id: "saku-simpul", category: "Teknik", title: "Simpul Dasar", code: "SIMPUL", color: "var(--teal)",
    summary: "Simpul yang wajib dikuasai tiap regu.",
    lines: [
      "Simpul mati: menyambung dua tali sama besar, tidak mudah lepas.",
      "Simpul hidup: ikatan sementara yang mudah dilepas.",
      "Simpul pangkal: mengawali ikatan pada tongkat atau tiang.",
      "Simpul jangkar: mengikat tali pada benda berbentuk cincin atau tongkat.",
      "Simpul anyam: menyambung dua tali berbeda besar.",
      "Simpul kursi: membuat lingkaran tali yang tidak menyempit, untuk pertolongan.",
    ],
  },
  {
    id: "saku-ikatan", category: "Teknik", title: "Ikatan Pioneering", code: "IKAT", color: "var(--orange)",
    summary: "Ikatan palang, silang, dan kaki tiga.",
    lines: [
      "Ikatan palang: dua tongkat bersilangan tegak lurus, untuk rangka menara dan tandu.",
      "Ikatan silang: dua tongkat menyilang seperti huruf X, untuk penguat rangka.",
      "Ikatan kaki tiga: tiga tongkat menjadi tiang penyangga, untuk tiang bendera dan gantungan panci.",
      "Selalu awali dengan simpul pangkal dan akhiri dengan simpul mati.",
      "Tarik tali sekencang mungkin, lilitan rapi tidak bertumpuk.",
    ],
  },
  {
    id: "saku-p3k-luka", category: "P3K", title: "Penanganan Luka Ringan", code: "P3K", color: "var(--pink)",
    summary: "Bersihkan, tutup, dan pantau luka.",
    lines: [
      "Cuci tangan sebelum menolong.",
      "Bersihkan luka dengan air bersih mengalir.",
      "Tekan dengan kasa steril bila berdarah, jangan angkat kasa yang sudah menempel.",
      "Tutup dengan kasa dan plester atau perban.",
      "Segera ke tenaga medis bila luka dalam, perdarahan tidak berhenti, atau ada tanda infeksi.",
    ],
  },
  {
    id: "saku-p3k-cedera", category: "P3K", title: "Cedera dan Pingsan", code: "CEDERA", color: "var(--violet)",
    summary: "Keseleo, mimisan, dan teman pingsan.",
    lines: [
      "Keseleo: istirahatkan, kompres dingin, balut tekan ringan, tinggikan bagian yang cedera.",
      "Mimisan: duduk condong ke depan, jepit hidung 10 menit, jangan mendongak.",
      "Pingsan: baringkan, longgarkan pakaian, tinggikan kaki, beri udara segar.",
      "Jangan memberi minum kepada orang yang tidak sadar.",
      "Panggil pembina atau tenaga medis untuk cedera serius.",
    ],
  },
  {
    id: "saku-bivak", category: "Survival", title: "Membuat Bivak", code: "BIVAK", color: "var(--lime)",
    summary: "Tempat berlindung darurat dari ponco.",
    lines: [
      "Pilih tempat kering, rata, dan aman dari aliran air.",
      "Bentang ponco miring menghadap menjauhi arah angin.",
      "Ikat sudut ponco ke pohon atau pasak dengan tali prusik.",
      "Alasi tanah dengan daun kering atau matras agar tidak lembap.",
      "Jangan membuat bivak di bawah pohon mati atau tebing rapuh.",
    ],
  },
  {
    id: "saku-api", category: "Survival", title: "Api Unggun Aman", code: "API", color: "var(--orange)",
    summary: "Menyalakan dan memadamkan api dengan aman.",
    lines: [
      "Buat lingkaran batu dan bersihkan daun kering di sekitarnya.",
      "Susun kayu kecil kering sebagai pemantik, lalu kayu yang lebih besar.",
      "Jaga jarak tenda dan bahan mudah terbakar dari api.",
      "Siapkan air atau pasir di dekat api unggun.",
      "Padamkan sampai benar-benar dingin sebelum ditinggal.",
    ],
  },
  {
    id: "saku-kompas", category: "Navigasi", title: "Kompas dan Azimut", code: "KOMPAS", color: "var(--teal)",
    summary: "Menentukan arah perjalanan.",
    lines: [
      "Jarum merah selalu menunjuk utara magnetis.",
      "Azimut diukur searah jarum jam dari utara: timur 90, selatan 180, barat 270 derajat.",
      "Back azimut = azimut ditambah atau dikurang 180 derajat.",
      "Jauhkan kompas dari besi dan magnet saat membaca arah.",
      "Tandai titik awal sebelum berjalan mengikuti azimut.",
    ],
  },
  {
    id: "saku-checklist-kemah", category: "Perlengkapan", title: "Checklist Kemah", code: "KEMAH", color: "var(--yellow)",
    summary: "Perlengkapan pribadi dan regu untuk berkemah.",
    lines: [
      "Pribadi: seragam, pakaian ganti, jaket, jas hujan, senter, alat makan, alat mandi, obat pribadi.",
      "Regu: tenda, tali pramuka, tongkat, kompas, kotak P3K, kompor dan bahan bakar, alat masak.",
      "Dokumen: surat izin orang tua, daftar peserta, nomor darurat pembina.",
      "Periksa cuaca dan kondisi lokasi sebelum berangkat.",
      "Bawa kantong sampah: tinggalkan lokasi lebih bersih dari semula.",
    ],
  },
];

export interface Article {
  slug: string;
  title: string;
  category: string;
  minutes: number;
  xp: number;
  color: string;
  mark: string;
  tag: string;
  tagLabel: string;
  excerpt: string;
  body: string[];
}

export const ARTICLES: Article[] = [
  {
    slug: "sejarah-pramuka-dunia", title: "Sejarah Pramuka Dunia", category: "Sejarah", minutes: 6, xp: 10,
    color: "var(--violet)", mark: "SEJARAH", tag: "tag-new", tagLabel: "BARU",
    excerpt: "Perjalanan Gerakan Pramuka dari Baden-Powell hingga berkembang di Indonesia.",
    body: [
      "Gerakan Pramuka bermula dari pengalaman Lord Robert Baden-Powell, seorang perwira Inggris yang melihat anak muda mampu belajar keterampilan hidup di alam terbuka. Pada tahun 1907 ia mengadakan perkemahan percobaan di Pulau Brownsea bersama 20 anak dari berbagai latar belakang.",
      "Setahun kemudian terbit buku Scouting for Boys yang menyebar ke seluruh dunia. Anak-anak membentuk regu-regu sendiri, belajar tali-temali, membaca tanda alam, dan menolong sesama. Metode belajar sambil melakukan inilah yang membuat Pramuka bertahan lebih dari satu abad.",
      "Di Indonesia, kepanduan tumbuh sejak masa penjajahan dengan berbagai organisasi. Setelah kemerdekaan, seluruh organisasi kepanduan dilebur menjadi Gerakan Pramuka yang diresmikan pada 14 Agustus 1961, yang kini diperingati sebagai Hari Pramuka.",
      "Lambang tunas kelapa dipilih karena kelapa adalah tanaman serbaguna yang dapat tumbuh di mana saja. Harapannya, setiap Pramuka menjadi pribadi yang berguna bagi masyarakat di mana pun ia berada.",
    ],
  },
  {
    slug: "cara-membaca-morse", title: "Cara Membaca Sandi Morse", category: "Morse", minutes: 5, xp: 10,
    color: "var(--yellow)", mark: "MORSE", tag: "tag-hot", tagLabel: "POPULER",
    excerpt: "Panduan lengkap morse untuk Penggalang dan Penegak, dari titik-garis sampai menerima pesan.",
    body: [
      "Sandi morse mewakili huruf dengan kombinasi titik dan garis. Titik dibunyikan pendek, garis tiga kali lebih panjang. Jeda antar huruf sama dengan satu garis, jeda antar kata lebih panjang lagi.",
      "Cara tercepat menghafal adalah berkelompok: mulai dari huruf satu isyarat E dan T, lalu I, A, N, M, kemudian kelompok berikutnya. Latih telinga menerima bunyi, bukan menghafal gambar titik-garis.",
      "Di lapangan, morse dikirim dengan peluit, senter, atau bendera. Sinyal darurat SOS adalah tiga titik, tiga garis, tiga titik: ... --- ...",
      "Latihan berpasangan di regu: satu mengirim kata benda di sekitar, satu menerima dan menulis. Naikkan kecepatan sedikit demi sedikit sampai pesan utuh diterima tanpa salah.",
    ],
  },
  {
    slug: "tali-temali-untuk-pemula", title: "Tali-Temali untuk Pemula", category: "Teknik", minutes: 5, xp: 10,
    color: "var(--teal)", mark: "TALI", tag: "tag-new", tagLabel: "DASAR",
    excerpt: "Empat simpul pertama yang wajib dikuasai sebelum pioneering.",
    body: [
      "Tali-temali adalah keterampilan paling khas Pramuka. Mulailah dari empat simpul: simpul mati untuk menyambung tali, simpul hidup yang mudah dilepas, simpul pangkal untuk mengawali ikatan, dan simpul jangkar untuk mengikat pada tongkat.",
      "Kunci simpul yang baik adalah rapi dan kencang. Lilitan yang bertumpuk membuat ikatan mudah bergeser saat menahan beban.",
      "Setelah simpul dasar lancar, naik ke ikatan palang dan kaki tiga. Dua ikatan ini cukup untuk membuat tiang bendera, tandu darurat, dan menara pandang sederhana.",
      "Rawat tali regu: gulung setelah dipakai, jangan biarkan basah berhari-hari, dan periksa bagian yang mulai berserabut sebelum dipakai menahan beban.",
    ],
  },
  {
    slug: "p3k-dasar-di-perkemahan", title: "P3K Dasar di Perkemahan", category: "P3K", minutes: 6, xp: 10,
    color: "var(--pink)", mark: "P3K", tag: "tag-hot", tagLabel: "PENTING",
    excerpt: "Luka ringan, keseleo, mimisan, dan kapan harus segera mencari bantuan medis.",
    body: [
      "Kotak P3K regu minimal berisi kasa steril, perban, plester, cairan antiseptik, gunting, pinset, sarung tangan, dan obat pribadi peserta yang dititipkan ke pembina.",
      "Luka ringan dibersihkan dengan air bersih mengalir, lalu ditutup kasa steril. Bila berdarah, tekan dengan kasa dan jangan mengangkat kasa yang sudah menempel, tambahkan kasa baru di atasnya.",
      "Keseleo ditangani dengan istirahat, kompres dingin, balutan tekan ringan, dan meninggikan bagian yang cedera. Mimisan ditangani dengan duduk condong ke depan sambil menjepit hidung selama sepuluh menit.",
      "Segera cari bantuan medis bila perdarahan tidak berhenti, luka dalam atau kotor, ada dugaan patah tulang, sesak napas, atau teman tidak sadarkan diri. P3K adalah pertolongan pertama, bukan pengganti tenaga medis.",
    ],
  },
  {
    slug: "membaca-kompas-dan-peta", title: "Membaca Kompas dan Peta", category: "Navigasi", minutes: 6, xp: 10,
    color: "var(--lime)", mark: "PETA", tag: "tag-new", tagLabel: "NAVIGASI",
    excerpt: "Azimut, back azimut, dan menentukan posisi dengan tanda medan.",
    body: [
      "Kompas bekerja karena jarum magnetnya selalu menunjuk utara. Dari utara, arah diukur searah jarum jam: timur 90 derajat, selatan 180 derajat, barat 270 derajat. Angka inilah yang disebut azimut.",
      "Untuk kembali ke titik awal, gunakan back azimut: azimut pergi ditambah 180 derajat bila hasilnya kurang dari 360, atau dikurang 180 bila lebih.",
      "Di peta, perhatikan skala dan simbol: garis kontur rapat berarti lereng curam, garis biru berarti sungai. Cocokkan tanda medan di peta dengan yang terlihat di lapangan.",
      "Latihan sederhana: tandai titik awal, berjalan mengikuti azimut sejauh 50 langkah, lalu kembali dengan back azimut. Regu yang kompak akan tiba tepat di titik semula.",
    ],
  },
  {
    slug: "survival-dasar-di-alam", title: "Survival Dasar di Alam", category: "Survival", minutes: 7, xp: 10,
    color: "var(--orange)", mark: "SURVIVAL", tag: "tag-limited", tagLabel: "ALAM",
    excerpt: "Prioritas bertahan hidup: keselamatan, tempat berlindung, air, dan sinyal.",
    body: [
      "Prinsip pertama survival adalah berhenti dan berpikir. Panik membuat orang berjalan tanpa arah dan makin jauh dari jalur. Duduk, tenangkan diri, nilai keadaan, baru bertindak.",
      "Prioritas berikutnya adalah tempat berlindung dari hujan dan dingin, lalu air minum. Manusia dapat bertahan berminggu-minggu tanpa makanan, tetapi hanya beberapa hari tanpa air.",
      "Buat sinyal yang mudah terlihat: asap api di siang hari, cahaya senter di malam hari, atau tiga bunyi peluit berurutan sebagai tanda darurat.",
      "Pencegahan selalu lebih baik: beri tahu pembina rute perjalanan, bawa perlengkapan standar, periksa cuaca, dan jangan memisahkan diri dari regu.",
    ],
  },
  {
    slug: "memimpin-regu-yang-kompak", title: "Memimpin Regu yang Kompak", category: "Kepemimpinan", minutes: 5, xp: 10,
    color: "var(--violet)", mark: "REGU", tag: "tag-new", tagLabel: "PEMIMPIN",
    excerpt: "Musyawarah, pembagian tugas, dan cara menyelesaikan beda pendapat di regu.",
    body: [
      "Regu yang kompak bukan regu yang pemimpinnya paling keras, melainkan yang semua anggotanya merasa dilibatkan. Musyawarah regu adalah tempat membagi tugas dan mengambil keputusan bersama.",
      "Bagi tugas piket secara bergilir dan adil: memasak, mengambil air, menjaga tenda, dan membersihkan area. Catat jadwalnya agar tidak ada yang merasa dibebani sendiri.",
      "Beda pendapat itu wajar. Dengarkan dulu, cari titik tengah, dan bila harus memilih, utamakan keselamatan dan kepentingan bersama di atas keinginan pribadi.",
      "Akhiri kegiatan dengan evaluasi singkat: apa yang berjalan baik, apa yang perlu diperbaiki, dan siapa yang patut diapresiasi. Regu yang rajin mengevaluasi akan cepat dewasa.",
    ],
  },
  {
    slug: "mengenal-dasa-darma", title: "Mengenal Dasa Darma", category: "Kode Kehormatan", minutes: 5, xp: 10,
    color: "var(--yellow)", mark: "DARMA", tag: "tag-hot", tagLabel: "WAJIB",
    excerpt: "Sepuluh sikap hidup Pramuka dan contoh penerapannya sehari-hari.",
    body: [
      "Dasa Darma adalah sepuluh sikap yang menjadi pedoman hidup Pramuka, dari takwa kepada Tuhan Yang Maha Esa sampai suci dalam pikiran, perkataan, dan perbuatan.",
      "Darma kedua, cinta alam dan kasih sayang sesama manusia, terlihat dari kebiasaan sederhana: tidak membuang sampah sembarangan dan menolong teman yang kesulitan.",
      "Darma kedelapan, disiplin, berani, dan setia, dilatih lewat ketepatan waktu latihan dan keberanian mengakui kesalahan.",
      "Menghafal Dasa Darma itu mudah, menghidupinya yang perlu latihan. Pilih satu darma tiap minggu dan praktikkan dengan sadar, lalu ceritakan hasilnya di musyawarah regu.",
    ],
  },
];

export interface QuizQuestion {
  id: string;
  category: string;
  question: string;
  options: string[];
  answer: number;
  explain: string;
}

export const QUIZ: QuizQuestion[] = [
  { id: "q1", category: "Sejarah", question: "Siapa pendiri Gerakan Pramuka dunia?", options: ["Lord Robert Baden-Powell", "Sri Sultan Hamengkubuwono IX", "Ki Hajar Dewantara", "Lord Kitchener"], answer: 0, explain: "Baden-Powell mengadakan perkemahan percobaan di Pulau Brownsea pada 1907." },
  { id: "q2", category: "Sejarah", question: "Hari Pramuka diperingati setiap tanggal?", options: ["10 November", "14 Agustus", "17 Agustus", "2 Mei"], answer: 1, explain: "Gerakan Pramuka diresmikan pada 14 Agustus 1961." },
  { id: "q3", category: "Kode Kehormatan", question: "Lambang Gerakan Pramuka adalah?", options: ["Bintang", "Tunas kelapa", "Burung garuda", "Padi dan kapas"], answer: 1, explain: "Tunas kelapa melambangkan Pramuka yang berguna dan dapat tumbuh di mana saja." },
  { id: "q4", category: "Kode Kehormatan", question: "Darma pertama Dasa Darma adalah?", options: ["Cinta alam dan kasih sayang sesama manusia", "Disiplin, berani, dan setia", "Takwa kepada Tuhan Yang Maha Esa", "Rela menolong dan tabah"], answer: 2, explain: "Darma pertama: Takwa kepada Tuhan Yang Maha Esa." },
  { id: "q5", category: "Sandi", question: "Sandi morse untuk huruf A adalah?", options: ["-.", ".-", "...", "--"], answer: 1, explain: "A = titik garis (.-)." },
  { id: "q6", category: "Sandi", question: "Sinyal darurat SOS dalam morse adalah?", options: ["... --- ...", "--- ... ---", "..--..", "-.-."], answer: 0, explain: "SOS = tiga titik, tiga garis, tiga titik." },
  { id: "q7", category: "Teknik", question: "Simpul untuk menyambung dua tali yang sama besar adalah?", options: ["Simpul hidup", "Simpul pangkal", "Simpul mati", "Simpul kursi"], answer: 2, explain: "Simpul mati menyambung dua tali sama besar dan tidak mudah lepas." },
  { id: "q8", category: "Teknik", question: "Ikatan untuk dua tongkat bersilangan tegak lurus disebut?", options: ["Ikatan silang", "Ikatan palang", "Ikatan kaki tiga", "Ikatan pangkal"], answer: 1, explain: "Ikatan palang dipakai pada dua tongkat yang bersilangan tegak lurus." },
  { id: "q9", category: "P3K", question: "Langkah pertama menangani luka berdarah adalah?", options: ["Diberi minyak", "Ditekan dengan kasa steril", "Dibiarkan terbuka", "Dibalut kain kotor"], answer: 1, explain: "Tekan luka dengan kasa steril untuk menghentikan perdarahan." },
  { id: "q10", category: "P3K", question: "Posisi yang benar saat mimisan adalah?", options: ["Mendongak ke atas", "Berbaring telentang", "Duduk condong ke depan", "Menunduk sampai ke lantai"], answer: 2, explain: "Duduk condong ke depan dan jepit hidung selama 10 menit." },
  { id: "q11", category: "Navigasi", question: "Azimut arah timur adalah?", options: ["0 derajat", "90 derajat", "180 derajat", "270 derajat"], answer: 1, explain: "Timur berada pada azimut 90 derajat dari utara." },
  { id: "q12", category: "Navigasi", question: "Back azimut dari azimut 60 derajat adalah?", options: ["120 derajat", "180 derajat", "240 derajat", "300 derajat"], answer: 2, explain: "60 + 180 = 240 derajat." },
  { id: "q13", category: "Survival", question: "Prioritas pertama saat tersesat di alam adalah?", options: ["Berlari mencari jalan", "Berhenti, tenang, dan menilai keadaan", "Berteriak terus-menerus", "Memanjat pohon tertinggi"], answer: 1, explain: "Berhenti dan berpikir mencegah kita makin jauh dari jalur." },
  { id: "q14", category: "Kode Kehormatan", question: "Tri Satya bait kedua berbunyi tentang?", options: ["Menepati Dasa Darma", "Menolong sesama hidup dan ikut serta membangun masyarakat", "Menjalankan kewajiban kepada Tuhan", "Berbakti kepada ayah dan ibu"], answer: 1, explain: "Bait kedua Tri Satya tentang menolong sesama dan membangun masyarakat." },
  { id: "q15", category: "Teknik", question: "Bivak adalah?", options: ["Menara pandang", "Tempat berlindung sementara", "Jembatan darurat", "Tandu pertolongan"], answer: 1, explain: "Bivak adalah tempat berlindung sementara, misalnya dari ponco." },
];

export interface QuestDef {
  id: string;
  type: "daily" | "weekly";
  title: string;
  desc: string;
  actionKey: string;
  target: number;
  xp: number;
  color: string;
  href: string;
}

export const QUESTS: QuestDef[] = [
  { id: "quest-daily-artikel", type: "daily", title: "Baca 1 artikel", desc: "Selesaikan membaca satu artikel hari ini.", actionKey: "read_article", target: 1, xp: 10, color: "var(--lime)", href: "/artikel" },
  { id: "quest-daily-sku", type: "daily", title: "Selesaikan 1 SKU", desc: "Tandai satu materi SKU selesai hari ini.", actionKey: "complete_sku", target: 1, xp: 20, color: "var(--yellow)", href: "/sku" },
  { id: "quest-daily-quiz", type: "daily", title: "Jawab 5 soal quiz", desc: "Jawab lima soal quiz, benar atau salah tetap dihitung.", actionKey: "answer_quiz", target: 5, xp: 30, color: "var(--pink)", href: "/quiz" },
  { id: "quest-daily-saku", type: "daily", title: "Buka 1 referensi Saku", desc: "Pelajari satu referensi cepat di Saku Pramuka.", actionKey: "open_saku", target: 1, xp: 15, color: "var(--teal)", href: "/saku" },
  { id: "quest-weekly-artikel", type: "weekly", title: "Baca 5 artikel", desc: "Selesaikan membaca lima artikel minggu ini.", actionKey: "read_article", target: 5, xp: 100, color: "var(--violet)", href: "/artikel" },
  { id: "quest-weekly-materi", type: "weekly", title: "Selesaikan 3 materi", desc: "SKU dan SKK yang selesai minggu ini dihitung bersama.", actionKey: "complete_material", target: 3, xp: 100, color: "var(--orange)", href: "/sku" },
  { id: "quest-weekly-quiz", type: "weekly", title: "Ikuti 2 sesi quiz", desc: "Selesaikan dua sesi quiz minggu ini.", actionKey: "finish_quiz", target: 2, xp: 80, color: "var(--lime)", href: "/quiz" },
];

export interface AchievementDef {
  id: string;
  mark: string;
  name: string;
  rarity: "common" | "uncommon" | "rare" | "epic" | "legendary";
  desc: string;
  metric: string;
  target: number;
  color: string;
}

export const ACHIEVEMENTS: AchievementDef[] = [
  { id: "ach-first-step", mark: "01", name: "Langkah Pertama", rarity: "common", desc: "Selesaikan materi pertamamu.", metric: "material", target: 1, color: "var(--paper)" },
  { id: "ach-sku-starter", mark: "SS", name: "SKU Starter", rarity: "uncommon", desc: "Selesaikan 5 SKU.", metric: "sku", target: 5, color: "var(--lime)" },
  { id: "ach-sku-master", mark: "SM", name: "SKU Master", rarity: "legendary", desc: "Selesaikan 15 SKU.", metric: "sku", target: 15, color: "var(--yellow)" },
  { id: "ach-skk-explorer", mark: "SK", name: "Penjelajah SKK", rarity: "rare", desc: "Selesaikan 3 SKK.", metric: "skk", target: 3, color: "var(--teal)" },
  { id: "ach-bookworm", mark: "BW", name: "Bookworm", rarity: "uncommon", desc: "Baca 5 artikel.", metric: "article", target: 5, color: "var(--lime)" },
  { id: "ach-reader", mark: "RD", name: "Pembaca Tuntas", rarity: "epic", desc: "Baca seluruh artikel yang tersedia.", metric: "article", target: ARTICLES.length, color: "var(--violet)" },
  { id: "ach-quiz", mark: "QZ", name: "Ahli Quiz", rarity: "rare", desc: "Jawab 25 soal quiz.", metric: "quizAnswered", target: 25, color: "var(--pink)" },
  { id: "ach-perfect", mark: "100", name: "Sempurna", rarity: "epic", desc: "Selesaikan satu sesi quiz tanpa salah.", metric: "quizPerfect", target: 1, color: "var(--violet)" },
  { id: "ach-streak-3", mark: "3D", name: "3 Hari Beruntun", rarity: "uncommon", desc: "Belajar 3 hari berturut-turut.", metric: "streak", target: 3, color: "var(--orange)" },
  { id: "ach-streak-7", mark: "7D", name: "7 Day Streak", rarity: "rare", desc: "Belajar 7 hari berturut-turut.", metric: "streak", target: 7, color: "var(--orange)" },
  { id: "ach-quest", mark: "QS", name: "Pemburu Quest", rarity: "rare", desc: "Klaim 10 quest.", metric: "questClaimed", target: 10, color: "var(--teal)" },
  { id: "ach-xp-1000", mark: "1K", name: "Seribu XP", rarity: "epic", desc: "Kumpulkan 1.000 XP.", metric: "xp", target: 1000, color: "var(--yellow)" },
];

export const LEVELS = [
  { level: 1, name: "Pemula", minXp: 0 },
  { level: 2, name: "Penjelajah", minXp: 200 },
  { level: 3, name: "Pengembara", minXp: 500 },
  { level: 4, name: "Petualang", minXp: 1000 },
  { level: 5, name: "Pramuka Terampil", minXp: 1800 },
  { level: 6, name: "Pramuka Tangguh", minXp: 3000 },
  { level: 7, name: "Pramuka Ahli", minXp: 5000 },
  { level: 8, name: "Pemimpin Muda", minXp: 7500 },
  { level: 9, name: "Sang Penjelajah", minXp: 11000 },
  { level: 10, name: "Master Kepramukaan", minXp: 16000 },
];
