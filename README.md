# qmd-ptm-table-style

A Quarto extension for creating 

## Installation

```bash
quarto add calote/qmd-ptm-table-style
```

Or copy the `_extensions/qmd-ptm-table-style/` folder into your project.

## Basic Usage

Create a `.qmd` file with the following YAML front matter:

```yaml
---
title: "My Presentation"
author: "Author Name"
date: today
format: qmd-ptm-table-style
---
```

Then render with:

```bash
quarto render my-presentation.qmd
```



## ¿Qué hace este filtro?

`table-style` es un filtro Lua que envuelve tablas Markdown en bloques de
estilo Typst. Permite aplicar:

- Estilo **booktabs** (solo líneas horizontales, sin bordes verticales)
- Estilo con **todos los bordes** (comportamiento por defecto de Typst)
- **Alineación** horizontal de la tabla: izquierda, centro o derecha
- **Escala** proporcional para reducir o ampliar la tabla
- **Negrita** automática en la primera fila (cabecera)

El filtro **solo actúa en formato Typst**; en HTML y PDF las tablas se
renderizan con normalidad ignorando las clases y atributos.


## Activar el filtro {#sec-table-style-activar}

El filtro está disponible como extensión local en `_extensions/qmd-ptm-table-style/`.
Actívalo en el YAML del documento:

```yaml
    filters:
      - qmd-ptm-table-style
```

Para usarlo en un proyecto externo, copia la carpeta
`_extensions/qmd-ptm-table-style/` a la raíz de ese proyecto.

## Uso básico {#sec-table-style-uso}

Envuelve la tabla en un div con la clase `.booktabs` o `.allborders`:

```markdown
::: {.booktabs}
| Columna 1 | Columna 2 |
|:---|:---:|
| Dato A    | 1         |
| Dato B    | 2         |
:::
```

## Atributos disponibles {#sec-table-style-atributos}

| Atributo | Valores posibles | Defecto | Descripción |
|:---|:---|:---:|:---|
| *(clase)* | `.booktabs` | — | Solo líneas horizontales |
| *(clase)* | `.allborders` | — | Todos los bordes (defecto Typst) |
| `align` | `center`, `left`, `right`, `none` | `center` | Alineación horizontal |
| `scale` | Decimal, p. ej. `0.8` | sin escala | Factor de escala (0.8 = 80%) |
| `bold-header` | `true`, `false` | `true` | Primera fila en negrita |

## Ejemplos {#sec-table-style-ejemplos}

**Booktabs centrada con cabecera en negrita (todo por defecto):**

```markdown
::: {.booktabs}
| Región/país | Hombres | Mujeres |
|:---|:---:|:---:|
| Europa | 75 | 82 |
| Asia   | 71 | 75 |

: Esperanza de vida {tbl-colwidths="[60,20,20]"}
:::
```

**Reducida al 80%, alineada a la izquierda:**

```markdown
::: {.booktabs align="left" scale="0.8"}
| Región/país | Hombres | Mujeres |
|:---|:---:|:---:|
| Europa | 75 | 82 |
:::
```

**Sin negrita en la cabecera:**

```markdown
::: {.booktabs bold-header="false"}
| Región/país | Hombres | Mujeres |
|:---|:---:|:---:|
| Europa | 75 | 82 |
:::
```

**Todos los bordes, reducida y alineada a la derecha:**

```markdown
::: {.allborders align="right" scale="0.75"}
| Región/país | Hombres | Mujeres |
|:---|:---:|:---:|
| Europa | 75 | 82 |
:::
```

**Tabla de ejemplo (visible en HTML):**

::: {.booktabs}
| Región/país | Hombres | Mujeres |
|:---|:---:|:---:|
| Países más desarrollados | 72 | 79 |
| Países menos desarrollados | 63 | 66 |
| África subsahariana | 49 | 52 |
| Brasil | 65 | 72 |
| Japón | 77 | 84 |

: Esperanza de vida al nacer {tbl-colwidths="[60,20,20]"}
:::

::: {.callout-note}
En HTML el div `.booktabs` no produce ningún efecto visual: las clases y
atributos de Typst se ignoran. El estilo booktabs se aplica únicamente al
renderizar en formato Typst.
:::

## Ejemplos adicionales {#sec-table-style-adicionales}


**Combinación de escala, alineación y todos los bordes:**

```markdown
::: {.allborders align="center" scale="0.85"}
| Parámetro     | Tipo    | Defecto  | Descripción                     |
|:--------------|:-------:|:--------:|:--------------------------------|
| `align`       | string  | `center` | Alineación horizontal           |
| `scale`       | decimal | —        | Factor de escala (0.9 = 90 %)   |
| `bold-header` | bool    | `true`   | Cabecera en negrita             |
| clase         | string  | —        | `.booktabs` o `.allborders`     |

: Resumen de atributos del filtro {tbl-colwidths="[20,12,14,54]"}
:::
```


**Tabla booktabs sin negrita en la cabecera y reducida al 75 %:**


```markdown
::: {.booktabs bold-header="false" scale="0.75" align="left"}
| Formato  | Tipografía | Tablas   | Filtros Lua |
|:---------|:----------:|:--------:|:-----------:|
| HTML     | CSS        | Pandoc   | Sí          |
| Typst    | Typst      | Nativa   | Sí          |
| PDF      | LaTeX      | Pandoc   | Sí          |

: Comparativa de formatos Quarto
:::
```

**Tabla amplia a escala completa con todos los bordes:**

```markdown
::: {.allborders align="center"}
| Región                     | 2000 | 2005 | 2010 | 2015 | 2020 |
|:---------------------------|:----:|:----:|:----:|:----:|:----:|
| Europa                     | 74   | 76   | 78   | 80   | 81   |
| América del Norte          | 76   | 77   | 78   | 79   | 79   |
| Asia Oriental              | 71   | 73   | 75   | 77   | 78   |
| África subsahariana        | 50   | 53   | 57   | 61   | 63   |

: Esperanza de vida al nacer por región (años) {tbl-colwidths="[40,12,12,12,12,12]"}
:::
```

