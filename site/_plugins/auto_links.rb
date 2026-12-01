
require 'jekyll'
require 'uri'

Jekyll::Hooks.register :pages, :post_render do |page|
  next unless page.html?

  page.output = page.output.gsub(
    %r{(?<!["'=/>])https?://[^\s<>"']+}
  ) do |url|

    # Keep punctuation outside the link
    trailing = url.slice!(/[.,;:!?)\]]+\z/) || ""

    begin
      uri = URI.parse(url)

      if uri.is_a?(URI::HTTP) && uri.host
        %(<a href="#{url}" target="_blank" rel="noopener noreferrer">#{url}</a>#{trailing})
      else
        url + trailing
      end
    rescue URI::InvalidURIError
      url + trailing
    end
  end
end

