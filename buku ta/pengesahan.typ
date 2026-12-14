#let pengesahan(conf) = [
  #set align(center)
  #set text(size: 12pt)
  #set par(leading: 1em)

  #hide[
    #place(top + left, [= LEMBAR PENGESAHAN])
  ]

  
  
  #text(size: 14pt)[#upper[*#conf.judul*]]

  #v(2cm)
  
  Oleh \
  #text(size: 14pt)[*#conf.nama \
  NIM: #conf.nim \
  (Program Studi Sarjana Matematika)*]
  
  Institut Teknologi Bandung

  #v(2cm)

  Menyetujui \ Pembimbing

  Tanggal ...........................

  #v(1fr)

  #overline[(#conf.pembimbing)]

  #pagebreak()
]