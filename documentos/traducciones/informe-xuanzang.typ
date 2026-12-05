// Informe: la ruta de Xuanzang (629-645)
// Compilar con:
//   typst compile --font-path fonts src/informe-xuanzang.typ
// La fuente Alegreya Sans se incluye en fonts/; si no se pasa --font-path,
// Typst usa DejaVu como respaldo y el documento sigue compilando.

#let oro = rgb("#C58E00")
#let marron = rgb("#AD7121")
#let ceniza = rgb("#5A5D5A")
#let tinta = rgb("#33352F")
#let marfil = rgb("#EFEFEF")
#let typst-teal = rgb("#239dad")

#let serif = ("Alegreya Sans", "DejaVu Serif")
#let sans = ("Alegreya Sans", "DejaVu Sans")
#let mono-family = ("DejaVu Sans Mono", "Alegreya Sans")
#let mono(cuerpo) = text(font: mono-family, size: 0.9em, cuerpo)

// ---------- Página maestra ----------
#set page(
  paper: "a4",
  margin: (inside: 25mm, outside: 22mm, top: 26mm, bottom: 24mm),
  header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(font: sans, size: 7.6pt, fill: ceniza)
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        [#text(fill: oro, weight: "bold", tracking: 0.08em)[Forest Sangha]],
        [#upper(context {
            let hs = query(selector(heading).before(here()))
            if hs.len() > 0 { hs.last().body } else { [] }
          })],
      )
      v(-2mm)
      line(length: 100%, stroke: 0.5pt + rgb("#E2DCCF"))
    }
  },
  footer: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(font: sans, size: 8pt, fill: ceniza)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        [Publicaciones Sumedhārāma],
        text(fill: oro)[#p],
        [La ruta de Xuanzang],
      )
    }
  },
)

#set text(font: serif, size: 10.5pt, fill: tinta, lang: "es")
#set par(justify: true, leading: 0.72em, spacing: 1.05em)
#set heading(numbering: "1.1")
#show heading: it => {
  if it.level == 1 {
    pagebreak(weak: true)
    v(4mm)
    set text(font: sans, fill: oro, size: 21pt, weight: "bold", tracking: 0.01em)
    block(below: 1.2em)[#it.body]
    line(length: 28mm, stroke: 1.2pt + marron)
    v(3mm)
  } else if it.level == 2 {
    v(1.4em, weak: true)
    set text(font: sans, fill: marron, size: 13.5pt, weight: "bold")
    block(above: 0.6em, below: 0.7em)[#it.body]
  } else {
    v(1em, weak: true)
    set text(font: sans, fill: ceniza, size: 10.8pt, weight: "bold")
    block(above: 0.4em, below: 0.4em)[#it.body]
  }
}

#show link: it => text(fill: typst-teal, it)
#show quote: it => block(
  fill: marfil,
  inset: (x: 8pt, y: 7pt),
  width: 100%,
  stroke: (left: 3pt + marron),
  radius: 1pt,
  text(fill: ceniza, it.body),
)

// ---------- Piezas reutilizables ----------
#let destacado(cuerpo) = block(
  fill: marfil,
  inset: 10pt,
  width: 100%,
  radius: 2pt,
  stroke: (left: 3pt + oro),
  text(fill: ceniza, cuerpo),
)

#let dato(clave, valor) = [
  #text(font: sans, size: 8pt, fill: ceniza, tracking: 0.06em)[#upper(clave)] \
  #text(font: sans, size: 9.6pt, fill: tinta)[#valor]
]

#let ficha(foto, titulo, antiguo, coords, cuerpo) = block(
  breakable: false,
  width: 100%,
  [
    #image(foto, width: 100%, height: 46mm, fit: "cover")
    #v(-1mm)
    #text(font: sans, size: 12.5pt, weight: "bold", fill: marron)[#titulo] \
    #text(font: sans, size: 8.6pt, fill: ceniza, style: "italic")[#antiguo] \
    #text(font: mono-family, size: 7.4pt, fill: ceniza)[#coords]
    #v(1mm)
    #set text(size: 9.4pt)
    #cuerpo
  ],
)

// ================= PORTADA =================
#set page(margin: 0pt, header: none, footer: none)
#grid(
  columns: (58%, 42%),
  rows: (100%),
  [
    #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#FAF7F0")))
    #place(
      left + horizon,
      dx: 20mm,
      dy: 0mm,
      block(width: 88mm)[
        #text(font: sans, size: 8.5pt, fill: marron, tracking: 0.24em)[PUBLICACIONES SUMEDHĀRĀMA]
        #v(6mm)
        #set par(leading: 0.95em)
        #text(font: sans, size: 30pt, weight: "bold", fill: oro)[La ruta de Xuanzang]
        #v(4mm)
        #line(length: 30mm, stroke: 2pt + marron)
        #v(4mm)
        #text(font: sans, size: 12pt, fill: ceniza)[De Chang'an a Nālandā y regreso]
        #v(2mm)
        #text(font: sans, size: 10pt, fill: ceniza)[629-645]
        #v(14mm)
        #text(font: sans, size: 8.6pt, fill: ceniza)[Itinerario comentado del peregrino chino,\
          con mapas, fotografías de los sitios y un archivo GPX]
      ],
    )
  ],
  [
    #place(top + left, rect(width: 100%, height: 100%, fill: rgb("#1E2320")))
    #place(
      center + horizon,
      image("../figuras/xuanzang.jpg", width: 78%, height: 74%, fit: "contain"),
    )
    #place(
      bottom + center,
      dy: -14mm,
      text(font: sans, size: 7pt, fill: rgb("#D9D2C4"))[
        Retrato de Xuanzang con un asistente. Japón, s. XIV-XV. The Metropolitan Museum of Art, dominio público.
      ],
    )
  ],
)

// ================= CRÉDITOS =================
#set page(
  paper: "a4",
  margin: (inside: 25mm, outside: 22mm, top: 26mm, bottom: 24mm),
)
#set text(font: serif, size: 10pt, fill: tinta)
#v(6mm)
#block[
  #text(font: sans, size: 8pt, fill: ceniza, tracking: 0.18em)[NOTA EDITORIAL]
  #v(3mm)
  #text(font: sans, size: 11pt, fill: marron)[Este informe no es un libro de cánticos]
  #v(2mm)
  #set par(justify: true)
  Este cuaderno reúne, con fines de estudio, la reconstrucción del itinerario del monje
  chino Xuanzang (602-664) entre China y la India. Se ha preparado como material
  complementario de las publicaciones de Sumedhārāma y no forma parte del *Libro de
  Cánticos*. Las fuentes consultadas se detallan en la bibliografía final, y los créditos
  de cada fotografía, en el apartado de imágenes.

  #v(6mm)
  Publicaciones Sumedhārāma \
  www.sumedharama.pt

  Para distribución gratuita \
  #emph[Sabbadānaṁ dhammadānaṁ jināti] \
  «La ofrenda de Dhamma es superior a cualquier otra ofrenda.»

  Copyright © Publicaciones Sumedhārāma 2026

  Este trabajo se encuentra bajo licencia Creative Commons \
  Atribución-NoComercial-SinDerivadas 4.0 Internacional.

  Producido con el sistema tipográfico #text(size: 8pt)[Typst] \
  Fuente: Alegreya Sans y DejaVu.

  #emph[Primera edición], 2026
]

// ================= ÍNDICE =================
#{
  set text(fill: ceniza, size: 10pt)
  outline(depth: 2, indent: 1.2em)
}

// ================= 1. INTRODUCCIÓN =================
= Un monje, un mapa, un imperio

En el otoño de 629, cuando el imperio Tang acababa de cerrar sus fronteras por la
guerra contra los turcos, un monje de veintisiete años salió de Chang'an sin
autorización imperial @britannica. Se llamaba Xuanzang (602-664). No llevaba ejército
ni embajada: llevaba una pregunta. Los textos buddhistas llegados a China en los siglos
anteriores discrepaban entre sí, y sus maestros no lograban responderle cuál era la
doctrina auténtica. Decidió ir a la India a preguntarlo en su lengua.

Volvió dieciséis años más tarde, en la primavera de 645, con seiscientas cincuenta y
siete obras manuscritas, siete estatuas y un centenar de reliquias. Había recorrido
decenas de miles de kilómetros por el corredor de Hexi, la cuenca del Tarim, la
estepa de los turcos occidentales, la Sogdiana, Bactriana, el Hindu Kush, el
Gandhāra, Cachemira y la llanura del Ganges. Había vivido casi seis años en el
monasterio de Nālandā, había discutido con brahmanes, jainas y monjes de otras
escuelas, y había visto desmoronarse ciudades que dos siglos antes eran esplendores
del buddhismo.

De aquel viaje quedan dos testimonios de primera mano. El primero es el
#emph[Da Tang Xiyu Ji] («Registro de las regiones occidentales de los
Grandes Tang»), redactado en 646 por encargo del emperador Taizong: doce capítulos
que describen ciento treinta y ocho países, con su geografía, sus costumbres, sus
productos y el estado de sus comunidades monásticas @beal1884 @lirongxi1996
@chinaknowledge. El segundo es la biografía escrita por su discípulo Huili y continuada
por Yancong, el #emph[Da Tang Da Ci'en Si Sanzang Fashi Zhuan], que narra el viaje con
un detalle que el informe oficial no tiene @huili1995.

#v(2mm)
#destacado[
  #text(font: sans, size: 9pt, weight: "bold", fill: marron)[Por qué sigue importando] \
  Para la arqueología de Asia Central y del norte de la India, Xuanzang es una fuente
  casi única: fechó, midió y describió yacimientos que después se perdieron. Buena
  parte de las identificaciones modernas —Nālandā, Sārnāth, Kuśinagara, Lumbinī,
  Bāmiyān, Taxila— se apoyan en sus distancias y en sus descripciones. Al mismo tiempo,
  su relato es el de un peregrino con una teología propia: no es neutral, y conviene
  leerlo sabiendo desde dónde mira @wriggins1996.
]

== Qué contiene este informe

El informe reconstruye el itinerario en dos trayectos —ida y regreso—, explica las
etapas por regiones y presenta dieciséis fichas de los sitios más significativos,
con su fotografía actual, sus coordenadas y lo que Xuanzang vio en ellos. Acompaña al
texto un archivo #mono[ruta-xuanzang.gpx] con cincuenta y seis puntos y dos trayectos,
que puede abrirse en cualquier visor de mapas, y dos mapas esquemáticos generados a
partir de esos mismos datos.

== Advertencia sobre el trazo

Ninguna reconstrucción de este viaje es un GPS. Las fuentes dan secuencias de reinos,
distancias en #emph[li] y descripciones de caminos, no coordenadas. Los puntos de este
informe corresponden a las ciudades o yacimientos actuales; el trazo que los une es una
línea recta entre etapas y no representa la ruta real de la caravana. En los tramos de
montaña —el paso de Bedel, el Hindu Kush, los Pamires— la distancia real era mucho
mayor que la línea dibujada. El archivo GPX lleva este aviso en sus metadatos.

== Cronología esencial

#v(2mm)
#set text(size: 9.4pt)
#table(
  columns: (16mm, 1fr),
  stroke: none,
  inset: (x: 2pt, y: 3.4pt),
  align: (left, left),
  table.hline(stroke: 1pt + oro),
  [#text(font: sans, weight: "bold", fill: marron)[Año]], [#text(font: sans, weight: "bold", fill: marron)[Suceso]],
  table.hline(stroke: 0.4pt + rgb("#D8D2C4")),
  [602], [Nace en Goushi, cerca de Luoyang, en el seno de una familia de letrados.],
  [614], [Es ordenado novicio; destacan sus dotes para el estudio del Abhidharma.],
  [622], [Recibe la ordenación completa. La guerra civil lo lleva a Sichuan y después a Chang'an.],
  [629], [Sale de Chang'an sin permiso imperial. Cruza el Yumen Guan y atraviesa el Gobi.],
  [630], [Hami, Gaochang, Kucha; cruza el paso de Bedel y se entrevista con el kagan de los turcos occidentales en Suyab.],
  [630-631], [Samarcanda, Termez, Balkh. Estudia en Bactriana con Prajñāgupta.],
  [632], [Bāmiyān, Kapiśa, Gandhāra; cruza el Khyber y entra en la India.],
  [633-634], [Pasa cerca de dos años en Cachemira; recorre el Punjab hasta Jālandhara.],
  [634-637], [Peregrina por los lugares santos: Mathurā, Kanyākubja, Śrāvastī, Lumbinī, Kuśinagara, Sārnāth, Vārāṇasī, Bodh Gayā, Rājagṛha.],
  [637], [Llega a Nālandā; estudia con Śīlabhadra.],
  [638-642], [Viaja por el este y el sur de la India: Champā, Kāmarūpa, Samataṭa, Amarāvatī, Kāñcīpura, Ajantā.],
  [643], [Asamblea de Kanyākubja y distribución de limosnas en Prayāga; parte hacia el noroeste.],
  [644], [Cruza los Pamires, pierde parte de los manuscritos; siete meses en Khotan.],
  [645], [Entra en Chang'an el séptimo día de la primera luna. Es recibido por Taizong.],
  [646], [Redacta el #emph[Da Tang Xiyu Ji] por encargo imperial.],
  [664], [Muere en el monasterio de Yuhua, en Chang'an, tras traducir setenta y cinco obras.]
)

#v(1.5mm)
#text(font: sans, size: 8.4pt, fill: ceniza)[
  Fechas según @watters1904, @wriggins1996 y @britannica. Las discrepancias se comentan
  en la nota metodológica.
]

// ================= 2. LA IDA =================
= La ida: de Chang'an al Ganges

== El corredor de Hexi

La primera parte del viaje es la de un fugitivo. Xuanzang baja por el valle del Wei
hasta Qinzhou y Lanzhou, y en Liangzhou predica con tal éxito que el gobernador,
sospechando que quiere pasar al oeste, ordena vigilarlo. Escapa de noche y llega a
Guazhou, la última población del imperio. Allí encuentra un guía que conoce los
senderos del desierto y un caballo viejo que, según la biografía, había recorrido el
camino muchas veces.

El paso del Yumen Guan y la travesía del Gobi son el episodio más célebre de esta
etapa. Xuanzang pierde su odre de agua, vaga durante días y está a punto de morir.
Solo se salva porque el caballo, al que no logra levantar del suelo, echa a andar por
su cuenta hacia un manantial. La biografía lo cuenta como una intervención del
bodhisattva Avalokiteśvara; el informe oficial, más sobrio, lo resume en pocas
líneas @huili1995 @beal1884.

== Hami, Gaochang y el Tarim

En Hami lo acogen tres monjes chinos. El rey de Gaochang, Qu Wentai, le envía una
invitación y lo recibe en Turpan con tal veneración que intenta retenerlo para
convertirlo en la máxima autoridad religiosa de su reino. Xuanzang se niega, el rey
insiste y amenaza; el monje responde con una huelga de hambre de tres días. El
episodio termina con un pacto: el rey lo deja marchar con provisiones, cartas de
presentación para todos los soberanos del camino y la promesa de volver tres años a
predicar en Gaochang a la vuelta. Cuando regrese, en 644, el reino ya no existirá: los
Tang lo han anexionado y Qu Wentai ha muerto.

De Gaochang sigue por Karasahr y Kucha, dos reinos de cultura india y lengua
indoeuropea, y por Aksu, hasta la gran barrera de la Tian Shan. El paso de Bedel, a
más de cuatro mil metros, le cuesta buena parte de la caravana: el relato habla de
ventiscas, de nieve que no funde y de hombres y animales que caen @beal1884.

== La estepa, la Sogdiana y el Oxus

Al otro lado de las montañas espera el lago Issyk-Kul, que los viajeros llamaban
«lago caliente» porque nunca se hiela, y después Suyab, la capital de los turcos
occidentales @unesco @wriggins1996. Allí el kagan Tong Yabghu lo recibe en su campamento. Es una de las
escenas mejor dibujadas del viaje: el soberano vestido de seda verde, el cabello
suelto atado con una banda de un metro, doscientos oficiales alrededor con las trenzas
trenzadas. Como Xuanzang no bebe vino, le ofrecen jugo de uva, y el kagan le asigna
un intérprete para el resto del camino.

#quote[
  «Viajando quinientos #emph[li] al noroeste del Gran Lago Claro se llega a la ciudad
  del río Suye. La ciudad tiene seis o siete #emph[li] de circuito, y en ella conviven
  mercaderes de diversos países.» \
  — Xuanzang, #emph[Da Tang Xiyu Ji], libro I, en la traducción de
  #cite(<beal1884>, form: "prose").
]

Después vienen Talas, Chach y Samarcanda. La Sogdiana es un mundo de ciudades
comerciales y de religiones mezcladas: Xuanzang encuentra los templos buddhistas
abandonados y a un rey que lo escucha con interés pero no se convierte @sogdians.
Desde allí baja hacia el sur por Kesh y la Puerta de Hierro, cruza el Oxus y llega a
Termez, donde cuenta más de mil monjes, y a Balkh, el gran centro buddhista de
Bactriana, donde pasa el verano y estudia con el maestro Prajñāgupta @beal1884.

#figure(
  image("../figuras/mapa-ruta.svg", width: 100%),
  caption: [
    De Chang'an a Nālandā y vuelta. En ocre, la ida (629-637); en azul, el regreso
    (643-645). El trazo une etapas documentadas y no reproduce el camino real. Los
    sitios del sur de la India figuran en la figura 3. Fuente: elaboración propia a
    partir de los datos del archivo GPX.
  ],
)

== El Hindu Kush y el Gandhāra

La ruta hacia la India atraviesa el Hindu Kush. En Bāmiyān, Xuanzang ve los dos
grandes Buddhas tallados en la roca —de treinta y cinco y cincuenta y tres metros— y una
comunidad de miles de monjes que vivía en las grutas del valle. Describe también un
Buddha yacente de más de trescientos metros, hoy perdido, y el gran #emph[nirvāṇa] del
Buddha del pasado que la tradición situaba allí. Las dos estatuas fueron voladas por
los talibanes en 2001; el relato de Xuanzang es una de las descripciones antiguas más
completas que se conservan @beal1884 @watters1904.

Tras Kapiśa, Adināpura y el paso de Khyber, entra en Gandhāra. Es un país en
decadencia: Peshawar ha perdido su antiguo esplendor y los monasterios se vacían. Aun
así, Xuanzang visita la gran estupa de Kaniṣka y describe su relicario de madera y su
escalera de trece tramos. En Taxila, la ciudad universitaria que había florecido cinco
siglos antes, encuentra ruinas y pocos monjes.

#figure(
  image("../figuras/afrasiab_mural.jpg", width: 62%),
  caption: [
    Detalle de la «pintura de los embajadores» de Afrasiab (Samarcanda), hacia 650:
    una embajada extranjera, quizá la de los propios Tang, llega ante el rey Varkhuman.
    Es casi exactamente contemporánea del paso de Xuanzang por la ciudad. Dominio público.
  ],
)

== Cachemira y la llanura del Ganges

Xuanzang pasa cerca de dos años en Cachemira, donde estudia con Vinayaprabha y copia
textos, entre ellos el #emph[Yogācārabhūmi]. De allí baja al Punjab, en Jālandhara,
y entra en la llanura indogangética, el territorio donde transcurrió la vida del
Buddha histórico.

Su recorrido por los lugares santos puede seguirse casi punto por punto en el
#emph[Da Tang Xiyu Ji]: Mathurā y sus veinte monasterios, Kanyākubja, la capital de
Harṣavardhana, Śrāvastī —encontrada desierta, con «solo algunos monjes entre las
ruinas»—, Kapilavastu, Lumbinī, Kuśinagara, Vaiśālī, Sārnāth y Vārāṇasī. En Bodh Gayā
describe el templo, la valla de piedra y las estupas de Aśoka; en Rājagṛha, el monte
Vulture y los muros de la capital de Magadha @beal1884 @julien1857.

La precisión de estas descripciones fue decisiva para la arqueología del siglo XIX:
cuando Alexander Cunningham buscaba los lugares de la vida del Buddha, las distancias
y los puntos cardinales de Xuanzang fueron su guía principal @watters1904.

// ================= 3. NĀLANDĀ =================
= Los años de Nālandā

A comienzos de 637 Xuanzang llega a Nālandā, el gran monasterio-universidad del norte
de la India. Allí permanecerá, con interrupciones, hasta 643. La descripción que hace
del lugar es la más completa que conservamos de una institución que llegó a albergar a
miles de monjes y estudiantes:

#quote[
  «Los monjes, que son muchos centenares, estudian la doctrina del Gran Vehículo y
  también las dieciocho escuelas del Pequeño Vehículo. […] El edificio es majestuoso y
  bello; las torres y los pabellones se elevan como montañas.» \
  — Xuanzang, #emph[Da Tang Xiyu Ji], libro X, paráfrasis de la traducción de
  #cite(<beal1884>, form: "prose").
]

En Nālandā estudia con Śīlabhadra, un maestro ya anciano de la escuela yogācāra, y
llega a dominar el sánscrito hasta el punto de enseñar él mismo y de componer obras
en esa lengua. Participa en debates públicos y, según la biografía, derrota a
adversarios que querían desacreditar a los buddhistas mahāyāna @iep @huili1995.

Los restos que hoy se visitan —los ladrillos rojos del conjunto monástico, la estupa
de Sāriputta y el templo número 3— corresponden en su mayor parte a una fase posterior,
de los siglos VIII y IX. Xuanzang vio una ciudad monástica más modesta, pero ya enorme,
que fue destruida en el siglo XII y redescubierta por la arqueología británica en el
XIX.

// ================= 4. LA INDIA DEL SUR =================
= Los viajes por el este y el sur

Entre 638 y 642 Xuanzang no está quieto. Recorre el este de la India —Champā, en la
orilla del Ganges, el reino de Kāmarūpa, en el valle del Brahmaputra, y el delta de
Samataṭa— y después baja hacia el sur. Visita Amarāvatī, en el delta del Krishna,
donde estudia el Abhidharma, y llega a Kāñcīpura, la capital de los Pallava. Allí
piensa embarcar hacia Sri Lanka, pero la noticia de la muerte del rey y de una
hambruna lo hacen desistir @beal1884.

El regreso hacia el norte lo lleva por la costa occidental. La tradición identifica
con las grutas de Ajantā el monasterio excavado en la roca que Xuanzang describe sin
haber estado allí; los especialistas discuten si lo visitó o si recogió el testimonio
de otros viajeros. En cualquier caso, el conjunto de sus descripciones de la India del
siglo VII —desde el Punjab hasta el Decán— no tiene equivalente en ninguna otra
fuente @waley1952.

#figure(
  image("../figuras/mapa-india.svg", width: 100%),
  caption: [
    Detalle de la llanura del Ganges y del sur. Los sitios del recorrido meridional
    (638-642) figuran como puntos, sin trazo: la secuencia exacta de esa gira no está
    fijada con seguridad. Fuente: elaboración propia.
  ],
)

// ================= 5. EL REGRESO =================
= El regreso: de Kanyākubja a Chang'an

En 643, Harṣavardhana organiza en Kanyākubja una gran asamblea buddhista y una
distribución de limosnas en Prayāga que dura setenta y cinco días. Xuanzang asiste a
ambas y recibe una escolta para el viaje de vuelta. La biografía describe la despedida
como un acontecimiento multitudinario: reyes, monjes y gente común acompañan al
peregrino hasta las afueras de la ciudad @grousset2007 @huili1995.

El camino de regreso repite el del Gandhāra y el Khyber, pero cambia en el tramo
central: en lugar de volver por la Sogdiana, Xuanzang sube por Bactriana hacia el
Oxus superior, cruza el corredor de Wakhan y atraviesa los Pamires. Es la parte más
dura del viaje. En las montañas muere el elefante que llevaba parte de la carga, y con
él se pierden manuscritos que el peregrino había reunido durante años. Un accidente
anterior, en el Indo, había destruido otros.

En Tashkurgan sale de los Pamires y entra en la cuenca del Tarim. Pasa por Kashgar y
Yarkand, y en Khotan se queda siete meses: traduce, ordena su colección y envía una
carta al emperador Taizong explicando quién es y pidiendo permiso para volver. La
respuesta tarda meses. Cuando llega, Taizong no solo lo perdona: le ordena venir a la
capital y envía funcionarios a recibirlo @chinaproject.

La última etapa, por Niya y Dunhuang, la hace ya como huésped del imperio. Entra en
Chang'an el séptimo día de la primera luna de 645. La ciudad entera sale a recibirlo,
y los manuscritos, las estatuas y las reliquias se depositan en el monasterio de
Hongfu.

// ================= 6. FICHAS =================
= Los sitios, uno por uno

Las fichas que siguen no siguen el orden del viaje, sino el de la geografía: de
oriente a occidente y de allí al Ganges. Cada una indica el topónimo antiguo, la
localización actual, las coordenadas y un resumen de lo que Xuanzang vio @beal1884.
Las coordenadas se contrastaron con las entradas de @wikipedia sobre cada sitio.

#v(2mm)
#set text(size: 9.2pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8mm,
  row-gutter: 9mm,

  ficha(
    "../figuras/changan.jpg",
    "Chang'an",
    "Chang'an · Xi'an, Shaanxi",
    "34,2611° N · 108,9422° E",
    [Capital de los Tang y punto de partida. La pagoda del Ganso Salvaje, construida
    en 652 para guardar los manuscritos traídos de la India, sigue en pie en el
    recinto del monasterio de Da Ci'en, donde Xuanzang trabajó como traductor hasta su
    muerte.],
  ),

  ficha(
    "../figuras/dunhuang.jpg",
    "Dunhuang",
    "Dunhuang · Gansu",
    "40,1411° N · 94,6639° E",
    [Puerta de entrada y salida del imperio. En las grutas de Mogao, a las afueras de
    la ciudad, se conserva un mural del siglo VIII que representa a Xuanzang de
    regreso, con la carga de manuscritos y un elefante.],
  ),

  ficha(
    "../figuras/gaochang.jpg",
    "Gaochang",
    "Gaochang · Turpan, Xinjiang",
    "42,8531° N · 89,5294° E",
    [El rey Qu Wentai intentó retenerlo y Xuanzang respondió con una huelga de hambre.
    Las ruinas de la ciudad, abandonada en el siglo XIV, conservan el trazado de las
    murallas, el palacio y los templos.],
  ),

  ficha(
    "../figuras/kizil.jpg",
    "Kucha",
    "Kuci · Kuqa, Xinjiang",
    "41,7178° N · 82,9622° E",
    [Centro del buddhismo del Tarim. En las grutas de Kizil, a unos setenta kilómetros
    de la ciudad, se conservan pinturas murales de los siglos VI y VII, del mismo
    horizonte cultural que Xuanzang describe al pasar.],
  ),

  ficha(
    "../figuras/issykkul.jpg",
    "Lago Issyk-Kul",
    "Qingchi · Kirguistán",
    "42,4167° N · 77,2500° E",
    [«Lago caliente», porque no se hiela pese a la altura. Xuanzang lo bordea por la
    orilla meridional camino de Suyab, tras cruzar el paso de Bedel.],
  ),

  ficha(
    "../figuras/samarcanda.jpg",
    "Samarcanda",
    "Samarkand · Uzbekistán",
    "39,6547° N · 66,9758° E",
    [Capital de la Sogdiana. En el yacimiento de Afrasiab, Xuanzang habría visto los
    palacios cuyas paredes conservan la «pintura de los embajadores», y los monasterios
    buddhistas ya abandonados que describe en el libro I.],
  ),

  ficha(
    "../figuras/bamiyan.jpg",
    "Bāmiyān",
    "Bāmīyān · Afganistán",
    "34,8250° N · 67,8333° E",
    [Los dos grandes Buddhas de los acantilados, de 35 y 53 metros, destruidos en 2001.
    Xuanzang describe el valle, los monasterios y un Buddha yacente de proporciones
    colosales, hoy desaparecido.],
  ),

  ficha(
    "../figuras/taxila.jpg",
    "Tākṣaśilā",
    "Taxila · Punyab, Pakistán",
    "33,7458° N · 72,7875° E",
    [La gran ciudad universitaria del Gandhāra, ya en ruinas en el siglo VII. Xuanzang
    visita la estupa de Dharmarājika y los monasterios del valle, y describe la
    decadencia del buddhismo en la región.],
  ),

  ficha(
    "../figuras/peshawar.jpg",
    "Puruṣapura",
    "Peshawar · Pakistán",
    "34,0144° N · 71,5675° E",
    [Capital de Gandhāra. Xuanzang describe la estupa de Kaniṣka —uno de los mayores
    monumentos buddhistas de la antigüedad— y el monasterio que la rodeaba, hoy
    identificados en el yacimiento de Shah-ji-ki-Dheri.],
  ),

  ficha(
    "../figuras/sravasti.jpg",
    "Śrāvastī",
    "Sāvatthī · Uttar Pradesh",
    "27,5100° N · 82,0450° E",
    [Capital de Kosala y lugar del monasterio de Jetavana, donde el Buddha pasó muchas
    temporadas de lluvias. Xuanzang la encuentra desierta; hoy quedan la estupa de
    Aṅgulimāla y los muros del monasterio.],
  ),

  ficha(
    "../figuras/lumbini.jpg",
    "Lumbinī",
    "Lumbinī · Nepal",
    "27,4833° N · 83,2761° E",
    [Lugar del nacimiento del Buddha. Xuanzang ve el pilar de Aśoka, el estanque y el
    árbol sagrado, y su testimonio contribuyó a fijar la identificación del sitio en el
    siglo XIX.],
  ),

  ficha(
    "../figuras/kushinagar.jpg",
    "Kuśinagara",
    "Kusinārā · Uttar Pradesh",
    "26,7400° N · 83,8890° E",
    [Lugar del parinibbāna. Xuanzang describe la estupa, el bosque de sālas y el río
    donde el Buddha se bañó por última vez. La estatua yacente actual es muy posterior,
    del siglo VI.],
  ),

  ficha(
    "../figuras/vaishali.jpg",
    "Vaiśālī",
    "Vesālī · Bihar",
    "25,9900° N · 85,1300° E",
    [Sede del segundo concilio buddhista. Xuanzang ve el pilar de Aśoka coronado por un
    león y la estupa donde se anunció el parinibbāna. Los restos del pilar siguen en
    pie.],
  ),

  ficha(
    "../figuras/sarnath.jpg",
    "Sārnāth",
    "Isipatana · Uttar Pradesh",
    "25,3780° N · 83,0251° E",
    [Parque de las Gacelas, donde el Buddha pronunció el primer sermón. Xuanzang
    describe la gran estupa Dhamek —hoy el edificio más visible del sitio— y un
    monasterio con mil quinientos monjes.],
  ),

  ficha(
    "../figuras/bodhgaya.jpg",
    "Bodh Gayā",
    "Buddhagayā · Bihar",
    "24,6950° N · 84,9925° E",
    [Lugar de la iluminación, bajo el árbol de la Bodhi. Xuanzang describe el templo,
    la valla de piedra y las estupas de Aśoka; el templo actual del Mahābodhi conserva
    la silueta que él vio.],
  ),

  ficha(
    "../figuras/nalanda.jpg",
    "Nālandā",
    "Nālandā · Bihar",
    "25,1367° N · 85,4439° E",
    [El gran monasterio-universidad donde Xuanzang estudió casi seis años. Los ladrillos
    rojos del conjunto, con el templo número 3 y la estupa de Sāriputta, son el
    testimonio más elocuente de la institución que describe.],
  ),
)

// ================= 7. EL GPX =================
= El archivo GPX

El itinerario se entrega también como archivo geográfico: #mono[ruta-xuanzang.gpx],
en formato GPX 1.1, el estándar que leen los visores de mapas, los receptores GPS y
las aplicaciones de senderismo.

#v(2mm)
#set text(size: 9.4pt)
#table(
  columns: (34mm, 1fr),
  stroke: none,
  inset: (x: 2pt, y: 3pt),
  align: (left, left),
  table.hline(stroke: 1pt + oro),
  [#text(font: sans, weight: "bold", fill: marron)[Elemento]],
  [#text(font: sans, weight: "bold", fill: marron)[Contenido]],
  table.hline(stroke: 0.4pt + rgb("#D8D2C4")),
  [Puntos (#mono[wpt])], [56, uno por sitio, con nombre antiguo, localización actual, año y descripción.],
  [Trayecto de ida], [42 puntos, de Chang'an a Nālandā (629-637).],
  [Trayecto de regreso], [22 puntos, de Nālandā a Chang'an (643-645).],
  [Metadatos], [Título, autor, fecha y un aviso sobre el carácter esquemático del trazo.],
)

#v(3mm)
== Cómo abrirlo

El archivo puede cargarse en Organic Maps, OsmAnd, QGIS, Google Earth, Garmin BaseCamp
o en cualquier visor web de GPX. Al abrirlo conviene activar la capa de puntos y no
solo la línea: los puntos llevan la información histórica; la línea es únicamente una
guía de lectura.

#v(2mm)

#destacado[
  #text(font: sans, size: 9pt, weight: "bold", fill: marron)[Qué no es este archivo] \
  No es un track registrado ni una reconstrucción del camino real. Las distancias
  entre puntos son líneas rectas; en los tramos de montaña, el recorrido efectivo era
  mucho más largo. Las coordenadas corresponden a los yacimientos o ciudades actuales,
  que en varios casos no coinciden exactamente con los del siglo VII.
]

== Cómo se generó

Los datos viven en un único archivo, #mono[datos/ruta.json], que contiene los sitios,
sus coordenadas y la lista ordenada de etapas de cada trayecto. Tres scripts de Python
—sin dependencias externas— producen el GPX y los dos mapas SVG:

#v(1mm)
#set text(size: 9pt)
#table(
  columns: (1fr, 1fr),
  stroke: none,
  inset: (x: 2pt, y: 3pt),
  [ #mono[scripts/gen_gpx.py] ], [ genera #mono[ruta-xuanzang.gpx] ],
  [ #mono[scripts/gen_mapa.py] ], [ genera los SVG de los mapas ],
  [ #mono[scripts/bajar_fotos.py] ], [ descarga las fotografías y sus créditos ],
)

#v(3mm)
#set text(size: 10pt)
Los scripts se ejecutan con #mono[uv run python scripts/…], de modo que usan siempre
el entorno del proyecto.

// ================= 8. NOTA METODOLÓGICA =================
= Nota metodológica y límites

== Qué está documentado y qué se reconstruye

La sucesión de reinos y ciudades proviene del #emph[Da Tang Xiyu Ji] y de la
biografía de Huili y Yancong. La asignación de cada topónimo antiguo a una localidad
moderna procede de la erudición de los siglos XIX y XX —Beal, Watters, Cunningham,
Waley— y en varios casos sigue siendo discutida. Son especialmente inseguras la
identificación de Kapilavastu (Piprahwa o Tilaurakot), la de la Puerta de Hierro y la
del lugar exacto del campamento del kagan en Suyab. El propio carácter del texto
—registro oficial encargado por el emperador, no diario de viaje— es objeto de
debate @deeg2012.

Los mapas de otras reconstrucciones discrepan entre sí en varios tramos, sobre todo en
el Hindu Kush y en el recorrido meridional @googlearts @worldhistorycommons. La
traducción inglesa de Beal, base de varias citas de este informe, está transcrita en
@silkroad.

== Las fechas

La cronología tiene dos problemas conocidos. El primero es el año de la salida: las
fuentes antiguas dudan entre 627 y 629, y la mayoría de los estudios modernos acepta
629. El segundo es la duración de la estancia en Nālandā: los cálculos oscilan entre
los cinco y los diez años, según cómo se cuenten los viajes intermedios. En este
informe se sigue la cronología más difundida, que sitúa la llegada a Nālandā a
comienzos de 637 y la partida en 643.

== Las cifras de Xuanzang

Sus distancias están en #emph[li], una unidad cuya equivalencia varía con la época y
la región. Los «cien mil li» que a veces se citan no deben tomarse como una medida
física. Las descripciones de distancias entre sitios son útiles como indicación
relativa, no como dato métrico.

== Las imágenes

Las fotografías muestran los sitios en la actualidad, no lo que Xuanzang vio. Varias
corresponden a ruinas, a reconstrucciones o a edificios muy posteriores. Cada imagen
lleva su crédito y su licencia en el apartado siguiente, y procede de Wikimedia
Commons.

// ================= 9. BIBLIOGRAFÍA =================
// La lista se genera desde datos/xuanzang.bib. El estilo Chicago autor-fecha produce
// una sola secuencia alfabética; las citas del cuerpo enlazan con su entrada mediante
// las claves del archivo (por ejemplo @beal1884).
#set par(hanging-indent: 0pt, justify: false)
#set text(size: 9.4pt)
#show link: it => text(fill: typst-teal, it)

// `title: none` evita que Typst cree una cabecera propia sin numerar: el título se
// declara aquí como encabezado normal y así entra en el índice como el capítulo 9.
= Bibliografía

#bibliography(
  "../datos/xuanzang.bib",
  style: "chicago-author-date",
  title: none,
)

== Nota sobre las búsquedas

La documentación en línea se limitó a cinco consultas de búsqueda, dedicadas al
itinerario de ida, al de regreso, a la bibliografía, a los sitios de peregrinación y a
la identificación de Suyab. Las coordenadas y las imágenes se obtuvieron después por
consulta directa a las API de Wikipedia y Wikimedia Commons. El trazado del itinerario
practicable procede de la API pública de ruteo BRouter, sobre datos de OpenStreetMap:
no son búsquedas, sino consultas de datos, y quedan almacenadas en
#mono[datos/rutas-osm.json] para no repetirlas.

// ================= 10. CRÉDITOS =================
= Créditos de las imágenes

Todas las fotografías proceden de Wikimedia Commons y se reproducen con su licencia
original. La indicación siguiente sigue el orden de aparición en el informe.

#v(2mm)
#set text(size: 8.6pt)
#set par(justify: false, hanging-indent: 0mm)
#let credito(nombre, autor, licencia) = [
  #text(font: sans, weight: "bold", size: 9pt, fill: marron)[#nombre] \
  #autor · #licencia
  #v(1.7mm)
]

#credito("Retrato de Xuanzang con un asistente", "Anónimo, Japón, ss. XIV-XV. The Metropolitan Museum of Art", "CC0 / dominio público")
#credito("Pagoda del Ganso Salvaje, Xi'an", "Wikimedia Commons", "CC BY-SA 3.0")
#credito("Grutas de Mogao, Dunhuang", "Wikimedia Commons", "CC BY-SA 3.0")
#credito("Ruinas de Gaochang, Turpan", "Wikimedia Commons", "CC BY-SA 2.5 ES")
#credito("Complejo de las grutas de Kizil", "Wikimedia Commons", "CC BY-SA 4.0")
#credito("Lago Issyk-Kul", "Wikimedia Commons", "CC BY-SA 4.0")
#credito("Ruinas de Afrasiab, Samarcanda", "Khusen Rustamov", "CC BY-SA 4.0")
#credito("«Pintura de los embajadores», Afrasiab", "Anónimo, hacia 650. Museo de Afrasiab", "Dominio público")
#credito("Buddhas de Bāmiyān", "Wikimedia Commons", "CC BY 4.0")
#credito("Estupa de Dharmarājika, Taxila", "Wikimedia Commons", "CC BY-SA 4.0")
#credito("Estupa de Shah-ji-ki-Dheri, Peshawar", "Wikimedia Commons", "Dominio público")
#credito("Jetavana, Śrāvastī", "Wikimedia Commons", "CC BY-SA 2.5")
#credito("Templo de Māyādevī, Lumbinī", "Wikimedia Commons", "CC BY-SA 4.0")
#credito("Templo del Parinirvāṇa, Kuśinagara", "Wikimedia Commons", "CC BY-SA 2.5")
#credito("Pilar de Aśoka, Vaiśālī", "Wikimedia Commons", "CC BY-SA 4.0")
#credito("Estupa Dhamek, Sārnāth", "Wikimedia Commons", "CC BY-SA 3.0")
#credito("Templo del Mahābodhi, Bodh Gayā", "Bpilgrim", "CC BY-SA 2.5")
#credito("Templo n.º 3, Nālandā", "Wikimedia Commons", "CC BY-SA 4.0")

#set par(justify: true)
#text(size: 8.6pt, fill: ceniza)[
  Autores y licencias completas en #mono[figuras/creditos.json].
]

// ================= CONTRAPORTADA =================
#pagebreak()
#set page(margin: 0pt, header: none, footer: none)
#place(
  center + horizon,
  block(width: 110mm, align(center)[
    #text(font: sans, size: 9pt, fill: marron, tracking: 0.2em)[SUMEDHĀRĀMA]
    #v(6mm)
    #line(length: 20mm, stroke: 0.8pt + oro)
    #v(6mm)
    #text(font: sans, size: 9pt, fill: ceniza)[
      «Si hubiera de morir en el camino, moriré; pero no volveré sin haber visto la India.»
    ]
    #v(3mm)
    #text(font: sans, size: 8pt, fill: ceniza)[Xuanzang, al salir de Chang'an, 629]
    #v(10mm)
    #text(font: sans, size: 8pt, fill: ceniza)[www.sumedharama.pt]
  ]),
)
