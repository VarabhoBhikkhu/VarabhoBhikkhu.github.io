---
name: Typst
description: Crear, editar, compilar y depurar documentos Typst de este proyecto (Typst 0.10.0). Úsala antes de tocar archivos .typ, ajustar maquetación, tablas o fuentes, o resolver errores de compilación.
---

# Typst en este proyecto

Proyecto de documentos Typst con la versión 0.10.0 (pre-1.0) instalada en `/usr/sbin/typst`.

## Flujo de trabajo

1. Compila desde la raíz del repo: `typst compile ejemplo.typ`. Genera `ejemplo.pdf` junto al `.typ`.
2. Para trabajo largo, usa `typst watch ejemplo.typ`.
3. Verifica siempre el resultado compilando y leyendo el PDF generado; un PDF viejo puede seguir ahí si la compilación falla.
4. Para revisar la maquetación con detalle, exporta PNG a `/tmp` y léelos:
   `typst compile --format png ejemplo.typ "/tmp/opencode/ejemplo-{n}.png"`
   En 0.10.0 el patrón de página es `{n}`, no `{p}`; sin patrón, la exportación PNG falla si hay más de una página.
5. Corrige los errores en orden: la compilación normalmente se detiene en el primero. Para salida compacta usa `typst compile --diagnostic-format short ejemplo.typ`.

## Sintaxis que suele fallar

- Modo marcado, distinto de Markdown/LaTeX: títulos `=`, `==`; negrita `*texto*`; cursiva `_texto_`; listas `-` y `+`; función `#funcion(...)`; contenido `[...]`; código `{...}`.
- Escapa los caracteres especiales como texto literal: `\#`, `\$`, `\*`, `\_`, `\@`.
- Las referencias `@etiqueta` exigen numeración. Sin `#set heading(numbering: "1.")`, `@intro` falla con "cannot reference heading without numbering".
- Matemáticas: `$x^2$` es inline; `$ x^2 $` (con espacios interiores) es bloque.
- `#set` aplica desde ese punto y dentro de su ámbito; `#show` define reglas de transformación. No existe un preámbulo global: todo va en el `.typ`.
- Paquetes: `#import "@preview/nombre:0.1.0": *` exige versión explícita y red la primera vez. Sin conexión, prefiere funciones nativas.
- Archivos locales: `#import "otro.typ": nombre`. Typst no lee fuera del root del proyecto; si hace falta, compila con `--root <dir>`.
- `lang: "es"` en `#set text(...)` activa separación silábica en español; el contenido del proyecto está en español.
- Fuentes instaladas verificadas: `New Computer Modern`, `Linux Libertine`, `DejaVu Sans`, `Source Code Pro`. Consulta `typst fonts` y no uses fuentes ausentes: Typst sustituye sin avisar.
- Las rutas de imágenes se resuelven respecto al `.typ`, no al directorio desde el que ejecutas el comando.

## Plantilla mínima

```typst
#set document(title: "Título", author: "Autor")
#set page(paper: "a4", margin: 2cm, numbering: "1 / 1")
#set text(font: "New Computer Modern", size: 11pt, lang: "es")
#set heading(numbering: "1.")

= Sección <seccion>

Ver @seccion.
```

## Errores y trampas

- "file outside root": usa `--root <dir>` o mueve el archivo dentro del proyecto.
- Comprueba el código de salida de `typst compile`; no confíes en que el PDF existe.
- 0.10.0 es pre-1.0: antes de copiar sintaxis de la documentación web, confirma que existe en esta versión (`typst --version`); no asumas funciones de Typst ≥0.11.
- `*.pdf` y `*.png` son artefactos generados; no los edites a mano ni los trates como fuente.
