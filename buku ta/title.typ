#let titlepage(conf) = [

#show title: set text(size: 14pt)
#show title: set align(center)

#set align(center)

#set text(size: 14pt)
#set par(leading: 1em)


#title[
  #upper[*#conf.judul*]
]

#v(2.5cm)

#text(size: 14pt)[
  *TUGAS AKHIR*
]

// #v(5mm)

*Karya tulis sebagai salah satu syarat \
untuk memperoleh gelar Sarjana dari \
Institut Teknologi Bandung*

#v(2cm)

*#text(size: 12pt)[Oleh] \
#conf.nama \
NIM: #conf.nim \
(Program Studi Sarjana Matematika)*

#v(2cm)


#image("images/gajah_putih-eps-converted-to.pdf", height: 3.5cm)

#v(1fr)

*INSTITUT TEKNOLOGI BANDUNG\
#conf.tanggal*

#pagebreak()

]