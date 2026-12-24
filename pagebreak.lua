-- pagebreak.lua
function RawBlock(el)
  if el.format == "html" and el.text:match("page%-break%-after:%s*always") then
    if FORMAT:match("odt") then
      return pandoc.RawBlock(
        "opendocument",
        '<text:p text:style-name="Pagebreak"/>'
      )
    elseif FORMAT:match("latex") then
      return pandoc.RawBlock("latex", "\\newpage")
    end
  end
  return nil
end