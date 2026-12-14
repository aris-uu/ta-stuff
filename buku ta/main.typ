#import "title.typ" : titlepage
#import "abstract.typ" : abstract
#import "pengesahan.typ" : pengesahan
#import "@preview/curryst:0.6.0": rule, prooftree, rule-set
#import "@preview/theorion:0.6.0" : *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import cosmos.simple: *
#show: show-theorion


#set page(
  paper: "a4",
  margin: (top: 3cm, bottom: 3cm, inside: 4cm, outside: 3cm),
  footer-descent: 1.5cm
)

#set text(
  // font: "Times New Roman",
  font: "New Computer Modern",
  size: 12pt,
)

#set cite(style: "alphanumeric")

#show heading.where(level: 1): set text(size: 14pt)
#show heading.where(level: 1): set align(center)
// #show heading.where(level: 1): it => {
//   pagebreak(weak: true)
//   it
// }
#set par(justify: true)
#show heading: set block(below: 1.5em)

#let definition = definition.with(supplement: "Definisi")
#let corollary = corollary.with(supplement: "Akibat")
#let proof = proof.with(title: "Bukti")
#let theorem = theorem.with(supplement: "Teorema")

#let conf = (
  judul: [Teori Grup dalam \ Teori Tipe Homotopi],
  title: [Homotopy Type Theory],
  nama: "Faris Hafizhan Hakim",
  nim: "10123047",
  tanggal: "Desember 2026",
  abstrak: lorem(50),
  abstract: lorem(50),
  katakunci: lorem(4),
  keyword: lorem(4),
  pembimbing: "Rizal Afgani"
)

#titlepage(conf)

#counter(page).update(1)
#set page(numbering: "i")

#abstract(conf)

#pengesahan(conf)

#v(1fr)

#align(center)[
  #set text(size: 14pt)
  _To the girl who, someday, \ won't have to hide anymore_
]

#v(1fr)

#pagebreak()

// #set heading(numbering: "I.a")

= DAFTAR ISI

#set par(leading: 1.5em)

#show outline.entry: it => link(
  it.element.location(),
  strong(it.indented(it.prefix(), it.inner())),
)

#outline(title: none)

#pagebreak()

#set par(leading: 0.65em)

= KATA PENGANTAR

#lorem(200)

#align(end)[

  #block(width: 4cm)[
    #set align(center)
    Bandung, 20 Juni 2026
  #v(1.5cm)
    #conf.nama \
    #conf.nim
  ]
  
]

#pagebreak()

#set heading(
  numbering: "1.1"
)

#show heading.where(level: 1): set heading(
  numbering: num => "Bab " + numbering("I", num),
  supplement: "Bab",
)

#set page(numbering: "1")
#counter(page).update(1)

= Pendahuluan

== Latar Belakang

// #set cite(style: "alphanumeric")

Pada awalnya, matematika berdiri di atas teori himpunan naif. Namun, teori ini merupakan fondasi yang goyah karena adanya Paradoks Russell. Hal ini membuat Russell menciptakan Teori Tipe pada @russell_mathematical_1908. Meskipun demikian, matematikawan pada umumnya menggunakan fondasi berdasarkan teori himpunan, yaitu teori himpunan Zermelo-Frankel (ZF).

Seiring berkembangnya zaman, formalisasi semakin berkembang. Ternyata, fondasi berdasarkan Teori Tipe lebih cocok digunakan untuk formalisasi dibandingkan Teori Himpunan @andrej_bauer_what_2020. Lebih spesifiknya, ...

Kemudian, Per Martin Lof mengembangkan Teori Tipe Intuisionistik @martin-lof_intuitionistic_1984.

Kenapa HoTT? Terinspirasi oleh model groupoid dari teori tipe intuisionistik @hofmann_groupoid_1998, Awodey & Warren dan Voevodsky secara mandiri menemukan aksioma _univalence_ @awodey_homotopy_2009 @voevodsky_univalent_2010

its recent developments, cubical type theory, as internal language of $(infinity, 1)$-topos

beberapa library hott di proof assistant, unimath, agda-unimath, 1lab



ceritain crisis? hilbert program etc etc

mathematics is built on foundations. ceritain foundational crisis. after the foundational crisis, we settled on ZFC. set theoretic axioms built on first order logic. everything is sets. 5 in pi is a valid question to ask. 

the rise of fomalization. requires type theory.
ceritain martin lof, voevodsky.

special year on hott

terence tao ai pipeline formalization is part of it

- formalizatio
- foundations
- history
  - voevodsky
  - martin lof
- terrence tao ai pipeline (formalization is part of the pipeline)

- constructive

- proof relevance

- what is hott

Matematika merupakan suatu badan ilmu yang berdiri di atas suatu fondasi. Setelah krisis fondasi yang terjadi pada awal abad ke-20, komunitas matematika berakhir menggunakan Teori Himpunan Zermelo-Frankel (ZF) yang biasanya ditambah dengan _axiom of choice_ menjadi (ZFC). Sama seperti perekayasa pada umumnya tidak peduli bagaimana konvergensi $L_2$ dari deret Fourier yang mereka gunakan, sistem fondasi matematika tidaklah menjadi perhatian utama bagi matematikawan pada umumnya. Matematikawan tidak bekerja dalam bahasa formal ZFC, tetapi bekerja dalam bahasa matematika sehari-hari yang informal. Oleh karena itu, bukti yang terlihat benar dalam bahasa informal, bisa jadi ternyata salah jika dicoba untuk diformalkan. Dari masalah ini, muncullah proses yang dikenal sebagai _formalisasi_. Dengan formalisasi, kita bisa memverifikasi bukti matematika dengan lebih yakin.

Ternyata lebih cocok Type Theory daripada Set Theory sebagai dasar dari proof assistants. @andrej_bauer_what_2020 

Karena itu, saya memilih topik ii

== Rumusan Masalah

#lorem(100)

formalisasi agda

== Tujuan
#lorem(100)

== Metodologi
#lorem(100)


#pagebreak()
= Teori Tipe Intuisionistik

Teori tipe pertama kali diperkenalkan oleh Russel @russell_mathematical_1908 untuk mengatasi paradoks yang muncul dari teori himpunan naif. Teori tipe yang akan dijelaskan pada bab ini merupakan Teori Tipe Intuisionistik yang diperkenalkan oleh Per Martin–Löf @martin-lof_intuitionistic_1984, sebagaimana dijelaskan oleh Rijke @rijke_introduction_2025.

Berbeda dari teori himpunan yang berdiri atas teori logika orde pertama, teori tipe dapat berdiri sendiri sebagai sistem logika. Teori tipe merupakan sistem yang terdiri atas aturan inferensi (_inference rules_) yang dapat digabung untuk membuat penurunan (_derivation_).

apa itu natural deduction, inference rule

bandingkan dengan truth value

== Judgement

Aturan inferensi terdiri atas daftar berhingga _judgement_ $cal(H)_1, cal(H)_2, ..., cal(H)_n$ dari _judgement_ yang menyatakan premis, dan suatu _judgement_ $cal(C)$ yang menyatakan kesimpulan. Notasi yang digunakan adalah sebagai berikut.

$ #prooftree(
  rule($cal(H)_2$, $cal(H)_2$, $...$, $cal(H)_n$, $cal(C)$)
) $

#definition[
  Dalam teori tipe intuisionistik, terdapat empat jenis _judgement_:

  + $A$ merupakan suatu _tipe_ dalam konteks $Gamma$, yang ditulis dengan $ Gamma tack A "type" $
  + $A$ dan $B$ merupakan tipe yang _sama secara judgemental_ (_judgementally equal_) dalam konteks $Gamma$, yang ditulis dengan $ Gamma tack A equiv B "type" $
  + $a$ merupakan suku (_term_) dari tipe $A$ dalam konteks $Gamma$, yang ditulis dengan $ Gamma tack a : A $
  + $a$ dan $b$ merupakan suku tyang _sama secara judgemental_ dari tipe $A$ dalam konteks $Gamma$, yang ditulis dengan $ Gamma tack a equiv b : A $
] <judgement>

Dari definisi di atas dapat kita lihat bahwa suatu _judgement_ selalu memiliki bentuk $Gamma tack cal(J)$ dengan $Gamma$ adalah konteks dan $cal(J)$ merupakan _judgement thesis_.

Konteks merupakan alat untuk mendeklarasikan suku hipotetis yang biasanya disebut juga dengan variabel. Formalnya, kita dapat definisikan sebagai berikut.

#definition[
  _Konteks_ merupakan suatu daftar berhingga dari deklarasi variabel

   $ x_1 : A_1, x_2 : A_2 (x_1), ..., x_n : A_n (x_1, ..., x_(n-1)) $

   sehingga untuk setiap $1 <= k <= n$ kita dapat menurunkan _judgement_

   $ x_1 : A_1, ..., x_(k-1) : A_(k-1) (x_1, ..., x_(k-2)) tack A_k (x_1, ..., x_(k-1)) "type" $
]

== Keluarga Tipe

#definition[
  Misalkan $A$ merupakan suatu tipe pada konteks $Gamma$. Suatu keluarga tipe atas $A$ merupakan suatu tipe $B(x)$ pada konteks $Gamma, x : A$, atau bisa kita tulis dengan $ Gamma, x : A tack B(x) $

  Dalam hal ini, kita dapat menyatakan bahwa $B$ adalah keluarga tipe atas $A$ dalam konteks $Gamma$.
]

== Beberapa Aturan Inferensi

Saat kita bekerja dalam sistem teori tipe untuk mengonstruksi suku dari suatu tipe, sebenarnya kita membuat penurunan formal menggunakan aturan-aturan inferensi. Setelah subbab ini, kita akan menggunakan pendekatan yang lebih informal, tapi jangan lupa bahwa sebenarnya inilah yang kita lakukan.

=== Aturan Dasar

Aturan-aturan di bawah merupakan aturan dasar yang bisa dibilang "jelas".

$ 

#prooftree(rule(
  $Gamma, x : A tack B(x) "type"$, $Gamma tack A "type"$
)) 

quad 

#prooftree(
  rule(
    $Gamma tack A equiv B "type"$, $Gamma tack A " type"$
  )
)

$

$ 

#prooftree(rule(
  $Gamma tack a : A$, $Gamma tack A "type"$
)) 

quad 

#prooftree(
  rule(
    $Gamma tack a equiv b : A$, $Gamma tack a : A$
  )
)

$

=== Relasi ekivalen

Aturan-aturan di bawah menyatakan bahwa relasi kesamaan _judgemental_ merupakan relasi ekivalen.

$ #prooftree(
  rule($Gamma tack a : A$, $Gamma tack a equiv a : A$)
) 

quad

#prooftree(
  rule($Gamma tack a equiv b : A$, $Gamma tack b equiv a : A$)
)

quad

#prooftree(
  rule($Gamma tack a equiv b : A$, $Gamma tack b equiv c : A$, $Gamma tack a equiv c : A$)
)

$

$ #prooftree(
  rule($Gamma tack A "type"$, $Gamma tack A equiv A "type"$)
) 

quad

#prooftree(
  rule($Gamma tack A equiv B "type"$, $Gamma tack B equiv A "type"$)
)

quad

#prooftree(
  rule($Gamma tack A equiv B "type"$, $Gamma tack B equiv C "type"$, $Gamma tack A equiv C "type"$)
)

$

=== Konversi Variabel

Aturan konversi memungkinkan kita untuk mengubah $x : A$ menjadi $x : A'$ diberikan $A$ dan $A'$ merupakan tipe yang sama secara _judgemental_.

$ #prooftree(
  rule($Gamma tack A equiv A' "type"$, $Gamma, x : A, Delta tack cal(J)$, $Gamma, x:A', Delta tack cal(J)$)
) $

Pada aturan di atas, $cal(J)$ dapat diganti mejadi bentuk _judgement thesis_ sebarang yang didefinisikan di @judgement. Selain itu, konteks $Gamma, x:A, Delta$ merupakan perpanjangan dari konteks $Gamma, x :A$. Artinya, posisi $x :A$ boleh berada di mana saja pada konteks.

=== Substitusi

$ #prooftree(
  rule(label: $S$, $Gamma tack a : A$, $Gamma, x : A, Delta tack cal(J)$, $Gamma, Delta[a slash x] tack cal(J)[a slash x]$)
) $

$ #prooftree(
  rule($Gamma tack a equiv a' : A$, $Gamma, x : A, Delta tack B "type"$, $Gamma, Delta[a slash x] tack B[a slash x] equiv B[a' slash x] "type"$)
) $

$ #prooftree(
  rule($Gamma tack a equiv a' : A$, $Gamma, x : A, Delta tack b : B$, $Gamma, Delta[a slash x] tack b[a slash x] equiv b[a' slash x] : B[a slash x]$)
) $

=== Pelemahan


$ #prooftree(
  rule(label: $W$, $Gamma tack A "type"$, $Gamma, Delta tack cal(J)$, $Gamma, x : A, Delta tack cal(J)$)
) $

=== Elemen Generik

$ #prooftree(
  rule(label: $delta$, $Gamma tack A "type"$, $Gamma, x : A tack x : A$)
) $

== Tipe Dasar

Untuk membuat suatu tipe, terdapat empat aturan dasar yang harus kita bangun, yaitu aturan formasi, aturan pengenalan (_introduction rule_), aturan eliminasi, aturan komputasi, dan prinsip ketunggalan yang opsional.

jelaskan

=== dependent function

pertama kasih dalam bentuk inference rule

Given type $A$ and type family $B(x)$ over $A$, we have a type $product_(x : A) B (x)$

Given a section $b(x) : B(x)$ in the context $x : A$, we can construct a function $lambda x . b(x) : product_(x : A) B(x)$

Given $f : product_(x : A) B(x)$ and $x : A$, we have $f(x) : B(x)$

$(lambda x . b(x))(y) = b(y)$

$(f = lambda x. f(x))$

=== function

the special case where $B$ doesn't depend on $A$ we have an ordinary function denoted by $A -> B$.

=== dependent pair

Given $A$ type and $B(x)$ type family over $A$, we can construct the type $sum_(x : A) B(x)$

Given $a : A$ and $b : B(a)$, we have $(a, b) : sum_(x:A) B(x)$

Given $f : product_(a : A) product_(b : B(x)) -> C((x, y))$
 we can construct a function $g : product_(p : sum_(x : A) B(x)) C(p)$

 
that satisfies the computation rule $g((x, y)) equiv f(x)(y)$
 
=== product

the special case where $B$ doesn't depend on $A$ we have an ordinary product $A times B$

#remark("currying")[
  
]

=== coproduct

#let inl = math.op("inl")
#let inr = math.op("inr")

Given types $A$ and $B$ we can construct the type $A + B$.

Given $a : A$ we can construct $inl(a) : A + B$
Given $b : B$ we can construct $inr(b) : A + B$

Given two functions $f : product_(x :A) C(inl(a))$ and $g : product_(y : B) C(inr(B))$ we can construct $h : product_(z : A + B) C(z)$

which satisfies the computation rules $h(inl(a)) equiv f(a)$ and $h(inr(b)) equiv f(b)$

== inductive types

=== empty type

the empty type $bb(0)$ is available in the empty context.

there are no constructors.

We can always construct a function $f : product_(x : bb(0)) C(x)$

=== unit type

the unit type $bb(1)$ is always available in the empty context.

there is one constructor $star : bb(1)$.

given an element $x : C(star)$ we can construct a function $f : product_(x : bb(1)) C(x)$ that satisfies $f(star) equiv x$

=== natural numbers
#let suc = math.op("suc")
the type $NN$ is available in the empty context.

the constructors are $0_NN : NN$ and for $n : NN$, $suc(n) : NN$

== identity type

#let refl = math.op("refl")

Given $a, b : A$ we can construct the type $a =_A b$.

Given $a : A$ we can construct the term $refl_a : a =_A a$

Let $x : A$ be fixed. To construct the function $f : product_(y  : A) product_(p: x =_A y) C(y, p)$  it is sufficient to construct $c : C(x, refl_x)$

the computation rule says that $f(x, refl_x) equiv c$

== curry howard interpretation

== Aljabar Lintasan

Tipe identitas memiliki sifat-sifat yang serupa dengan sifat-sifat lintasan yang sudah kita ketahui, seperti eksistensi invers lintasan dan komposisi lintasan.

#lemma[
  Misalkan $A$ suatu tipe dan $x, y : A$. Untuk setiap lintasan $p : x = y$, terdapat lintasan $p^(-1) : y = x$ dengan $refl_x^(-1) equiv refl_x$ untuk setiap $x : A$. Lintasan $p^(-1)$ disebut *invers* dari $p$.
]

#proof[
  Misalkan $p: x = y$. Dengan induksi lintasan, kita bisa menganggap $x equiv y$ dan $p equiv refl_x$, sehingga tipe tujuan tereduksi menjadi $x = x$, dan kita punya $refl_x : x= x$. Kesamaan $refl_x^(-1) equiv refl_x$ terpenuhi dari aturan komputasi induksi lintasan.
]

#lemma[
  Misalkan $A$ suatu tipe dan $x, y, z : A$. Untuk setiap lintasan $p : x = y$ dan $q : y = z$, terdapat lintasan $p dot q : x = z$ dengan $refl_x dot q equiv q$. Lintasan $p dot q$ disebut sebagai konkatenasi atau komposit dari lintasan $p$ dan $q$.
]<path-concat>

#proof[
  Dengan induksi lintasan pada $p$, kita bisa menganggap $x equiv y$ dan $p equiv refl_x$ sehingga tipe $q$ menjadi $x = z$ yang merupakan tipe tujuan. Kondisi $refl_x dot q equiv q$ terpenuhi dari aturan komputasi induksi lintasan.
] 

Dari kedua definisi di atas, kita dapat menurunkan sifat-sifat berikut.

#lemma[
  Misalkan $A$ suatu tipe, $x, y, z, w : A$, $p : x = y$, $q : y = z$, $r : z = w$, maka berlaku

  + $p dot refl_y = p$
  + $refl_x dot p = p$
  + $p dot p^(-1) = refl_y$
  + $p^(-1) dot p = refl_x$
  + $(p^(-1))^(-1) = p$
  + $p dot (q dot r) = (p dot q) dot r$
]

#proof[
  Jelas dengan menggunakan induksi lintasan di $p$ dan di lintasan lain jika perlu.
  
  Sebagai contoh, untuk sifat pertama, dengan induksi lintasan di $p$, kita dapat menganggap $x equiv y$ dan $p equiv refl_x : x = x$, sehingga tipe tujuan tereduksi menjadi $refl_x dot refl_x = refl_x$. Dari aturan komputasi @path-concat, kita tahu bahwa $refl_x dot refl_x equiv refl_x$, sehingga kita dapat memilih $ refl_(refl_x) : refl_x dot refl_x = refl_x $
]

#let ap = math.op("ap")

Fungsi juga menghormati kesamaan, seperti yang kita bisa lihat pada lemma berikut. 

#lemma[
  Misalkan $A, B$ tipe, $x, y : A$ dan $f : A -> B$. Terdapat fungsi $ ap_f : x = y -> f(x) = f(y) $ dengan $ap_f (refl_x) equiv refl_f(x)$.
]

#proof[
  Jelas dengan menggunakan induksi lintasan.
]

#remark[
  Jika konteksnya jelas, $ap_f (p)$ dapat ditulis dengan notasi $f(p)$.
]

Lebih jauh lagi, konstruksi di atas bersifat fungtorial, yakni:

#lemma[
  Misalkan $A, B$ tipe, $x, y, z : A$, $f : A -> B$, dan $p : x = y$ dan $q : y = z$, maka $ ap_f (p dot q) = ap_f (p) dot ap_f (q) $
]

#proof[
  Dengan induksi lintasan pada $p$, tujuan tereduksi menjadi $ap_f (q) = ap_f (q)$, sehingga kita cukup untuk memilih $refl_(ap_f (q))$.
]


#let trp = math.op("trp")
#lemma[
  Misalkan $A$ tipe, $B : A -> cal(U)$ dan $x, y : A$. Terdapat fungsi $ trp^B : x = y -> (B(x) -> B(y)) $ dengan $trp^B (refl_x) equiv id_B(x)$.
]

#proof[
  Jelas dengan menggunakan induksi lintasan.
]



#pagebreak()
= Homotopy Type Theory

== Pemangkasan Proposisional

#let isProp = math.op("isProp")
#let Prop = math.text("Prop")

#set text(size: 12pt)

#definition[
  Diberikan tipe $A : cal(U)$, terdapat tipe $norm(A)$ dengan konstruktor $abs(\_)  : A -> norm(A)$ dan konstruktor anonim bertipe $isProp(norm(A))$.

  Prinsip rekursinya adalah untuk membuat fungsi $g : norm(A) -> P$ dengan $P$ proposisi, cukup untuk memberikan fungsi $f : A -> P$. Aturan komputasinya adalah $g(abs(a)) equiv f(a)$ untuk setiap $a : A$.
]

Dari prinsip rekursi di atas kita dapat membuktikan properti universal dari  pemangkasan proposisional sebagai berikut.

#theorem[
  Misalkan $P : Prop$, maka $(norm(A) -> P) tilde.eq (A -> P)$.
]

#proof[
  Perhatikan bahwa kedua ruas merupakan proposisi karena $P$ proposisi. Fungsi dari kiri ke kanan diberikan oleh prekomposisi dengan $abs(\_)$, dan fungsi sebaliknya diberikan oleh prinsip rekursinya. Maka, diperoleh $(norm(A) -> P) tilde.eq (A -> P)$.
]

#remark[
  Properti universal tersebut menyatakan bahwa $norm(A)$ merupakan sebuah proposisi yang dilengkapi fungsi $A -> norm(A)$, dan untuk setiap proposisi $P$ dengan $A -> P$, terdapat fungsi $norm(A) -> P$ sehingga diagram di bawah komutatif.

  
  #align(center, diagram({
	node((-1, -1), [$A$])
	node((0, -1), [$norm(A)$])
	node((-1, 0), [$P$])
	edge((-1, -1), (0, -1), "->")
	edge((-1, -1), (-1, 0), "->")
	edge((0, -1), (-1, 0), "->")
  }))
]

#theorem[
  Misalkan $P: cal(U)$, maka $ isProp(P) tilde.eq (P tilde.eq norm(P))$.
]

#proof[
  Perhatikan bahwa masing-masing dari $isProp(P)$ dan $P tilde.eq norm(P)$ adalah proposisi. Maka, cukup untuk mengonstruksi fungsi untuk kedua arah.
  
  Misalkan $isProp(P)$. Terdapat fungsi $abs(\_) : P -> norm(P)$ dari konstruktor pemangkasan proposisional. Fungsi sebaliknya yang bertipe $norm(P) -> P$ diperoleh dari pengaplikasian prinsip rekursi dengan fungsi $id_P : P -> P$. Maka, $P tilde.eq norm(P)$.

  Sebaliknya, misalkan $P tilde.eq norm(P)$ dengan pasangan quasi-invers $f :P -> norm(P)$ dan $f^(-1) : norm(P) -> P$, dan $x, y : P$. Maka, $f(x) = f(y)$ karena $norm(P)$ merupakan proposisi. Kemudian, dari sifat kuasi-invers diperoleh $x = f^(-1)(f(x)) = f^(-1)(f(y)) = y$, sehingga $P$ adalah proposisi.
]

Dari teorema di atas, dapat diperoleh prinsip pemilihan tunggal (_principle of unique choice_).

#corollary[
  Misalkan sebuah keluarga tipe $P : A -> cal(U)$ sedemikian sehingga
  + Untuk setiap $x : A$, $P(x)$ merupakan proposisi, dan
  2. Untuk setiap $x : A$, terdapat suku dari $norm(P(x))$
  Maka, terdapat suku dari $product_(x: A) P(x)$.
]

#proof[
  Langsung diperoleh dari teorema di atas.
]

#definition[
  Sebuah tipe $T$ disebut _takkosong_ atau _terhuni semata_ (merely inhabited) jika terdapat suku dari $norm(T)$.
]

#remark[
  Bedakan dengan _terhuni_ (inhabited) yaitu saat terdapat suku dari $T$.
]

Kita dapat juga mendefinisikan operator logika klasik sebagai berikut.

#definition[
  $P or Q :equiv norm(P + Q)$
]

#let isContr = math.op("isContr")

#definition[
  $exists_(x : A) P(x) :equiv norm(sum_(x:A) P(x))$
]

#definition[
  $exists!_(x:A) P(x) :equiv isContr(sum_(x : A) P(x))$
]

== Tipe Berpangkal

#let pt = math.text("pt")
#let ev = math.op("ev")

#definition[
  Misalkan $A : cal(U)$ dan $a : A$, maka $(A, a) : cal(U)$ disebut sebagai _tipe berpangkal_ dengan $a : A$ sebagai _titik pangkal_. Tipe dari semua tipe berpangkal didefinisikan sebagai $cal(U)_* :equiv sum_(A : cal(U)) A$.

  Jika $X equiv (A, a) : cal(U)_*$, maka _tipe dasar_-nya adalah $A_div :equiv A$ dan _titik pangkal_-nya adalah $pt_X :equiv a$.
]


#definition[
  Misalkan $A : cal(U)$ dan $a : A$. Definisikan $ev_a : (A -> B) -> B$ sebagai $f mapsto f(a)$.
]

#definition[
  $A_+ :equiv (A + bb(1), inr(star))$
]

#definition[
  Misalkan $X, Y : cal(U)_*$. Definisikan _tipe fungsi berpangkal_ sebagai $ (X op(->)_* Y) :equiv sum_(f : X_div -> Y_div) pt_Y = f(pt_X) $
]

#definition[
  Misalkan $f equiv (g, p) : X ->_* Y$. Definisikan fungsi dasar $f_div :equiv g$ dan lintasan antarpangkal $f_pt :equiv p$.
]

#definition[
  Misalkan $X, Y, Z : cal(U)_*$, dan terdapat fungsi berpangkal $f : X ->_* Y$ dan $g : Y ->_* Z$, maka komposisinya adalah $ g f :equiv (g_div f_div, g_pt dot  g_div (f_pt)) : X ->_* Z $
]


#theorem[
  Misalkan $A : cal(U)$ dan $B : cal(U)_*$, maka $A -> B_div tilde.eq A_+ ->_* B$
]

#proof[
  ($=>$) Misalkan $f  : A -> B_div$, dan $x : A + bb(1)$. Definisikan fungsi $g : A + bb(1) -> B_div$ sebagai berikut. Jika $x : A$, maka $g(x) :equiv f(x) : B_div$. Jika $x : bb(1)$, maka $g(x) :equiv pt_B : B_div$. Jelas bahwa $g(pt_A_+) = pt_B$.

  ($arrow.l.double$) Misalkan $(f, p) : A_+ ->_* B$, dan $x : A$. Maka $f(inl(x)) : B_div$.

  
]

#lemma[
  Misalkan $A$ dan $B$ tipe berpangkal dengan $A$ terhubung dan $B$ groupoid, maka tipe fungsi berpangkal $A ->_* B$ merupakan sebuah himpunan.
] <connected-to-groupoid>

#let happly = math.op("happly")

#proof[
  Misalkan $f, g : A ->_*B$. Cukup untuk membuktikan bahwa $f = g$ merupakan sebuah proposisi. Perhatikan bahwa $ (f = g) &equiv ((f_div, f_pt) = (g_div, g_pt)) 
  \ &tilde.eq sum_(p : f_div = g_div) f_pt dot happly(p, pt_A)  = g_pt 
  \ &tilde.eq sum_(p : f_div tilde g_div) f_pt dot p(pt_A) = g_pt
  \ &tilde.eq sum_(p : f_div tilde g_div) p(pt_A) = f_pt^(-1) dot g_pt $

  Sekarang, ambil $(h, alpha), (j,beta) : sum_(p : f_div tilde g_div) p(pt_A) = f_pt^(-1) dot g_pt $ sebarang. Akan dibuktikan bahwa $(h, alpha) = (j, beta)$.
  
  Perhatikan juga bahwa $p(pt_A) = f_pt^(-1) dot g_pt$ merupakan suatu kesamaan antar kesamaan di $B$ yang merupakan groupoid, sehingga tipe tersebut merupakan proposisi. Jadi, cukup untuk membuktikan $h = j$. Dengan ekstensionalitas, diperoleh $ h = j tilde.eq product_(x : A) h(x) = j(x) $

  Serupa dengan di atas, $h(x) = j(x)$ merupakan kesamaan antar kesamaan di $B$ sehingga merupakan proposisi. Kemudian, karena $A$ terhubung, dengan induksi terhubung cukup untuk membuktikan kesamaan tersebut di $pt_A$, yakni $alpha dot beta^(-1) : h(pt_A) = j(pt_A)$. Jadi, tipe $f = g$ merupakan proposisi, sehingga tipe $A ->_* B$ merupakan sebuah himpunan.
]


// // #set par(leading: 0.65em)
// / Tipe: Type
// / Tersusutkan: Contractible
// / Lintasan: Path
// / Homotopi: Homotopy
// / Angkutan Lintasan: Path transport

// Misalkan kita punya suatu tipe $X$ yang tersusutkan. Maka, kita punya suku berjenis $"isContr"(X)$ yang secara definisi berarti $display(sum_(c : X) product_(x : X)) c scripts(=)_X x$. Tipe ini mengatakan bahwa terdapat suatu pusat $c : X$ sehingga untuk setiap $x : X$ terdapat identifikasi dari $c$ ke $x$.


// Make sure you understand the two applications of $"fst"$ in the definition $ f^(-1)(y) : equiv "fst"("fst"(t(y)))$ above. Show that $f^(-1)$ is an equivalence from $Y$ to $X$. Give a function $(X ->^tilde.eq Y) -> (Y ->^tilde.eq X)$.

// Misalkan $f : X ->^tilde.eq Y$ merupakan suatu kesetaraan, maka kita punya fungsi balikan $f^(-1) :Y -> X$ dengan homotopi $f compose f^(-1) ~ id_y$ dan $f^(-1) compose f ~ id_x$. Maka, $f^(-1)$ juga merupakan suatu kesetaraan.

// Lemma 2.15.2. Every type that is a proposition is also a set.

// Setiap jenis yang merupakan pernyataan juga merupakan himpunan.

// #show sym.eq: math.scripts

// Misalkan $P$ sebuah pernyataan, maka kita memiliki saksi $f : "isProp"(P) equiv product_(x, y: P) x =_P y$. Akan dibuktikan bahwa $P$ merupakan himpunan, yaitu akan dikonstruksi suatu suku berjenis $product_(x, y : P) "isProp"(x =_P y)$. Maka, misalkan $x, y : P$ dan $p, q : x =_P y$. Akan dibuktikan bahwa $p =_(x =_P y) q$.

// Sekarang, misalkan $a : P$ sebarang. Definisikan keluarga jenis $T(z) :equiv a scripts(=)_P z$. Maka, $f(a, x) : T(x)$ dan $f(a, y) : T(y)$. Kemudian, ambil $r : x =_P y$ sebarang, maka dengan induksi di $r$, dapat diperoleh $f(a, x) dot r =_(a =_P y ) f(a, y)$. Hal ini berarti $r =_(a =_P y) f(a, x)^(-1) dot f(a, y)$.

// Karena $r$ dan $a$ sebarang, maka $p = f(x, x)^(-1) dot f(x, y) = q$.


// Untuk sebarang jenis $A$, $A$ merupakan pernyataan jika dan hanya jika untuk setiap $p, q : A$, $p =_A q$ terkerutkan.

// Misalkan $A$ pernyataan dengan $f : "isProp"(A)$. Misalkan $p, q : A$, maka kita bisa pilih $f(p, q) : p =_A q$ sebagai pusat dari pengerutannya. Ambil $x : p =_A q$ sebarang. Karena $A$ juga merupakan himpunan, haruslah $f(p, q) =_(p =_A q) x$. Jadi, $p =_A q$ terkerutkan.

// Sekarang, misalkan untuk sebarang $p, q : A$, $p =_A q$ terkerutkan. Ambil sebarang, $p, q : A$. Karena $p =_A q$ terkerutkan, terdapat pusat $c : p =_A q$. 


#pagebreak()

= Teori Grup dalam Teori Tipe Homotopi

#let Hom = math.op("Hom")
#let sh = math.op("sh")
#let Set = math.op("Set")
#let Torsor = math.op("Torsor")

#definition[
  Homomorfisma $f : Hom(G, H)$ disebut _monomorfisma_ jika $U f : U G -> U H$ merupakan fungsi injektif.
]

#definition[
  Misalkan $G$ grup. _Representasi reguler_ dari $G$ adalah homomorfisma $rho_G : Hom(G, Sigma_(U G))$  yang diklasifikasikan oleh $ B rho_G (z) :equiv (z = sh_G) $ dengan $(B rho_G)_pt :equiv refl_(sh_G = sh_G)$ 
]

#theorem("Cayley")[
  Representasi reguler $rho_G$ dari suatu grup $G$ merupakan monomorfisma.
]

#proof[
  Berdasarkan lemma... cukup untuk membuktikan bahwa $B rho_G$ merupakan suatu _set bundle_. Perhatikan bahwa $B rho_G$ dapat difaktorkan sebagai berikut.

  #align(center, diagram({
	node((0, 0), [$B G$])
	node((2, 2), [$"Set"_((U G))$])
	node((2, 0), [$"Torsor"_G$])
	edge((0, 0), (2, 2), [$B rho_G$], label-side: right, "->")
	edge((0, 0), (2, 0), [$PP_\_$], label-side: left, "->")
	edge((2, 0), (2, 2), [$"ev"_"sh"_G$], label-side: left, "->")
}))

Berdasarkan lemma ... fungsi $PP_\_$ merupakan suatu ekivalensi, sehingga untuk $S : Set_((U G))$ sebarang,  $B rho_G ^(-1) (S) tilde.eq ev^(-1)_sh_G  (S)$. Sekarang, perhatikan bahwa

$ ev^(-1)_sh_G (S) &equiv sum_(X : Torsor_G) S = ev_sh_G (X) \
 &equiv sum_(X : Torsor_G) S = X(sh_G) \
 &tilde.eq sum_(X : B G -> Set) S = X(sh_G) times  norm(PP_sh_G = X)  $

 yang merupakan subtipe dari tipe $ sum_(X : B G -> Set) S = X (sh_G) equiv ((B G, sh_G) ->_* (Set, S)) $

 Karena $B G$ terhubung dan $Set$ merupakan groupoid, maka berdasarkan  @connected-to-groupoid tipe tersebut merupakan himpunan, sehingga $ev^(-1)_sh_G (S) tilde.eq B rho_G ^(-1) (S)$ juga merupakan himpunan. Jadi, $B rho_G$ merupakan _set bundle_ sehingga $rho_G$ merupakan monomorfisma.
]



= Simpulan dan Saran

#set heading(numbering: none)
#show heading.where(level: 1): set heading(numbering: none)

#pagebreak()

#bibliography("TA.bib", title: "DAFTAR PUSTAKA",
  style: "ieee"
  // style: "alpha"
  
)




