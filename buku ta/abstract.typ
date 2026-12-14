#let abstract(conf) = [

  #set align(center)
  #set text(size: 12pt)
  #set par(leading: 1em)
  
  
  = ABSTRAK

  #v(0.5cm)

  #text(size: 14pt)[#upper[*#conf.judul*]]

  #v(0.5cm)
  
  Oleh \
  #text(size: 14pt)[*#conf.nama \
  NIM: #conf.nim *]

  #v(1cm)

  #set par(justify: true)
  #set align(start)
  
  #conf.abstrak

  Kata kunci: #conf.keyword  

  #pagebreak()
  
  #set align(center)

  = ABSTRACT

  #v(0.5cm)

  #text(size: 14pt)[#upper[*#conf.title*]]

  #v(0.5cm)
  
  By \
  #text(size: 14pt)[*#conf.nama \
  NIM: #conf.nim*]

  #v(1cm)

  #set par(justify: true)
  #set align(start)
  
  #conf.abstract

  Keyword: #conf.keyword  
  
  #pagebreak()
]