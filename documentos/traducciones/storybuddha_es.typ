// La historia de Buddha — Libro de texto ilustrado
// Traducción al español con estética Forest Sangha (Typst 0.10.0)

// --- Paleta de colores Forest Sangha ---
#let fs-gold = rgb("#C58E00")       // Marrón claro: títulos, encabezados y cabecera
#let fs-dark-brown = rgb("#AD7121") // Marrón oscuro: acentos, marcos y énfasis
#let fs-ash = rgb("#5A5D5A")        // Ceniza: texto principal
#let fs-ivory = rgb("#EFEFEF")      // Marfil: fondo de bloques destacados / citas
#let fs-teal = rgb("#239dad")       // Color secundario: enlaces y referencias

// --- Helper para formatear números de capítulo en dos dígitos (01..93) ---
#let pad2(n) = {
  let s = str(n)
  if s.len() < 2 { "0" + s } else { s }
}

// --- Función reutilizable para cada capítulo (una página por capítulo) ---
#let capitulo(num, titulo, cuerpo) = {
  pagebreak(weak: true)
  heading(level: 1)[#num. #titulo]
  v(0.35em)
  align(center)[
    #box(
      stroke: 0.75pt + fs-dark-brown,
      inset: 5pt,
      radius: 2pt,
      fill: white,
      image("images/cap_" + pad2(num) + ".png", height: 14.4cm, fit: "contain"),
    )
  ]
  v(0.55em)
  block(width: 100%)[
    #set par(justify: true, leading: 0.72em)
    #text(fill: fs-dark-brown, weight: "bold")[#num.] #cuerpo
  ]
}

// --- Configuración global del documento ---
#set document(
  title: "La historia de Buddha — Libro de texto ilustrado",
  author: "Buddha Dharma Education Association Inc. (Traducción al español)",
)

#set text(
  font: ("Alegreya Sans", "DejaVu Sans"),
  size: 11pt,
  fill: fs-ash,
  lang: "es",
)

#show link: set text(fill: fs-teal)
#show emph: set text(fill: fs-dark-brown)

#show heading.where(level: 1): it => {
  align(center)[
    #text(
      size: 14.5pt,
      weight: "bold",
      fill: fs-gold,
      tracking: 0.03em,
    )[#it.body]
  ]
}

// ============================================================================
// PORTADA (sin cabecera ni número de página)
// ============================================================================
#set page(paper: "a4", margin: (x: 2.2cm, y: 2.0cm), fill: white)

#v(1.2cm)

#align(center)[
  #text(size: 10pt, fill: fs-dark-brown, tracking: 0.14em)[
    ESTUDIOS BUDDHISTAS DE BUDDHANET
  ]
  #v(0.5cm)
  #text(size: 30pt, weight: "bold", fill: fs-gold)[
    La historia de Buddha
  ]
  #v(0.25cm)
  #text(size: 15pt, fill: fs-dark-brown)[
    Libro de texto ilustrado
  ]
  #v(0.35cm)
  #line(length: 45%, stroke: 1pt + fs-gold)
  #v(0.45cm)
  #text(size: 11pt, fill: fs-ash)[
    Para estudiantes de primaria · Texto con ilustraciones lineales
  ]
]

#v(1.1cm)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 12pt,
  box(stroke: 0.8pt + fs-dark-brown, inset: 4pt, fill: white, image("images/triptych_1.png")),
  box(stroke: 0.8pt + fs-dark-brown, inset: 4pt, fill: white, image("images/triptych_2.png")),
  box(stroke: 0.8pt + fs-dark-brown, inset: 4pt, fill: white, image("images/triptych_3.png")),
)

#v(1.4cm)

#align(center)[
  #block(
    fill: fs-ivory,
    inset: 14pt,
    radius: 4pt,
    width: 85%,
  )[
    #text(size: 10pt, fill: fs-ash)[
      *Obra original:* _Story of the Buddha — Illustrated Text Book_ \
      Copyright © Buddha Dharma Education Association Inc., Sídney, Australia \
      #link("https://www.buddhanet.net")[www.buddhanet.net] · #link("mailto:bdea@buddhanet.net")[bdea\@buddhanet.net]
      #v(0.35em)
      *Traducción al español y maquetación:* Edición de estudio con términos en Pali con diacríticos \
      Para distribución gratuita
    ]
  ]
]

// ============================================================================
// PÁGINAS PRELIMINARES (numeración romana + cabecera Forest Sangha)
// ============================================================================
#pagebreak()

#set page(
  paper: "a4",
  margin: (x: 2.2cm, y: 2.1cm),
  fill: white,
  numbering: "i",
  header: align(right, text(size: 8.5pt, fill: fs-gold, tracking: 0.08em)[Forest Sangha]),
)

#counter(page).update(1)

#v(0.6cm)
#align(center)[
  #text(size: 16pt, weight: "bold", fill: fs-gold)[
    Aprendizaje del Buddhismo en línea
  ]
]
#v(0.6cm)

#set par(justify: true, leading: 0.72em)

Este material educativo buddhista forma parte del curso en línea de BuddhaNet:

#v(0.3em)
#block(
  fill: fs-ivory,
  inset: 12pt,
  radius: 4pt,
  width: 100%,
)[
  #align(center)[
    #text(size: 12pt, weight: "bold", fill: fs-dark-brown)[
      «Estudios Buddhistas para estudiantes de primaria»
    ]
    #v(0.3em)
    Disponible en el sitio web de Buddha Dharma Education Association: \
    #link("https://www.buddhanet.net")[www.buddhanet.net] \
    Enlace directo: #link("http://www.buddhanet.net/e-learning/buddhism/primary.htm")[http://www.buddhanet.net/e-learning/buddhism/primary.htm]
  ]
]
#v(0.4em)

Se trata de un curso de formación gradual en el Buddhismo para los jóvenes. Se pone énfasis en Buddha como ejemplo, su enseñanza (_Dhamma_) y la aplicación de las enseñanzas a la vida cotidiana. El curso incluye una sección sobre «Meditación guiada para estudiantes de primaria», disponible también como libro electrónico de BuddhaNet.

#v(1.2cm)
#line(length: 100%, stroke: 0.5pt + fs-ivory)
#v(0.8cm)

#align(center)[
  #text(size: 10pt)[
    *Buddha Dharma Education Association Inc.* \
    P.O. Box K1020 Haymarket, Sydney NSW 2000 Australia \
    Sitio web: #link("https://www.buddhanet.net")[www.buddhanet.net] \
    Correo electrónico: #link("mailto:bdea@buddhanet.net")[bdea\@buddhanet.net]
  ]
  #v(0.8em)
  #text(size: 9.5pt, fill: fs-dark-brown)[
    _Imprima este libro en papel tamaño A4, una página por hoja._
  ]
]

// ============================================================================
// ÍNDICE DE CONTENIDOS
// ============================================================================
#pagebreak()

#show outline.entry.where(level: 1): it => {
  v(2pt, weak: true)
  it
}

#outline(
  title: align(center, text(size: 16pt, weight: "bold", fill: fs-gold)[Índice]),
  indent: 0pt,
)

// ============================================================================
// CUERPO: 93 CAPÍTULOS (numeración arábiga desde 1)
// ============================================================================
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#capitulo(1, [El país donde creció Buddha])[
  El protagonista de nuestra historia es el príncipe Siddhattha, el futuro Buddha, quien vivió hace más de 2.500 años. Su padre era el rajá del clan Sākya, el rey Suddhodana, y su madre era la reina Mahāmāyā. Vivían en la India, en una ciudad llamada Kapilavatthu, en las estribaciones del Himalaya.
]

#capitulo(2, [La ciudad de Kapilavatthu])[
  Los padres de Siddhattha pertenecían a la casta guerrera de la India. Vivían en un gran palacio en su capital, Kapilavatthu, bajo las majestuosas montañas del Himalaya. La reina Mahāmāyā era hermosa, inteligente y bondadosa. El rey Suddhodana era honrado y respetado porque gobernaba bien. Ambos eran admirados y queridos por el pueblo al que gobernaban.
]

#capitulo(3, [La reina Mahāmāyā y el rey Suddhodana])[
  Después de muchos años, la reina Mahāmāyā quedó encinta. Tanto ella como su esposo se sintieron muy dichosos por ello. En el día de luna llena del mes de mayo dio a luz a un niño en el parque de Lumbinī, mientras se dirigía a visitar a sus padres. Cinco días después del nacimiento del príncipe, el rey pidió a cinco sabios que eligieran un nombre para su hijo. Lo llamaron Siddhattha. Este nombre significa «aquel cuyos deseos se cumplirán».
]

#capitulo(4, [El fallecimiento de la reina Mahāmāyā])[
  Hubo gran júbilo por el nacimiento del príncipe, pero dos días después de recibir su nombre, la reina Mahāmāyā falleció. Todos quedaron conmocionados y sintieron una profunda tristeza. Mas la persona más afligida era, por supuesto, su esposo el rey Suddhodana. También estaba preocupado, pues sus sabios consejeros habían predicho que, si el príncipe llegaba a ver a un anciano, a un enfermo, a un difunto y a un monje, querría abandonar el palacio y hacerse monje él mismo, en lugar de permanecer como príncipe.
]

#capitulo(5, [Pajāpati Gotamī cuida del príncipe recién nacido])[
  La hermana de la reina, Pajāpati Gotamī, cuidó del pequeño príncipe con tanto amor como si fuera su propio hijo. El príncipe Siddhattha fue un niño sano y feliz. Le gustaba aprender, estudiaba con facilidad y era el más inteligente de su clase y el mejor en los juegos. Era siempre considerado con los demás y muy apreciado entre sus amigos.
]

#capitulo(6, [La bondad amorosa del príncipe])[
  El príncipe era bondadoso con todos. Trataba con suavidad a su caballo y a los demás animales. Por ser príncipe, su vida era muy cómoda y habría podido ignorar los problemas ajenos. Sin embargo, sentía compasión por los demás. Sabía que todas las criaturas —incluidas las personas, los animales y todos los seres vivos— desean ser felices y no quieren sufrir ni sentir dolor.
]

#capitulo(7, [El príncipe protege a una serpiente])[
  Siddhattha ponía siempre cuidado en no hacer nada dañino a ninguna criatura. Le gustaba ayudar a los demás. Por ejemplo, cierto día el príncipe vio a uno de los muchachos de la ciudad golpeando a una serpiente con un palo. Lo detuvo de inmediato y le dijo que no hiciera daño a la serpiente.
]

#capitulo(8, [Rescate de un cisne herido por Devadatta])[
  Un día, Siddhattha jugaba con sus amigos en el jardín del palacio. Uno de los muchachos era su primo, el príncipe Devadatta. Mientras que Siddhattha era amable y bondadoso, Devadatta era cruel por naturaleza y le gustaba matar a otras criaturas. Mientras jugaban, Devadatta disparó a un cisne con su arco y flecha. El ave quedó gravemente herida. Pero Siddhattha cuidó del cisne hasta que sanaron sus heridas. Cuando el cisne estuvo curado, lo dejó volar en libertad.
]

#capitulo(9, [La ceremonia del arado])[
  A Siddhattha le gustaba observar lo que ocurría y reflexionar sobre distintas cosas. Una tarde, su padre lo llevó al Festival Anual del Arado. El rey dio comienzo a la ceremonia guiando la primera yunta de bueyes bellamente engalanados. Siddhattha se sentó bajo un árbol de jambú y observó a todos. Advirtió que, mientras la gente disfrutaba alegremente, los bueyes tenían que trabajar con enorme esfuerzo arando el campo. No parecían en absoluto felices.
]

#capitulo(10, [Contemplando la naturaleza de la vida])[
  Entonces Siddhattha reparó en otras criaturas a su alrededor. Vio a una lagartija comiendo hormigas. Pero pronto llegó una serpiente, atrapó a la lagartija y se la comió. De repente, un ave descendió del cielo, apresó a la serpiente y también esta fue devorada. Siddhattha comprendió que todas esas criaturas podían creer que eran felices por un instante, pero acababan padeciendo sufrimiento.
]

#capitulo(11, [Encuentran a Siddhattha meditando])[
  Siddhattha reflexionó profundamente sobre lo que veía a su alrededor. Comprendió que, aunque él fuera feliz, había mucho sufrimiento en la vida. Así sintió una honda compasión por todas las criaturas. Cuando el rey y las doncellas advirtieron que el príncipe no se hallaba entre la multitud, salieron a buscarlo. Quedaron sorprendidos al encontrar al príncipe sentado con las piernas cruzadas, sumido en profunda meditación.
]

#capitulo(12, [El rey regala un palacio a Siddhattha])[
  El rey no quería que su hijo pensara demasiado en cuestiones profundas de la vida, pues recordaba que los sabios habían predicho que algún día podría querer abandonar el palacio y hacerse monje. Así que, para distraerlo, el rey construyó para Siddhattha un hermoso palacio con un jardín encantador donde entretenerse. Mas esto no impidió que el príncipe siguiera pensando en el sufrimiento y la desdicha que percibía a su alrededor.
]

#capitulo(13, [La prometida de Siddhattha, la princesa Yasodharā])[
  Siddhattha creció hasta convertirse en un joven apuesto y de gran fortaleza. Tenía ya edad de casarse. Para evitar que Siddhattha pensara en abandonar el hogar, el rey Suddhodana concertó su matrimonio con su hermosa prima, la princesa Yasodharā.
]

#capitulo(14, [La prueba de doma del caballo])[
  Siguiendo la antigua tradición, Siddhattha debía demostrar su valentía para ser digno de Yasodharā. En presencia de los padres de ella, se le pidió que domara un caballo salvaje. Siddhattha domó al caballo no golpeándolo, como habrían hecho otros pretendientes, sino hablándole para calmarlo y acariciándolo con suavidad. Yasodharā quiso casarse con el príncipe y con ningún otro. Celebraron su boda en una gran ceremonia. Ambos tenían tan solo dieciséis años.
]

#capitulo(15, [El palacio de los placeres])[
  Para apartar al príncipe de los pensamientos sobre la desdicha o el abandono del hogar, el rey Suddhodana construyó un palacio de placeres para Siddhattha y Yasodharā. Se llamó a bailarinas y cantores para entretenerlos, y solo se permitía la entrada al palacio y a sus jardines a personas jóvenes y sanas. El rey no quería que Siddhattha supiera que todo el mundo enferma, envejece y ha de morir. Pero a pesar de los esfuerzos del rey, el príncipe no era feliz. Quería conocer cómo era la vida de la gente que vivía más allá de los muros del palacio.
]

#capitulo(16, [Las cuatro visiones: la vejez])[
  Finalmente, el rey permitió a Siddhattha realizar breves visitas a las poblaciones cercanas. Fue acompañado por su asistente, Channa. En su primera salida, Siddhattha vio a un anciano de cabellos blancos y rostro arrugado, vestido con harapos. Tal visión lo sorprendió, pues nunca antes había visto a nadie anciano. Channa le explicó que aquel hombre era viejo y que algún día todos llegarían a la vejez. Siddhattha sintió temor ante aquello y pidió a Channa que lo llevara de vuelta a casa. Por la noche no pudo dormir y no dejaba de pensar en la vejez.
]

#capitulo(17, [Las cuatro visiones: la enfermedad])[
  Aunque Siddhattha se sentía atemorizado por la visión de envejecer, deseaba ver más del mundo exterior. En su siguiente visita, vio a un hombre tendido en el suelo gimiendo de dolor. Movido por la compasión, acudió apresurado junto al hombre. Channa le advirtió que aquel hombre estaba enfermo y que todos —incluso las personas nobles como Siddhattha o el rey— podían enfermar.
]

#capitulo(18, [Las cuatro visiones: la muerte])[
  En la tercera visita, Siddhattha y Channa vieron a cuatro hombres que portaban a otro en una parihuela. Channa dijo a Siddhattha que aquel hombre había muerto y que iban a incinerarlo. Añadió también que nadie puede escapar de la muerte y explicó al príncipe que todo el mundo morirá algún día. Al regresar al palacio, Siddhattha siguió meditando sobre lo que había presenciado. Por fin, tomó la firme decisión de hallar un camino que librara del sufrimiento de la vejez, la enfermedad y la muerte.
]

#capitulo(19, [Las cuatro visiones: un monje])[
  Algún tiempo después, mientras el príncipe cabalgaba por el jardín, vio a un hombre vestido con un hábito amarillo. Notó que aquel hombre tenía un aspecto muy sereno y dichoso. Channa le explicó que era un monje. El monje había dejado a su familia y renunciado al deseo de placeres para buscar la liberación del sufrimiento mundano. El príncipe se sintió inspirado al ver al monje y empezó a desear abandonar el hogar para buscar la liberación del mismo modo. Ese mismo día, su esposa dio a luz a un hermoso niño. Pero Siddhattha no pudo alegrarse del todo, aunque amaba al pequeño, porque anhelaba hacerse monje y comprendió que ahora le resultaría más difícil dejar el hogar.
]

#capitulo(20, [Apartándose de las bailarinas])[
  Desde el día en que decidió que quería dejar el palacio, el príncipe perdió todo interés en contemplar a las bailarinas y en otros placeres semejantes. En lugar de ello, no cesaba de pensar en cómo liberarse a sí mismo y a los demás de la enfermedad, la vejez y la muerte. Finalmente, resolvió que debía abandonar el palacio y a su familia y convertirse en un monje sin hogar, para comprender la vida y la causa del sufrimiento.
]

#capitulo(21, [Siddhattha abandona el hogar])[
  Una noche, cuando todos en el palacio dormían, Siddhattha pidió a Channa que preparara a su caballo, Kanthaka. Entretanto, entró en la estancia donde dormían Yasodharā y su hijo recién nacido, Rāhula. Se sintió colmado de bondad amorosa hacia ellos y se prometió que regresaría para verlos. Mas primero tenía que comprender por qué sufren todas las criaturas y descubrir cómo podían liberarse del sufrimiento.
]

#capitulo(22, [Una última mirada a Kapilavatthu])[
  En el silencio de la noche, el príncipe Siddhattha montó en Kanthaka. Acompañado por Channa, salió del palacio y de la ciudad de Kapilavatthu. Se detuvieron junto a un río a cierta distancia de la ciudad y el príncipe se despojó de sus lujosas vestiduras para ponerse el hábito de monje. Luego pidió a Channa que llevara el caballo de vuelta al palacio. Al principio, tanto Channa como Kanthaka se resistían a regresar, pero Siddhattha insistió en que debía proseguir solo. Con lágrimas rodando por su rostro, Kanthaka vio alejarse al príncipe hasta perderse de vista.
]

#capitulo(23, [Viviendo como un monje])[
  Así pues, a la edad de veintinueve años, Siddhattha comenzó la vida sin hogar propia de un monje. Desde Kapilavatthu caminó hacia el sur hasta la ciudad de Rājagaha, capital del reino de Magadha. El rey de aquel país se llamaba Bimbisāra. A la mañana siguiente de llegar, Siddhattha fue a la ciudad y obtuvo su alimento diario pidiendo limosna.
]

#capitulo(24, [Compasión por un cordero herido])[
  Después de comer, Siddhattha decidió dirigirse a las montañas donde vivían numerosos ermitaños y sabios. De camino hacia allí se topó con un rebaño de ovejas. Unos pastores conducían el ganado hacia Rājagaha para sacrificarlo en una ceremonia del fuego. Un corderito estaba herido. Movido por la compasión, Siddhattha tomó al cordero en brazos y siguió a los pastores de regreso a la ciudad.
]

#capitulo(25, [Deteniendo un sacrificio de animales])[
  En la ciudad, el fuego ardía sobre el altar, y el rey Bimbisāra junto con un grupo de sacerdotes recitaban himnos. Todos ellos adoraban el fuego. Cuando el jefe de los adoradores del fuego alzó su espada para dar muerte a la primera oveja, Siddhattha lo detuvo con prontitud. Pidió al rey que no permitiera a los oficiantes destruir las vidas de aquellos pobres animales. Luego Siddhattha se volvió hacia los asistentes y les dijo: «La vida es sumamente valiosa. Todas las criaturas vivas desean vivir, al igual que las personas».
]

#capitulo(26, [Quien siembra sufrimiento recoge los mismos frutos])[
  Prosiguió diciendo: «Si las personas esperan misericordia, deben mostrar misericordia. Por la ley de causa y efecto (_kamma_), quienes matan a otros serán, a su vez, matados. Si deseamos felicidad en el futuro, no debemos dañar a ninguna criatura. Quien siembra sufrimiento recogerá esos mismos frutos». Aquel discurso hizo cambiar por completo el parecer del rey y de los adoradores del fuego. El rey detuvo la ceremonia de matanza e invitó a Siddhattha a quedarse y enseñar a su pueblo. Pero Siddhattha declinó la invitación, pues aún no había hallado la verdad que buscaba.
]

#capitulo(27, [Siddhattha con Āḷāra Kālāma])[
  Tras partir de Rājagaha, Siddhattha fue a ver a un sabio llamado Āḷāra Kālāma. Permaneció junto al maestro y estudió con diligencia. Pronto llegó a saber tanto como su instructor. Pero, aunque había aprendido a sosegar profundamente su mente, seguía sin conocer el camino hacia la liberación de todo sufrimiento. De modo que agradeció a Āḷāra Kālāma y partió en busca de otro maestro.
]

#capitulo(28, [En busca de la verdad])[
  Siddhattha estudió entonces con un sabio llamado Uddaka Rāmaputta. Aprendió a aquietar por completo su mente y a vaciarla de todo pensamiento y emoción. Pero seguía sin comprender el misterio de la vida y la muerte, y no encontró la liberación total del sufrimiento que anhelaba. Nuevamente, Siddhattha dio las gracias a su maestro y se marchó. Sin embargo, esta vez decidió hallar la verdad última mediante su propia sabiduría y esfuerzo.
]

#capitulo(29, [Probando las prácticas ascéticas])[
  En aquellos tiempos había muchos monjes errantes que pertenecían a diversas sectas. Habían dejado a sus familias para hacerse ascetas. Creían que, pasando hambre o mortificando sus cuerpos (ascetismo), renacerían en el cielo. Su creencia era que cuanto más sufrieran en esta vida, más placer recibirían en el futuro. Así, unos comían poquísimo alimento, otros permanecían de pie sobre una sola pierna durante largo tiempo, y otros dormían sobre tablas cubiertas de clavos afilados.
]

#capitulo(30, [Siddhattha, el asceta])[
  Siddhattha también intentó convertirse en asceta. Pensaba que, si practicaba con suficiente rigor, alcanzaría el despertar. Así que encontró un lugar en Uruvelā, cerca de un río y una aldea, donde podía asearse y obtener su sustento diario. Vivían allí otros cinco hombres, quienes se convirtieron en sus compañeros. Al igual que Siddhattha, también ellos practicaban el ascetismo. Sus nombres eran Koṇḍañña, Bhaddiya, Vappa, Mahānāma y Assaji.
]

#capitulo(31, [El sufrimiento causado por la práctica extrema])[
  Siddhattha practicó diversas formas de ascetismo durante seis años. Redujo su alimentación cada vez más hasta no probar bocado alguno. Se volvió extremadamente delgado, pero aun así no quería abandonar aquella práctica. Cierto día, mientras meditaba a solas, perdió el conocimiento.
]

#capitulo(32, [Un joven pastor ayuda a Siddhattha])[
  En ese momento pasó por allí un joven pastor con una cabra. Vio a Siddhattha y comprendió que, sin alimento alguno, Siddhattha moriría muy pronto. Así que le dio a beber con rapidez un poco de leche tibia de cabra. Pronto Siddhattha recobró el conocimiento y comenzó a sentirse mejor. Comprendió que, sin la ayuda del muchacho, habría muerto antes de alcanzar el despertar.
]

#capitulo(33, [Sujātā hace una ofrenda de arroz con leche])[
  A partir de entonces, Siddhattha comenzó a alimentarse con normalidad. Muy pronto su salud quedó por completo restablecida. Ahora tenía claro que el ascetismo no era el camino hacia el despertar. Sin embargo, sus cinco compañeros continuaron con sus prácticas ascéticas. Pensaron que Siddhattha se había vuelto codicioso y por ello lo abandonaron. Una mañana, una joven llamada Sujātā ofreció a Siddhattha un delicioso arroz con leche y le dijo: «¡Ojalá tengas éxito en alcanzar tus deseos!».
]

#capitulo(34, [El voto de alcanzar la verdad])[
  Ese mismo día, Siddhattha aceptó una ofrenda de hierba de manos de un vendedor de paja, preparó con ella un asiento y se sentó a meditar bajo un gran árbol de la Bodhi, mirando hacia el oriente. Se hizo a sí mismo una firme promesa: «No desistiré hasta lograr mi meta, hasta encontrar un camino de liberación del sufrimiento para mí y para todos los seres».
]

#capitulo(35, [Meditando bajo el árbol de la Bodhi])[
  Mientras meditaba, Siddhattha dejó ir toda perturbación exterior y los recuerdos de placeres pasados. Soltó todo pensamiento mundano y orientó su mente hacia el hallazgo de la verdad última sobre la vida. Se preguntó: «¿Cómo comienza el sufrimiento? ¿Cómo puede uno liberarse del sufrimiento?». Al principio aparecieron muchas imágenes distractoras en su mente. Pero finalmente su mente se volvió muy serena, como un estanque de aguas quietas. En la calma de la profunda meditación, Siddhattha concentró su atención en cómo había comenzado su propia existencia.
]

#capitulo(36, [El Despertar Supremo])[
  Primero, Siddhattha recordó sus vidas pasadas. Luego vio cómo los seres renacen conforme a la ley de causa y efecto, o _kamma_. Comprendió que las buenas acciones alejan del sufrimiento y conducen a la paz y la dicha, mientras que las malas acciones llevan a mayor sufrimiento. Después vio que el origen del sufrimiento reside en la avidez, la cual brota de pensar que somos más importantes que todos los demás. Por último, se liberó por completo de pensar de ese modo. A esta liberación se la llama _Nibbāna_. Así, a la edad de treinta y cinco años, Siddhattha se convirtió en Buddha, el Supremo Despierto.
]

#capitulo(37, [Un brāhmaṇa pregunta a Buddha])[
  Tras alcanzar el despertar supremo, Buddha permaneció sentado en la dicha del _Nibbāna_ durante varios días. Más tarde, un _brāhmaṇa_, hombre de casta superior, pasó junto al árbol donde Buddha estaba sentado. Saludó a Buddha y le preguntó: «¿Qué cualidades debe poseer uno para ser un verdadero _brāhmaṇa_ y una persona noble?». Buddha respondió: «El verdadero _brāhmaṇa_ debe abandonar todo mal. Debe renunciar a toda arrogancia, cultivar la comprensión y llevar una vida pura. De este modo merecerá ser llamado _brāhmaṇa_».
]

#capitulo(38, [Buddha decide enseñar])[
  Tras un largo descanso, Buddha comenzó a planear qué hacer en el futuro. Pensó: «Aunque el _Dhamma_ (la enseñanza) es profundo y resultará difícil de comprender para la mayoría de las personas, hay algunos que apenas albergan avidez. Tales personas podrán aceptar el _Dhamma_. Son como los lotos que extienden sus tallos desde el fondo del estanque hacia el aire para recibir la luz del sol. Por tanto, no debo mantener en secreto esta verdad radiante. Debo darla a conocer por doquier, para que todas las personas puedan beneficiarse de ella».
]

#capitulo(39, [Buddha busca a sus antiguos compañeros])[
  Entonces Buddha pensó: «¿A quién debo enseñar primero? Esa persona ha de estar interesada en el _Dhamma_ y ser pronta en comprenderlo». Primero pensó en sus antiguos maestros, Āḷāra Kālāma y Uddaka Rāmaputta. Pero ambos habían fallecido. Luego recordó a sus cinco amigos ascetas: Koṇḍañña, Bhaddiya, Vappa, Mahānāma y Assaji. Al averiguar que moraban en Sārnāth, cerca de Vārāṇasī, partió poco después en su búsqueda.
]

#capitulo(40, [El reencuentro con sus cinco compañeros])[
  En Sārnāth, cuando los cinco ascetas vieron acercarse a Buddha, acordaron ni siquiera saludarlo ni dirigirle la palabra. Seguían creyendo que se había vuelto codicioso y había abandonado su búsqueda de la verdad. Mas conforme se aproximaba, advirtieron que estaba rodeado de una luz resplandeciente y presentaba un porte sumamente noble. Quedaron tan asombrados que olvidaron su anterior propósito. Lo saludaron, le ofrecieron agua y le prepararon un asiento con premura.
]

#capitulo(41, [Buddha convence a sus compañeros])[
  Tras tomar asiento, Buddha les dijo: «¡Monjes! He comprendido la verdad del cese del sufrimiento (_Nibbāna_) y el camino para poner fin al sufrimiento. Si lo aprendéis y lo practicáis, pronto alcanzaréis el despertar. Debéis asumir la responsabilidad de esforzaros por comprender estas cosas». Al principio, los cinco monjes dudaron de sus palabras y le hicieron muchas preguntas. Pero finalmente comenzaron a confiar en él y desearon escuchar su enseñanza. Así impartió Buddha su primera enseñanza a los cinco monjes en Sārnāth.
]

#capitulo(42, [Enseñando las Cuatro Nobles Verdades])[
  Buddha les enseñó las Cuatro Nobles Verdades. La primera Noble Verdad trataba sobre el hecho de que el sufrimiento existe. La segunda trataba sobre la causa del sufrimiento; la tercera, que es posible poner fin al sufrimiento; y la cuarta explicaba el camino que ha de seguirse si se desea acabar con el sufrimiento. Durante esta primera enseñanza, Koṇḍañña lo comprendió todo y alcanzó la primera etapa del despertar. Entonces pidió a Buddha que lo ordenara como monje. Pronto los otros cuatro se unieron también a la orden de Buddha. Los cinco monjes practicaron con diligencia y, con la ayuda de Buddha, pronto se convirtieron en seres plenamente despiertos, o _arahants_.
]

#capitulo(43, [Instruyendo a Yasa])[
  Buddha continuó enseñando en el Parque de los Ciervos, en Sārnāth. Tras escuchar las enseñanzas, Yasa, un joven de familia acaudalada, junto con sus mejores amigos, dejaron el hogar y se hicieron monjes. Más tarde, cincuenta jóvenes de familias de alta casta abandonaron también sus hogares y se unieron a la comunidad monástica de Buddha.
]

#capitulo(44, [Difundiendo el Dhamma])[
  Cuando Buddha contaba ya con sesenta monjes como discípulos (estudiantes), convocó una reunión. Les dijo: «Id y difundid el _Dhamma_ a otros lugares, para dar a más personas la oportunidad de alcanzar la liberación del sufrimiento. Difundid el _Dhamma_ para que las vidas humanas sean purificadas e iluminadas. Hay personas preparadas para el _Dhamma_; serán capaces de comprenderlo. Yo mismo iré a enseñar a Uruvelā».
]

#capitulo(45, [Hacia la aldea de Uruvelā])[
  Después de que Buddha enviara por primera vez a sus sesenta discípulos _arahants_, viajó hacia el sudeste, a Magadha, hasta la aldea de Uruvelā. Tras escuchar la enseñanza de Buddha, muchos hombres dejaron sus hogares y se hicieron monjes. Más adelante, más de mil de ellos alcanzaron el estado plenamente despierto de _arahants_.
]

#capitulo(46, [Hacia la ciudad de Rājagaha])[
  Luego Buddha llevó a sus discípulos _arahants_ a Rājagaha. Acudió a enseñar e instruir al rey Bimbisāra y a su pueblo, tal como había prometido anteriormente al monarca. Tras escuchar el _Dhamma_, el rey Bimbisāra tomó refugio en Buddha y se convirtió en su seguidor. Más tarde donó el parque de Veḷuvana como residencia para Buddha y los monjes. Veḷuvana se convirtió en el primer monasterio buddhista.
]

#capitulo(47, [Sigāla rinde culto en las seis direcciones])[
  Una mañana, mientras caminaba desde Veḷuvana para pedir su alimento diario en la ronda de limosnas, Buddha se encontró con un joven llamado Sigāla. El joven estaba postrándose hacia el este, el sur, el oeste y el norte. Luego saludó al cielo arriba y a la tierra abajo. Concluyó esparciendo semillas hacia esas seis direcciones. Buddha le preguntó por qué hacía tales cosas. Sigāla respondió que su padre, antes de morir, le había pedido que realizara aquel ritual cada día para protegerse de cualquier mal que pudiera sobrevenirle.
]

#capitulo(48, [Entregando los Cinco Preceptos a Sigāla])[
  Entonces Buddha explicó a Sigāla lo que su padre había querido decir en realidad. Al pedirle que se inclinara hacia las seis direcciones, su padre deseaba que recordara, respetara y fuera bondadoso con todos los seres vivos en todas las direcciones. Obrando así crearía buen _kamma_ y quedaría protegido. Finalmente, Buddha instruyó a Sigāla para que no matara, no robara, no fuera infiel a su esposa, no mintiera y no tomara sustancias embriagantes. Estas son las reglas de entrenamiento conocidas como los Cinco Preceptos.
]

#capitulo(49, [Upatissa y Kolita])[
  Durante la estancia de Buddha cerca de Rājagaha, vivía un afamado maestro de una de las escuelas tradicionales. Tenía alrededor de doscientos estudiantes, y entre ellos se hallaban Upatissa y Kolita. Estos dos estudiantes eran íntimos amigos. Deseaban aprender más sobre la vida y la muerte de lo que su maestro había podido enseñarles. Así que acordaron entre sí buscar el conocimiento supremo y que, tan pronto como uno de ellos lo encontrara, lo compartiría con el otro.
]

#capitulo(50, [El encuentro con el arahant Assaji])[
  Una mañana, Upatissa caminaba hacia Rājagaha. Por el camino encontró a un monje de aspecto muy apacible que parecía libre de todo temor. Ese monje era el _arahant_ Assaji, uno de los cinco antiguos ascetas. Upatissa se acercó a él y le dijo: «¡Venerable maestro! ¿Quién es vuestro instructor y qué os ha enseñado?». El monje respondió con una sonrisa: «Mi maestro es un gran sabio del clan Sākya. Es Buddha, y yo practico conforme a su enseñanza».
]

#capitulo(51, [Las instrucciones de Assaji])[
  Entonces Upatissa preguntó al venerable Assaji: «¿Cuál es la enseñanza de Buddha?». Assaji respondió: «Os diré el sentido de la enseñanza de Buddha muy brevemente. Buddha dijo que hay una causa para todas las cosas y enseñó también cómo cesan y decaen». Upatissa era tan agudo que, al oír esto, comprendió que todo cuanto llega a existir está también sujeto a cesar, y alcanzó la primera etapa del despertar. Luego dio las gracias a Assaji, le preguntó dónde podría hallar a Buddha y se marchó.
]

#capitulo(52, [Upatissa y Kolita se convierten en discípulos])[
  Tras aquel encuentro, Upatissa se llenó de alegría y fue directamente a ver a Kolita. Relató a Kolita lo que el noble monje Assaji le había dicho. Al instante, Kolita también comprendió la enseñanza de Buddha y alcanzó la primera etapa del despertar. Finalmente, los dos amigos acudieron a ver a Buddha. Le pidieron que los aceptara como monjes y Buddha accedió. Tras practicar con diligencia, ambos alcanzaron la condición de _arahant_. Más tarde se convirtieron en los dos discípulos principales de Buddha y fueron conocidos por sus nombres monásticos como Sāriputta y Moggallāna.
]

#capitulo(53, [La asamblea en Veḷuvana])[
  Mientras Buddha residía en Rājagaha, se celebró una gran asamblea en Veḷuvana en la luna llena del tercer mes del año. Mil doscientos cincuenta monjes asistieron al encuentro. Todos ellos eran _arahants_ y todos llegaron el mismo día.
]

#capitulo(54, [Instruyendo a la asamblea de arahants])[
  En aquella ocasión especial, Buddha dijo a sus discípulos que practicaran y enseñaran siguiendo los mismos principios fundamentales. La esencia de esta enseñanza era: no hacer mal alguno, hacer el bien y purificar la propia mente.
]

#capitulo(55, [El regreso a Kapilavatthu])[
  Cuando el rey Suddhodana supo que su hijo había llegado a ser un Buddha y se hallaba en Rājagaha, envió a un oficial para invitar a Buddha a Kapilavatthu. Buddha prometió visitar a su familia. Así pues, un día Buddha condujo a sus discípulos hasta Kapilavatthu. Llegaron al atardecer y se alojaron en un parque a las afueras de la ciudad. A la mañana siguiente, Buddha y sus discípulos entraron en la ciudad para pedir alimento en su ronda de limosnas.
]

#capitulo(56, [Suddhodana se disgusta con Buddha])[
  Cuando el rey se enteró de que el príncipe estaba pidiendo limosna, se sintió muy enojado y decepcionado. Pidió a su cochero que lo llevara de inmediato ante Buddha. Al ver a Buddha, le habló con tono airado: «¡Hijo mío! Hoy has cometido un acto sumamente deshonroso para la familia real y para mí. ¿Acaso hicieron tus antepasados algo semejante? ¿Aceptaron alguna vez alimento como mendigos?».
]

#capitulo(57, [Buddha convence a Suddhodana])[
  Buddha habló con serenidad a su padre enojado: «¡Padre! No sigo la costumbre de mis antepasados mundanos. Sigo la tradición de los Buddhas del pasado. Todos los Buddhas pasados pidieron limosna para inspirar a las personas a seguir las enseñanzas». Luego Buddha explicó al rey algunos fundamentos del _Dhamma_. El rey se calmó e invitó a Buddha y a sus discípulos a aceptar la comida en el palacio.
]

#capitulo(58, [Enseñando el Dhamma a su familia])[
  En el palacio, después de concluir una deliciosa comida, Buddha enseñó el _Dhamma_ al rey, a sus parientes y a otras personas. Luego llevó a dos de sus discípulos mayores a visitar a Yasodharā, la prima con quien se había casado a los dieciséis años, y a Rāhula, su hijo. Yasodharā estaba muy afligida. Buddha podía ver las vidas pasadas, y con gran compasión le habló de las buenas acciones que ella había realizado en el pasado y le explicó el _Dhamma_.
]

#capitulo(59, [El hijo de Buddha, el príncipe Rāhula])[
  Más tarde, Rāhula, que contaba siete años de edad, fue ordenado por Buddha y se convirtió en el primer novicio de la tradición buddhista. (Un novicio es alguien que está en formación, pero aún no ha tomado los votos plenos de monje o monja). Además de Rāhula, Buddha también ordenó a su hermanastro Nanda y a varios príncipes del clan Sākya. Entre ellos se contaban sus primos Ānanda y Devadatta.
]

#capitulo(60, [La muerte del rey Suddhodana])[
  Muchos años después de haber dejado Kapilavatthu, Buddha regresó para visitar a su padre el rey Suddhodana, quien se encontraba muy enfermo. El rey se alegró muchísimo de volver a ver a Buddha y se sintió aliviado. Pero, como era muy anciano, no pudo resistir más la enfermedad y dos o tres días después falleció. Todos sintieron una profunda tristeza.
]

#capitulo(61, [Pajāpati Gotamī solicita la ordenación])[
  Cuando murió el rey Suddhodana, la dama Pajāpati Gotamī sintió un gran pesar. Ella y varias otras mujeres decidieron abandonar la vida mundana y unirse al grupo de monjes de Buddha para practicar el _Dhamma_. Así que guió a las mujeres a ver a Buddha. Le pidió que las aceptara como monjas, pero Buddha rehusó. Las mujeres se sintieron muy afligidas y lloraron. Sin embargo, no renunciaron a su anhelo de convertirse en monjas.
]

#capitulo(62, [Pajāpati Gotamī pide ayuda a Ānanda])[
  Mientras Buddha residía en el monasterio de Mahāvana, la dama Pajāpati Gotamī y su grupo de mujeres acudieron al monasterio y contaron a Ānanda lo ocurrido. Ānanda sintió compasión por ellas y prometió ayudarlas. Fue a ver a Buddha para rogarle que fuera compasivo y permitiera a las mujeres ingresar en la orden monástica. Pero Buddha volvió a rehusar.
]

#capitulo(63, [Ānanda persuade a Buddha])[
  Entonces Ānanda dijo: «Os lo suplico, Señor Buddha, hacedle este favor a Pajāpati Gotamī y aceptadla a ella y a las demás mujeres como monjas, pues os ha hecho un inmenso bien en el pasado: os crio como a su propio hijo». Así que finalmente Buddha respondió: «Está bien. Si están dispuestas a seguir las ocho reglas monásticas que les impongo, pueden dejar el hogar y convertirse en monjas». Luego explicó esas reglas a Ānanda.
]

#capitulo(64, [Pajāpati Gotamī se convierte en la primera monja])[
  Tras despedirse de Buddha, Ānanda fue a comunicar a la dama Pajāpati Gotamī la grata noticia. Todas las mujeres se alegraron sobremanera y prometieron observar las ocho reglas de conducta que Buddha les había dado. Ānanda regresó entonces ante Buddha y le informó de que las mujeres aceptaban con gusto seguir aquellas normas. Así se convirtió Pajāpati Gotamī en la primera monja buddhista.
]

#capitulo(65, [Devadatta se opone a Buddha])[
  De todos los discípulos de Buddha, su primo Ānanda era el más devoto. Por ello Buddha lo eligió como su asistente cercano. Otro de los primos de Buddha también se hizo monje; su nombre era Devadatta. Pero sentía envidia de Buddha y competía con él, tratando de usurpar el liderazgo.
]

#capitulo(66, [El malvado plan de Devadatta])[
  Devadatta era muy arrogante y estaba celoso de los dos discípulos principales de Buddha. Así que abandonó la _Saṅgha_ (la orden de monjes y monjas) y trabó amistad con el príncipe heredero Ajātasattu, hijo del rey Bimbisāra. El príncipe construyó un monasterio privado para Devadatta. Entonces Devadatta persuadió al príncipe para que matara a su padre, el rey Bimbisāra, y se proclamara rey. El príncipe siguió el malvado plan de Devadatta y dejó morir de hambre a su padre para hacerse rey.
]

#capitulo(67, [Devadatta intenta matar a Buddha])[
  Ahora Devadatta se sentía muy poderoso, porque el nuevo rey era su amigo y protector. Así que decidió matar a Buddha. Una tarde, mientras Buddha caminaba al pie de una colina rocosa, Devadatta empujó una enorme roca ladera abajo con la intención de matarlo. Pero la piedra se partió de repente en numerosos fragmentos y solo una esquirla hirió a Buddha en un pie. Buddha regresó al monasterio y fue atendido por el célebre médico Jīvaka.
]

#capitulo(68, [Un elefante salvaje amansado por la bondad amorosa])[
  Aunque su malvado plan había fracasado, Devadatta intentó matar a Buddha de nuevo. Cuando Buddha realizaba su ronda diaria de limosnas en Rājagaha, Devadatta soltó un elefante salvaje. Pero al correr el animal enfurecido hacia Buddha, se amansó gracias a la inmensa bondad amorosa de Buddha. Tras aquel suceso, Devadatta desistió de intentar matar a Buddha, pero seguía queriendo dividir la _Saṅgha_.
]

#capitulo(69, [Buddha advierte a Devadatta])[
  Para impresionar a los demás monjes y monjas y perturbar a la _Saṅgha_, Devadatta pidió a Buddha que impusiera reglas de conducta más estrictas. Solicitó que no se permitiera a los monjes dormir bajo techo ni comer carne alguna. Pero Buddha rechazó la propuesta de Devadatta. Dijo: «Si algunos monjes prefieren dormir al raso o no comer carne, son libres de hacerlo. Mas si no desean vivir así, no están obligados a ello». Finalmente, Buddha advirtió: «Devadatta, si intentas dividir la _Saṅgha_, recogerás frutos funestos».
]

#capitulo(70, [El grupo rival de monjes de Devadatta])[
  Devadatta desoyó la advertencia de Buddha, se llevó consigo a un grupo de monjes y se erigió en su líder. Cierto día, mientras Devadatta dormía, Sāriputta, el discípulo principal de Buddha, acudió y advirtió a aquellos monjes sobre las consecuencias de las malas acciones. Los monjes reconocieron su error y regresaron junto a Buddha. Cuando Devadatta despertó, montó en tal cólera que cayó enfermo. Con el tiempo comenzó a arrepentirse de sus actos y pidió a sus servidores que lo llevaran ante Buddha. Pero falleció inesperadamente por el camino.
]

#capitulo(71, [Las estaciones de lluvias en los monasterios])[
  Buddha enseñó y guio a innumerables personas durante cuarenta y cinco años. Viajó por distintos reinos de la India, siempre a pie. Durante las estaciones de lluvias permanecía en monasterios construidos para él y la _Saṅgha_ por distintos devotos laicos. Los lugares donde Buddha residió con mayor frecuencia fueron Veḷuvana, cerca de Rājagaha, y Jetavana, cerca de Sāvatthī. A lo largo de todos aquellos años, Buddha trabajó incansablemente cada día para difundir las enseñanzas.
]

#capitulo(72, [En la ronda diaria de limosnas])[
  Buddha solía levantarse antes del amanecer, se aseaba y luego contemplaba a quién podía enseñar. Cuando hallaba a alguien dispuesto a comprender y aceptar la enseñanza, acudía a instruir a esa persona aquel mismo día. Tras la salida del sol, Buddha salía a pedir limosna entre los vecinos. A veces iba solo y otras veces con sus monjes. Algunas personas lo invitaban también a sus casas para ofrecerle alimento. Después de la comida, les enseñaba el _Dhamma_. Luego regresaba al monasterio.
]

#capitulo(73, [Instruyendo a los monjes en la sala del monasterio])[
  De regreso en el monasterio, Buddha descansaba en calma en la sala, bajo un árbol o en su morada, aguardando a que los monjes volvieran de su ronda de limosnas. Cuando todos los monjes y monjas se habían reunido en la sala, ofrecía una charla de _Dhamma_ o simplemente los alentaba a practicarlo. Algunos monjes le pedían también instrucciones personales para su práctica del _Dhamma_. Buddha examinaba entonces el carácter de cada cual y brindaba a cada uno el consejo individual que mejor le convenía.
]

#capitulo(74, [Enseñando a la gente cada tarde])[
  En verano, los habitantes de los alrededores solían visitarlo al caer la tarde. Unos acudían a ofrecerle donativos; otros, a escuchar sus enseñanzas. Buddha les exponía el _Dhamma_ empleando un lenguaje hábil y claro, de modo que todos pudieran beneficiarse. Al término de la charla, todos se marchaban dichosos y satisfechos.
]

#capitulo(75, [El baño en el río])[
  Cuando la gente se marchaba, Buddha solía tomar un baño. Luego meditaba durante algún tiempo. Después instruía a los monjes que llegaban de otros lugares; les ayudaba a comprender los aspectos difíciles del _Dhamma_, llenándolos así de alegría. Al ponerse el sol, Buddha solía dar un paseo para refrescarse. Tras ello volvía a dirigir charlas a sus monjes. Ya entrada la noche, personas distinguidas, como reyes, acudían en busca de consejo e instrucción en el _Dhamma_.
]

#capitulo(76, [Descansando con Sati])[
  Después de esto, Buddha se retiraba a dormir, por lo general únicamente durante cuatro horas. Dormía recostado sobre su lado derecho y despertaba antes del alba. Luego entraba en profunda meditación para discernir las disposiciones de quienes habrían de escucharlo aquel día.
]

#capitulo(77, [Ayudando a resolver los problemas de la gente])[
  Buddha trabajó siempre con gran empeño en la propagación del _Dhamma_. Cuando no estaba de viaje, dedicaba tiempo no solo a explicar el _Dhamma_, sino también a ayudar a las personas a resolver sus dificultades cotidianas. Siempre estaba dispuesto a socorrer a cualquiera, fuera cual fuese su condición: un ama de casa, un campesino o simplemente alguien necesitado de ayuda.
]

#capitulo(78, [Respondiendo a las preguntas de la gente])[
  Buddha nunca se mostraba reacio a responder preguntas difíciles ni a esclarecer problemas complejos. Jamás se irritaba con quien preguntaba y siempre era capaz de responder con acierto. Buddha explicaba siempre el _Dhamma_ de la manera más adecuada a la naturaleza de sus oyentes. Acogía a todas las personas. Muchos que al principio dudaban de él terminaban convencidos de la verdad de su enseñanza y se convertían luego en leales discípulos suyos.
]

#capitulo(79, [De regreso a las estribaciones del Himalaya])[
  Tras cuarenta y cinco años recorriendo caminos y enseñando, Buddha había alcanzado su octogésimo año de vida. Aunque su mente seguía firme, sentía que su cuerpo se iba debilitando. Comprendió que su vida tocaba a su fin. Así que decidió dirigirse al norte, hacia las estribaciones del Himalaya, la región donde había nacido. Deseaba entrar en el _Nibbāna_ final (_Parinibbāna_), la liberación definitiva del sufrimiento. Camino del norte, Buddha y Ānanda se detuvieron en la aldea del Bosque de Bambú, en el reino de Pāṭali. Buddha decidió pasar allí la estación de las lluvias.
]

#capitulo(80, [Dando a Ānanda algunas instrucciones finales])[
  Durante su estancia en la aldea, Buddha enfermó gravemente. Tras recuperarse, dijo a Ānanda: «Ānanda, a estas alturas la _Saṅgha_ debe conocer ya el modo de practicar, ser capaz de examinar su propia práctica y alcanzar el _Nibbāna_. No guardo secreto alguno. De todo corazón deseo el bien para todos los monjes y monjas. Ya soy anciano. Debéis apoyaros en vosotros mismos. Debéis refugiaros en el _Dhamma_».
]

#capitulo(81, [Comprendiendo que el final está cerca])[
  Por la mañana, después de comer, Buddha fue a la estupa de Pāvā para meditar. Se sentó sobre una roca a la sombra de un árbol y examinó con su mente cuándo habría de partir. Comprendió que entraría en el _Nibbāna_ final al cabo de tres meses. Cuando comunicó esto a Ānanda, Ānanda le suplicó: «¡Por favor, quedaos y seguid ayudando a la gente a poner fin al sufrimiento!». Buddha respondió: «Ānanda, la vida de Buddha toca a su fin. Alcanzará el _Nibbāna_ final dentro de tres meses. La muerte es inevitable».
]

#capitulo(82, [Las instrucciones finales a sus monjes])[
  Entonces Buddha convocó a los monjes y les dio muchas instrucciones importantes. Los exhortó a practicar su enseñanza para beneficio de toda la humanidad y a ayudar a otros a aprender y practicar el _Dhamma_. También los animó a servir de buen ejemplo para la gente del mundo. Por último, instruyó: «Todas las cosas han de envejecer y desaparecer. Estudiad las verdades que os he enseñado y ponedlas en práctica; vigilad vuestras propias mentes; no seáis negligentes, para que podáis liberaros del sufrimiento y del renacimiento».
]

#capitulo(83, [La última visita a la ciudad de Vesālī])[
  Una mañana, para dirigir una última mirada a la ciudad de Vesālī, Buddha y Ānanda fueron allí a pedir limosna. Después, Buddha y sus discípulos visitaron aldeas vecinas y Buddha enseñó el _Dhamma_ a la gente. Buddha dijo también a sus discípulos que, cuando alguien les enseñara el _Dhamma_, debían cotejarlo cuidadosamente con el _Dhamma_ enseñado por Buddha; añadió que, si no concordaba con su enseñanza, debían rechazarlo. Luego prosiguieron hacia la ciudad de Pāvā y descansaron en el huerto de mangos perteneciente a Cunda, hijo de un orfebre.
]

#capitulo(84, [Cunda ofrece a Buddha la última comida])[
  Buddha enseñó a Cunda y a su familia. Adquirieron confianza en el _Dhamma_ y tomaron refugio en Buddha y en el _Dhamma_. Sin embargo, la comida que Cunda ofreció a Buddha contenía un hongo que hizo enfermar gravemente a Buddha. Con todo, a pesar del dolor, Buddha y sus discípulos prosiguieron su marcha hacia Kusinārā. En el camino encontraron a un príncipe del clan Malla. Buddha le enseñó el modo de vivir en paz. El príncipe tomó entonces refugio en Buddha, el _Dhamma_ y la _Saṅgha_ (las Tres Joyas), y ofreció a Buddha dos piezas de fina tela de color dorado. Buddha conservó una y entregó la otra a Ānanda.
]

#capitulo(85, [El lugar del descanso final entre dos árboles de sāla])[
  Finalmente, Buddha y Ānanda llegaron a los confines de Kusinārā. Cuando alcanzaron Sālavana, un bosque de recreo del clan real de los Mallas, Buddha sintió que no podía caminar más. Pidió entonces a Ānanda que le preparara un lecho donde recostarse. Ānanda tomó el manto exterior de Buddha y lo tendió sobre un lecho entre dos grandes árboles de _sāla_. Buddha se recostó sobre su lado derecho. No se durmió, sino que reposó para aliviar el dolor y el cansancio. Su mente permanecía tan serena como siempre lo había estado.
]

#capitulo(86, [Ānanda se siente abrumado por el dolor])[
  Ānanda sintió que Buddha los dejaba de verdad esta vez, y una honda aflicción llenó su corazón. Se apartó de Buddha y fue a un rincón solitario entre los árboles para llorar. Pensaba: «A diferencia de los demás monjes, yo aún no he alcanzado el estado de _arahant_, y perderé para siempre a mi compasivo maestro y quedaré solo». Su rostro se inundó de lágrimas. Cuando los otros monjes informaron a Buddha de que Ānanda lloraba en un lugar apartado, Buddha pidió que lo hicieran volver.
]

#capitulo(87, [Ānanda recibe un merecido elogio])[
  Al regresar Ānanda, Buddha lo elogió delante de los demás monjes. Les dijo: «Ānanda ha sido, en todo momento, mi más excelente asistente. Sabía disponer el instante preciso para que yo recibiera a los visitantes. Siempre trató bien a todo el que acudía». Más tarde, Ānanda dijo a Buddha: «Señor Buddha, por favor no entréis en el _Nibbāna_ en un lugar tan pequeño y sin importancia. Elegid una de las grandes ciudades, como Rājagaha o Vesālī, y entrad allí en el _Nibbāna_ final. En esas ciudades hay muchas personas ricas y poderosas que son discípulas vuestras y podrán hacerse cargo de vuestras sagradas reliquias».
]

#capitulo(88, [Ānanda va a avisar a los habitantes de Kusinārā])[
  Buddha respondió a Ānanda: «No, Ānanda, no hables así. Este no es un lugar pequeño ni insignificante. Hace mucho tiempo fue una ciudad próspera y residencia de un rey justo. Ānanda, ve a Kusinārā y comunica al rey y al pueblo que esta noche, a última hora, Buddha entrará en el _Nibbāna_ final en este bosque. Si lo desean, deben venir a verme antes de ese momento». Así pues, Ānanda fue a Kusinārā con varios monjes y transmitió al rey Malla y a su pueblo lo que Buddha había dicho.
]

#capitulo(89, [El pueblo de Kusinārā llora por Buddha])[
  Cuando los habitantes de Kusinārā supieron que Buddha estaba a punto de entrar en el _Nibbāna_, todos se entristecieron profundamente y rompieron a llorar. Decían: «¡Es demasiado pronto para que Buddha entre en el _Nibbāna_ final! ¡La luz del mundo va a extinguirse demasiado pronto!». Hombres, mujeres y niños, llorando con amargura, acudieron a Sālavana, donde se encontraba Buddha. Todos anhelaban ver a Buddha una vez más.
]

#capitulo(90, [Subhadda busca un encuentro con Buddha])[
  Un joven errante de una secta ascética, llamado Subhadda, se encontraba por entonces en Kusinārā. Al saber que Buddha estaba a punto de entrar en el _Nibbāna_ final, decidió visitarlo. Quería plantear a Buddha algunas preguntas que lo inquietaban. Creía que solo Buddha sería capaz de darle una explicación cabal. Fue pues a Sālavana y pidió a Ānanda que le permitiera ver a Buddha. Sin embargo, Ānanda le denegó el permiso, pues pensaba que Buddha estaba demasiado fatigado para recibir visitas.
]

#capitulo(91, [Las instrucciones de Buddha a Subhadda])[
  Mas Subhadda estaba muy ansioso por ver a Buddha y rogó a Ānanda una y otra vez. Cuando Buddha oyó hablar a ambos, conoció la buena intención de Subhadda. Así que dijo a Ānanda que dejara pasar a Subhadda. Tras escuchar sus preguntas, Buddha lo instruyó hasta disipar todas las dudas que turbaban su mente. Subhadda cobró plena confianza en Buddha y en el _Dhamma_ y pidió a Buddha que lo aceptara como monje. De este modo, Subhadda se convirtió en la última persona ordenada por Buddha.
]

#capitulo(92, [Las últimas palabras de Buddha])[
  Más tarde, Buddha ofreció a los monjes y monjas una última oportunidad para hacer cualquier pregunta. Les preguntó si alguno albergaba todavía dudas acerca de Buddha, el _Dhamma_ o la _Saṅgha_. Pero ninguno tenía ya duda alguna sobre la Triple Gema. Finalmente, Buddha dijo a los monjes: «Monjes, esta es la última vez que os hablo. Todas las cosas cambian. ¡Esforzaos con diligencia para alcanzar vuestra propia liberación!».
]

#capitulo(93, [El Nibbāna final])[
  Entonces Buddha entró en meditación, cada vez más profunda, hasta que su mente quedó en puro equilibrio y firmemente serena. Y entonces partió. Así alcanzó Buddha, el Bienaventurado, aquella liberación definitiva conocida como _Nibbāna_. Poco después de la muerte de Buddha se celebró una asamblea de quinientos _arahants_ para recopilar todas sus enseñanzas. Fueron memorizadas y transmitidas de una generación de monjes a la siguiente. De este modo, las enseñanzas de Buddha no se perdieron y aún hoy podemos escucharlas.
]

// ============================================================================
// CONTRAPORTADA
// ============================================================================
#pagebreak()
#set page(header: none, numbering: none)

#v(1fr)
#align(center)[
  #text(size: 13pt, weight: "bold", fill: fs-gold)[
    Buddha Dharma Education Association Inc.
  ]
  #v(0.5em)
  #text(size: 11pt, fill: fs-ash)[
    PO Box K1020 Haymarket, \
    Sydney NSW 2000 Australia
  ]
  #v(1.4em)
  #text(size: 11pt)[
    Sitio web: #link("https://www.buddhanet.net")[www.buddhanet.net] \
    Correo electrónico: #link("mailto:bdea@buddhanet.net")[bdea\@buddhanet.net]
  ]
  #v(2em)
  #line(length: 25%, stroke: 0.75pt + fs-dark-brown)
]
#v(1fr)
