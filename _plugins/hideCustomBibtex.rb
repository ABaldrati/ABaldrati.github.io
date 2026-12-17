module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
      keywords = @context.registers[:site].config['filtered_bibtex_keywords']
      # Skip comments and custom field prefixes (e.g. abbr and abbrtype), keeping values intact.
      input.each_line.reject { |line| line.lstrip.start_with?('%', *keywords) }.join
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
