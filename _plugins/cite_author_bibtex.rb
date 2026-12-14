# Lets a publication show a shortened author line on the page while its "Bib"
# block gives the full author list. Large collaborations (e.g. 379 authors)
# are listed in `author` as "First, A. and {...} and Zhang, Kangqi and others";
# put the full list in `cite_author` and it replaces `author` in the BibTeX.
#
# Wraps al_folio_core's hideCustomBibtex filter, so `super` runs the gem's own
# field filtering. The gem is loaded from `plugins:` in _config.yml, which
# happens after _plugins/, so the filter is registered once the site is set up.
module CiteAuthorBibtex
  CITE_AUTHOR_LINE = /^\s*cite_author\s*=\s*\{(.*)\},?[ \t]*\n?/
  AUTHOR_LINE = /^(\s*author\s*=\s*\{).*(\},?)[ \t]*$/

  def hideCustomBibtex(input)
    input = input.to_s
    match = input.match(CITE_AUTHOR_LINE)
    return super(input) unless match

    output = super(input.sub(CITE_AUTHOR_LINE, ""))
    output.sub(AUTHOR_LINE) { "#{Regexp.last_match(1)}#{match[1]}#{Regexp.last_match(2)}" }
  end
end

Jekyll::Hooks.register :site, :after_init do
  Liquid::Template.register_filter(CiteAuthorBibtex)
end
