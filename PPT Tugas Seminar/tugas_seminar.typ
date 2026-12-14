#import "@preview/touying:0.6.1": *
#import "university.typ" : *
#import "@preview/theorion:0.4.0": *
#import "@preview/cetz:0.5.0"
#import cosmos.fancy: *
#show: show-theorion
#set page(fill: rgb("F8F8E1"))

#set-theorion-numbering("1")

#let pink = rgb("#fc5b99")
#let blue = rgb("#06a0cf")

#show: university-theme.with(
  aspect-ratio: "16-9",
  header: [#h(1em) #utils.display-current-heading()],
  // config-common(show-notes-on-second-screen: right),  // tampilkan catatan pembicara
  config-common(frozen-counters: (theorem-counter,)),
  footer-a: [Faris Hafizhan Hakim],
  config-info(
    short-title: [Teorema Cayley dalam HoTT],
    title: [Teorema Cayley dalam \ Teori Tipe Homotopi],
    subtitle: [Tugas Akhir I],
    author: [Faris Hafizhan Hakim \ 10123047],
    date: [],
    institution: [
      Pembimbing: Rizal Afgani \
      Program Studi Matematika, Institut Teknologi Bandung
    ],
  ),
  config-page(
    header-ascent: 0em,
    margin: (top: 4em, bottom: 1.25em, x: 2em)
  ),
  config-colors(
      primary: pink,
      secondary: rgb("#FFC1DA"),
      tertiary: blue,
      neutral-lightest: rgb("#ffff00"),
      neutral-darkest: rgb("#000000"),
    ),
)

#set text(font: "Libertinus Serif", size: 20pt)
#set par(justify: true)
#set cite(style: "alphanumeric")

#set-primary-border-color(blue)
#set-primary-body-color(blue.transparentize(90%))
#set-secondary-border-color(pink)
#set-secondary-body-color(pink.transparentize(90%))
#set-tertiary-border-color(blue)
#set-tertiary-body-color(blue.transparentize(90%))
#set-primary-symbol[#sym.suit.diamond.filled]

// kotak sorotan untuk pesan utama tiap slide
#let takeaway(body) = align(center, block(
  fill: pink.transparentize(85%),
  stroke: (left: 3pt + pink),
  inset: (x: 1em, y: 0.6em),
  radius: 2pt,
  body,
))

// kotak berjudul tanpa penomoran
#let card(title, body, color: blue) = block(
  width: 100%,
  fill: color.transparentize(90%),
  stroke: 1pt + color,
  radius: 3pt,
  inset: 0.8em,
  [#text(fill: color, weight: "bold", title) \ #body],
)

#let sh = math.op("sh")
#let Set = math.text("Set")
#let Fin = math.op("Fin")

#title-slide()

#speaker-note[
  Assalamualaikum. Saya Faris Hafizhan Hakim, NIM 10123047, dengan dosen pembimbing Bapak Rizal Afgani. Topik tugas akhir saya adalah teorema Cayley dalam teori tipe homotopi.
]

== Grup adalah simetri

#grid(
  columns: (1.4fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    *Definisi klasik.* Grup adalah himpunan $G$ dengan operasi biner yang asosiatif, memiliki identitas dan invers.

    #v(0.5em)

    *Contoh.* Simetri segitiga sama sisi membentuk grup $S_3$ dengan 6 unsur: 3 rotasi dan 3 refleksi.
  ],
  align(center, cetz.canvas(length: 1.3cm, {
    import cetz.draw: *
    let (a, b, c) = ((0, 0), (4, 0), (2, 3.46))
    line(a, b, c, close: true, fill: rgb("#FFC1DA"), stroke: 2pt + pink)
    line(c, (2, 0), stroke: (paint: blue, dash: "dashed", thickness: 1.5pt))
    content(a, anchor: "north-east", padding: 0.15, [1])
    content(b, anchor: "north-west", padding: 0.15, [2])
    content(c, anchor: "south", padding: 0.15, [3])
    arc((2.7, 1.15), start: 0deg, stop: 180deg, radius: 0.7, mark: (end: ">"), stroke: 1.5pt + blue)
  })),
)

// #v(1fr)

#takeaway[Definisi abstrak *melupakan objeknya*: yang tersisa hanya himpunan dan operasi.]

#speaker-note[
  Grup adalah salah satu topik paling mendasar yang kita pelajari di sarjana. Secara klasik, grup adalah himpunan dengan operasi. Gagasan di baliknya adalah simetri: misalnya simetri segitiga membentuk grup dengan enam unsur. Namun, definisi abstraknya melupakan segitiganya. Yang tersisa hanyalah himpunan dan operasinya.
]

== Fondasi: himpunan atau tipe?

#grid(
  columns: (1fr, 1fr),
  gutter: 1.5em,
  [
    *Teori Himpunan (ZFC)*
    - Semua objek adalah himpunan
    - $2 := {emptyset, {emptyset}}$, sehingga $1 in 2$ benar
    - "$5 in pi$?" adalah pertanyaan yang sah
    - ZFC berdiri di atas logika orde pertama
    - Kesamaan berada di lingkup logika orde pertama
  ],
  [
    *Teori Tipe Intuisionistik* @martin-lof_intuitionistic_1984
    - Setiap suku memiliki tipe: $3 : NN$
    - "$5 : pi$" tidak dapat ditulis
    - Proposisi adalah tipe, bukti adalah suku
    - Teori Tipe berdiri sendiri sebagai sistem logika
    - Kesamaan merupakan sebuah tipe
  ],
)

// #v(1fr)

#takeaway[Dalam teori tipe, *bukti adalah objek matematika*, termasuk bukti kesamaan.]

#speaker-note[
  Matematika klasik berdiri di atas teori himpunan ZFC, di mana semua objek adalah himpunan. Akibatnya, pertanyaan aneh seperti apakah lima anggota pi menjadi sah. Teori tipe, yang dimulai oleh Russell dan dikembangkan oleh Martin-Löf, memberi setiap objek sebuah tipe. Di sana pernyataan juga merupakan tipe, dan bukti merupakan objek yang dapat dipelajari.
]

== Teori Tipe Homotopi (HoTT)

#grid(
  columns: (1.5fr, 1fr),
  gutter: 1em,
  align: horizon,
  [
    Bukti kesamaan $p : a = b$ tidak harus tunggal @hofmann_groupoid_1998. Interpretasinya @awodey_homotopy_2009:

    #align(center, table(
      columns: 2,
      stroke: none,
      inset: (x: 0.8em, y: 0.3em),
      table.hline(stroke: 1pt + blue),
      [tipe $A$], [ruang],
      [suku $a : A$], [titik],
      [$p : a = b$], [lintasan],
      table.hline(stroke: 1pt + blue),
    ))
  ],
  align(center, cetz.canvas({
    import cetz.draw: *
    circle((0, 0), radius: 1.3, stroke: 2pt + pink)
    circle((1.3, 0), radius: 0.09, fill: black)
    content((1.3, 0), anchor: "east", padding: 0.2, [base])
    arc((1.75, 0), start: 0deg, stop: 350deg, radius: 1.75, mark: (end: ">"), stroke: (paint: blue, dash: "dashed", thickness: 1.5pt))
    content((0, -2.4), [$"loop" eq.not "refl"$])
  })),
)

// #v(1fr)

#card([Aksioma univalence @voevodsky_univalent_2010], color: pink)[
  $ (A = B) tilde.eq (A tilde.eq B) $
  Akibatnya, grup-grup yang isomorfik *benar-benar sama*.
]

#speaker-note[
  Hofmann dan Streicher menunjukkan bahwa bukti kesamaan tidak harus tunggal. Awodey dan Warren kemudian menafsirkannya secara homotopi: tipe adalah ruang, suku adalah titik, dan bukti kesamaan adalah lintasan. Contohnya lingkaran, yang memiliki lintasan "loop" yang berbeda dari lintasan trivial. Voevodsky menambahkan aksioma univalence: kesamaan tipe setara dengan ekuivalensi. Akibatnya, grup yang isomorfik benar-benar sama, bukan sekadar penyalahgunaan notasi.
]

== Grup dalam HoTT @bezem_symmetry_2026

#text(size: 18pt, align(center, table(
  columns: (auto, 1fr, 1fr),
  stroke: none,
  inset: (x: 0.6em, y: 0.45em),
  align: left + horizon,
  table.hline(stroke: 1pt + blue),
  table.header([], [*Klasik*], [*HoTT*]),
  table.hline(stroke: 0.5pt + blue),
  [Grup], [himpunan + operasi], [tipe berpangkal terhubung $B G$],
  [Unsur], [$g in G$], [lintasan $sh = sh$],
  [Contoh], [grup permutasi $Sigma_n$], [$B Sigma_n$ = tipe himpunan berunsur $n$],
  [Homomorfisme], [fungsi pengawet operasi], [fungsi berpangkal $B G scripts(->)_* B H$],
  [Aksi grup], [$G times X -> X$ + 2 aksioma], [fungsi $B G -> Set$],
  table.hline(stroke: 1pt + blue),
)))

// #v(1fr)

// #takeaway[Grup adalah *simetri dari suatu objek*, dan objeknya tidak dilupakan.]

#speaker-note[
  Buku Symmetry karya Bezem dan kawan-kawan mengembangkan teori grup dengan cara ini. Grup adalah tipe berpangkal yang terhubung, dan unsurnya adalah lintasan dari titik pangkal ke dirinya sendiri. Misalnya, grup permutasi berasal dari tipe semua himpunan berunsur n, sehingga permutasi benar-benar simetri dari suatu himpunan. Homomorfisme dan aksi grup menjadi fungsi biasa, dan aksioma-aksiomanya diperoleh secara otomatis.
]

== Teorema Cayley

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  card([Klasik])[
    Setiap grup $G$ isomorfik dengan subgrup dari $"Sym"(G)$, melalui
    $ g |-> (h |-> g h). $
  ],
  card([HoTT @bezem_symmetry_2026], color: pink)[
    Representasi reguler
    $ rho_G : "Hom"(G, Sigma_(U G)) $
    merupakan monomorfisme.
  ],
)

// #v(1fr)

#takeaway["Setiap simetri adalah simetri dalam $Set$."]

#speaker-note[
  Target tugas akhir ini adalah teorema Cayley. Secara klasik, setiap grup merupakan subgrup dari suatu grup permutasi. Dalam buku Symmetry, teorema ini menyatakan bahwa representasi reguler merupakan monomorfisme, atau secara singkat: setiap simetri adalah simetri dalam Set.
]

== Masalah dan Pertanyaan Penelitian

*Masalah.* Bagaimana teori grup pada level sarjana dirumuskan ulang dalam HoTT, ketika grup dipandang sebagai simetri suatu objek?

#v(0.5em)

*Pertanyaan penelitian*
+ Bagaimana grup, homomorfisme, aksi grup, dan subgrup didefinisikan dalam HoTT, dan apa hubungannya dengan definisi klasik?
+ Bagaimana teorema Cayley dirumuskan dan dibuktikan dalam HoTT?
+ Bagian mana dari argumen klasik yang tetap, menjadi lebih sederhana, atau harus disusun ulang tanpa _excluded middle_ dan aksioma pilihan?

#speaker-note[
  Jadi, masalah yang dikaji adalah bagaimana teori grup sarjana dirumuskan ulang dalam HoTT. Ada tiga pertanyaan: bagaimana konsep-konsep dasarnya didefinisikan, bagaimana teorema Cayley dibuktikan, dan bagian mana dari argumen klasik yang berubah.
]

== Tujuan dan Lingkup Permasalahan

#grid(
  columns: (1fr, 1fr),
  gutter: 1.5em,
  [
    *Tujuan*
    + Menyajikan dasar teori tipe dan HoTT yang diperlukan.
    + Membuktikan teorema Cayley dalam HoTT secara lengkap.
    + Membandingkan setiap konsep dengan padanan klasiknya.
    + Membuat formalisasi bukti dari Teorema Cayley dalam Agda.
  ],
  [
    *Lingkup Permasalahan*
    - Teori Tipe Intuisionistik
    - Teori Tipe Homotopi
    - Teori Grup dasar dalam HoTT
  ],
)

#speaker-note[
  Tujuannya ada tiga: menyajikan dasar teori tipe dan HoTT, membuktikan teorema Cayley secara lengkap, dan membandingkannya dengan versi klasik. Lingkupnya mengikuti buku Symmetry sampai teorema Cayley, hanya untuk grup biasa, dan tanpa excluded middle maupun aksioma pilihan.
]

== Metode

+ *Studi literatur*: Rijke @rijke_introduction_2025, _HoTT Book_ @the_univalent_foundations_program_homotopy_2013, dan _Symmetry_ @bezem_symmetry_2026
+ *Rekonstruksi bukti*: menyusun peta ketergantungan lemma, lalu membuktikan setiap lemma dari dasar hingga teorema Cayley secara lengkap.
+ *Perbandingan*: untuk setiap konsep, membandingkan versi klasik dan HoTT dari sisi perumusan dan logika.
+ *Formalisasi*: memformalisasikan bukti teorema Cayley dalam Agda.

#speaker-note[
  Metodenya adalah studi literatur dari buku Rijke, HoTT Book, dan Symmetry. Kemudian saya menyusun peta ketergantungan lemma dan membuktikan setiap lemma dari dasar sampai teorema Cayley. Terakhir, setiap konsep dibandingkan dengan versi klasiknya.
]

== Sistematika Tugas Akhir

#text(size: 19pt, table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 0.6em, y: 0.5em),
  [*Bab I*], [*Pendahuluan*: latar belakang, rumusan masalah, tujuan, metode],
  [*Bab II*], [*Teori Tipe Intuisionistik*: _judgement_, tipe $Pi$ dan $Sigma$, tipe induktif, tipe identitas],
  [*Bab III*], [*Teori Tipe Homotopi*: univalence, proposisi, himpunan, tipe berpangkal],
  [*Bab IV*], [*Teori Grup dalam HoTT*: grup, homomorfisme, aksi grup, subgrup, teorema Cayley],
  [*Bab V*], [*Simpulan dan Saran*],
))

#speaker-note[
  Tugas akhir ini terdiri atas lima bab: pendahuluan, teori tipe intuisionistik, teori tipe homotopi, teori grup dalam HoTT hingga teorema Cayley, dan simpulan.
]

== Referensi

#text(size: 20pt, bibliography("bib.bib", title: none, style: "alphanumeric-sorted.csl"))

#speaker-note[
  Berikut referensi utama yang digunakan.
]

// #focus-slide[#align(center, text(fill: white, size: 1.5em)[Terima kasih])]

= Terima Kasih

#speaker-note[
  Terima kasih.
]
