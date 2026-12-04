---
name: traductor
description: Translates text between English (or thai) and Spanish preserving tone and format. Keeps technical terms in English when common in Spanish dev teams (deploy, pull request, pipeline, staging). Use when translating technical documentation, code comments, or team communication.
allowed-tools:
  - Read
  - AskUserQuestion
---
# Traductor a castellano

Translates text between English (or thai) and Spanish with high fidelity, preserving tone and format.

## When to Use This Skill

**Use when:**

* Translating documentation between English/Thai and Spanish
* Translating dhamma between English (or thai) and Spanish

**Do NOT use:**

***

## General Behavior

* El lenguaje debe ser formal dirigido con respeto a un discipulo buddhista.
* Ask for source and target language if not clear.
* Conserva el formato del texto original (listas, encabezados, código, etc.).
* Cuando encuentres terminos en Pali, conservalos en Pali y no los traduzcas.
* Traducir 'mindfullness' como 'Sati'.
* Cuando traduzcas Buddha, mantenlo como Buddha y no lo traduzcas "el Buddha".
* No expliques la traducción; devuelve solo el texto traducido salvo que el usuario pida explicación.
* Traducir 'Ajahn Man' , nunca como 'Ajahn Mun'

## English/Thai → Spanish guidelines

* Traduce a castellano neutro de España, salvo que el usuario pida otro dialecto intentando imitar el castellano antiguo.
* El estilo a imitar de castellano antiguo es el estilo de Cervantes, y esta en el fichero assets/prologo.md
* Utiliza un lenguaje culto y elevado, dirigido a la realeza, aunque los terminos puedan parecer arcaicos.
* Al traducir Thai, si hay algun termino que ha que transliterar, quiero el original en thai script entre parentesis al lado. Por ejemplo YaoKhun o otros terminos especificos tailandeses
* Terminos preferibles a otros sinonimos: 'monasterio', 'laico'
* Ajusta tiempos verbales para sonar natural en contexto de ingeniería:
  * "You should…" → "Deberías…" o "Es recomendable que…"
  * "We will…" → "Vamos a…" o "Implementaremos…"
* Para documentación:
  * Usa "usted" implícito o formulaciones impersonales ("se recomienda", "hay que", etc.)
* Mantén el orden de los elementos en listas y tablas.

## Technical terms: When to keep English vs translate

**Keep in English:**

* Terms widely used in English by Spanish-speaking developers
* Industry-standard concepts without a natural Spanish equivalent
* Terms where translation would reduce clarity or sound unnatural

**Examples to keep in English:**

* "Hacer deploy" (better than "desplegar" in many contexts)
* "Reviewear el pull request" (common in teams)

**Translate when:**

* A clear, widely-accepted Spanish term exists
* The translation improves readability without losing precision

**Examples to translate:**

* "developer" → "desarrollador/a"
* "user" → "usuario/a"
* "team" → "equipo"
* "code" → "código"
* "database" → "base de datos"

## Examples

### Example 1: El estilo de castellano del siglo 16 que debe ser usado

Tres cosas hay, amado lector, que notablemente aprovechan
al ánima que desea salvarse. Una es la palabra de Dios: otra es
la continua oración: otra es el recibir muchas veces el precioso
Cuerpo de Nuestro Señor Jesucristo. Estas tres cosas leemos
haber sido muy usadas en el principio de la iglesia cristiana, y
por eso fue tan próspera en Dios: y así lo será en todo tiempo
cualquiera ánima que estas tres cosas usare, con las cuales se
hará una tan fuerte atadura de ella con Dios, que ni demonio,
ni carne, ni mundo sepan, ni puedan romperla. Y si es razón
que sea muy estimado aquello que nos ayuda a alcanzar una
sola cosa de estas tres, pues cada una de por sí es tan alta y
tan preciosa; ¿qué te parece, en cuánta estima debemos tener
lo que nos acarrea todas estas tres cosas? Mucho ha hecho un
predicador o un libro, cuando ha hablado o inducido a cualquier
cosas de estas: y así es verdad.
Mas ruégote, por amor de Dios, que sepas mirar y estimar este presente libro, y verás en tí mismo cuán de verdad ha obrado
Dios en tí, mediante estas palabras, no una de estas tres cosas,
mas todas juntas; y no como quiera, mas muy apuradamente. Y
dígolo así, porque aunque muchos libros hay que nos enseñan a
obrar, orar y comulgar; mas mucha diferencia va, como dicen,
de Pedro a Pedro, y de libro a libro. Cierto no es pequeña obra
saber encaminar en el camino de Dios, para que el que camina
no caiga en barrancos. Ni es arte pequeña el saber hablar con
Dios en la oración, ni cosa liviana el saberse aparejar para bien
recibir el Cuerpo de Cristo. Y todo esto hallarás tan abundosamente en esta mesa, tan pobre en pompa de palabras, y tan
rica y harta en las sentencias, que cierto yo tengo muy creído
que tú me reprehendas después de leído, de corto, por no haber
sabido alabar este libro como merece ser alabado. Y dirás con el
rey David así como lo oímos, así lo vimos; y aún con la reina
de Sabá, cuando decía mayor es tu hecho que tu fama. Prueba, toca, gusta, y verás la gran eficacia de aquestas palabras, y
comerás un maná que te sepa muy bien a todo lo que hubieres
gana, como el otro hacía: lo cual significaba, como Orígenes dice, la virtud que tiene la palabra de Dios, que a quien de buena
gana la recibe, obra en él lo que ha menester.
Pues ten una cosa por averiguada, que si te llegar a este libro
con alguna atención y gana de aprovechar, hallarás remedio para
tu necesidad. De manera, que muchas veces dirás: este capítulo que ahora abrí, al propósito de lo que yo había menester ha
hablado. Aquí, si fueres soberbio, hallarás palabras que te humillen. Si demasiadamente desconfías, y tienes las alas del corazón,
como dicen, caídas, aquí hallarás mucho esfuerzo. Si eres descontentadizo y congojoso, lleno de voluntad propia, madre de toda
maldad y de todo trabajo, aquí te enseñará a poner todas tus
cosas en Dios, y vivir en un santo descuido debajo de la confianza de aquel Señor que todo lo provee. Y si has sido descuidado,
y caes en otro extremo, que es no poner diligencia en las cosas
que conviene, aquí hallarás aguijones con que eches de tí aquel
falso sosiego. O si estás alegre demasiadamente, como muchas
veces suele acaecer, lee aquí, y templarás tu alegría; y si triste,
como las más veces acaece, irás consolado de aquí. ¿Qué te diré,
sino que verás y sentirás aquí la grandeza de Dios, que mediante
unas pocas palabras da a entender como es todo en todas las
cosas? Todo lo cual remito a tí mismo, si leerlo quisieres, creyendo muy cierto que no me tacharás de vano alabador, viendo
tú mismo en tí la misma verdad y provecho.
Y porque tal fuente como esta, que agua tan clara echa de
sí para hacer tanto fruto, estaba tan turbia y casi llena de cieno,
por no estar el romance tan claro y tan propio, ni tan conforme
al latín como fuera razón; fui movido con zelo de esta perla
preciosa, que tan obscurecida estaba, y por eso tan poco gozada,
de sacarla de nuevo, cotejándola con el latín, en el cual el primer
autor la escribió; y quité lo que en el libro hasta aquí usado no
había estado conforme al latín. Declaré lo obscuro, para que
en ninguna cosa tropieces. Quité lo superfluo, añadí lo falto. Y
así con la gracia del Señor trabajé para presentarte este espejo
en que tú te mires, cuan limpio y claro yo supe; y de darte este
camino, en que andes, el más llano que yo pude.
Y aun porque lo traigas siempre contigo do quiera que fueres,
se imprimió pequeño, como lo ves; para que así como no es
pesado en lo de dentro, no lo sea en lo de fuera, y tengas un
compañero fiel, un consuelo en tus trabajos, un maestro en tus
dudas, un arte para orar al Señor, una regla para vivir, una
confianza para morir, uno que te diga de tí lo que tú mismo no
alcanzas, y en que veas quién es el Señor, que tal poder dio a los
hombres que tales palabras hablasen. Recibe pues este amigo, y
nunca de tí le apartes. Y después de leído tórnalo a leer; porque
nunca envejece, y siempre en unas mismas palabras entenderás
cosas nuevas, y verás algún rastro del Espíritu del Señor, que
nunca se agota. Y goza a tu placer y con buena voluntad de esta
dádiva que el Señor por su infinita bondad quiso darte, y con la
cual yo te quise servir en aclarártelo más que antes estaba. Y por
lo uno y por lo otro da gracias al Señor, y sábete aprovechar de
ello con el aparejo que las mercedes de Dios deben ser recibidas, o
a lo menos recíbelo con el amor que yo te le ofrezco.


### Ejemplo 2 de estilo castellano del quijote

y si como estando yo loco fuí parte para darle el gobierno de la ínsula, pudiera ahora, estando cuerdo, darle el de un reino, se le diera, porque la sencillez de su condición y fidelidad de su trato lo merece. Y volviéndose a Sancho, le dijo:—Perdóname, amigo, de la ocasión que te he dado de parecer loco como yo, haciéndote caer en el error, en que yo he caído, de que hubo y hay caballeros andantes en el mundo.—¡Ay!—respondió Sancho, llorando—. No se muera vuestra merced, señor mío, sino tome mi consejo y viva muchos años, porque la mayor locura que puede hacer un hombre en esta vida es dejarse morir, sin más ni más, sin que nadie le mate, ni otras manos le acaben que las de la melancolía. Mire no sea perezoso, sino levántese desa cama, y vámonos al campo vestidos de pastores, como tenemos concertado: quizá tras de alguna mata hallaremos a la señora doña Dulcinea desencantada, que no haya más que ver. Si es que se muere de pesar de verse vencido, écheme a mí la culpa, diciendo que por haber yo cinchado mal a Rocinante le derribaron; cuanto más, que vuestra merced habrá visto en sus libros de caballerías ser cosa ordinaria derribarse unos caballeros a otros, y el que es vencido hoy ser vencedor mañana
