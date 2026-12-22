module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
	    keywords = @context.registers[:site].config['filtered_bibtex_keywords']

      # Preprints: cite the arXiv number instead of the placeholder journal shown on the site
      if (arxiv_id = input[/^\s*arxiv\s*=\s*\{([^}]+)\}/, 1])
        input = input.sub(/^(\s*journal\s*=\s*)\{(?:preprint|arxiv)\}/, "\\1{arXiv preprint arXiv:#{arxiv_id}}")
      end

	    keywords.each do |keyword|
		    input = input.gsub(/^.*\b#{keyword}\b *= *\{.*$\n/, '')
	    end

      # Clean superscripts in author lists
      input = input.gsub(/^.*\bauthor\b *= *\{.*$\n/) { |line| line.gsub(/[*†‡§¶‖&^]/, '') }

      return input
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
