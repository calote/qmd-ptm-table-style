-- table-style.lua
-- Aplica estilos de tabla Typst usando clases en divs de Quarto.
--
-- Uso en el documento Markdown:
--
--   ::: {.booktabs}
--   ::: {.booktabs align="left"}
--   ::: {.booktabs scale="0.8"}
--   ::: {.booktabs align="right" scale="0.75"}
--   | col1 | col2 |
--   |:-----|:----:|
--   | a    | b    |
--   :::
--
-- Clases disponibles:
--   .booktabs   -> solo líneas horizontales (estilo booktabs)
--   .allborders -> todos los bordes (estilo por defecto de Typst)
--
-- Atributos opcionales:
--   align="center|left|right|none"  (defecto: "center")
--   scale="0.8"                     (factor decimal; p.ej. 0.8 = 80%)
--   bold-header="true|false"        (defecto: "true")
--
-- Los set/show rules se aplican dentro de un bloque de contenido #[...]
-- de Typst, por lo que su alcance queda limitado a la tabla en cuestión
-- y no afecta al resto del documento.

-- Comprueba si el formato de salida es Typst (cualquier variante)
local function is_typst()
  return FORMAT:match("typst") ~= nil
end

-- Para restringir a un formato concreto (p.ej. "memo-typst"), usa en su lugar:
-- local function is_typst()
--   return quarto.doc.is_format("memo-typst")
-- end

-- Para una lista de formatos específicos:
-- local target_formats = {"typst", "memo-typst"}
-- local function is_typst()
--   for _, fmt in ipairs(target_formats) do
--     if quarto.doc.is_format(fmt) then return true end
--   end
--   return false
-- end

local booktabs_stroke = [[#set table(
  stroke: (x, y) => (
    top: if y <= 1 { 0.5pt + black } else { 0pt },
    bottom: 0.5pt + black,
    left: 0pt,
    right: 0pt,
  )
)]]

local default_stroke = "#set table(stroke: 0.05em + black)"

-- Genera el show rule de Typst para alineación y/o escala.
-- Devuelve nil si no se aplica ninguna transformación.
local function make_show_rule(align_val, scale_val)
  local inner

  if scale_val then
    local pct = math.floor(tonumber(scale_val) * 100 + 0.5)
    inner = string.format("#scale(x: %d%%, y: %d%%)[#it]", pct, pct)
  else
    inner = "#it"
  end

  if align_val and align_val ~= "none" and align_val ~= "" then
    return string.format("#show table: it => align(%s)[%s]", align_val, inner)
  elseif scale_val then
    return string.format("#show table: it => %s", inner)
  else
    return nil
  end
end

local bold_header_rule = "#show table.cell.where(y: 0): strong"

-- Envuelve el contenido del div en un bloque #[...] de Typst.
-- Los set/show rules dentro de #[...] quedan limitados a ese bloque,
-- por lo que no afectan a las tablas posteriores del documento.
local function build_blocks(content, stroke_style, align_val, scale_val, bold_header)
  local show_rule = make_show_rule(align_val, scale_val)

  -- Abre el bloque de contenido Typst e incluye los rules
  local before_parts = { "#[", stroke_style }
  if bold_header then
    table.insert(before_parts, bold_header_rule)
  end
  if show_rule then
    table.insert(before_parts, show_rule)
  end

  local blocks = {}
  table.insert(blocks, pandoc.RawBlock("typst", table.concat(before_parts, "\n")))
  for _, block in ipairs(content) do
    table.insert(blocks, block)
  end
  -- Cierra el bloque de contenido Typst
  table.insert(blocks, pandoc.RawBlock("typst", "]"))
  return blocks
end

function Div(el)
  if not is_typst() then
    return el
  end

  local align_val = el.attributes["align"] or "center"
  local scale_val = el.attributes["scale"]
  -- bold-header activo por defecto; se desactiva solo con "false" explícito
  local bold_header = el.attributes["bold-header"] ~= "false"

  if el.classes:includes("booktabs") then
    return build_blocks(el.content, booktabs_stroke, align_val, scale_val, bold_header)
  end

  if el.classes:includes("allborders") then
    return build_blocks(el.content, default_stroke, align_val, scale_val, bold_header)
  end
end
