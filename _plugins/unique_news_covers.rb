# frozen_string_literal: true

require "cgi"
require "digest"
require "fileutils"

module UniqueNewsCovers
  NEWS = %r{\A/assets/img/ai-news-manga-\d{4}-\d{2}-\d{2}\.png\z}.freeze
  DIRECTORY = "assets/img/news-covers"
  COLORS = [
    %w[#10233e #356fac #72e4dc], %w[#301631 #963964 #ffbd8e],
    %w[#15312b #24765b #d1f894], %w[#25213d #6352aa #d9c9ff],
    %w[#362618 #9a5935 #ffd598], %w[#162b45 #346a96 #fff29b]
  ].freeze

  class CoverFile < Jekyll::StaticFile
    def initialize(site, filename, svg)
      super(site, site.source, DIRECTORY, filename)
      @svg = svg
    end

    def write(dest)
      output = destination(dest)
      FileUtils.mkdir_p(File.dirname(output))
      File.write(output, @svg, encoding: "UTF-8")
      true
    end
  end

  def self.title_lines(title, width = 34, limit = 4)
    lines = [+""]
    used = 0
    title.gsub(/\s+/, " ").strip.scan(/\X/).each do |char|
      cells = char.ascii_only? ? 1 : 2
      if used + cells > width
        if lines.length == limit
          lines[-1] = lines[-1].sub(/\X\z/, "") + "…"
          break
        end
        lines << +""
        used = 0
      end
      lines[-1] << char
      used += cells
    end
    lines
  end

  def self.svg(title, date, seed)
    bg, mid, accent = COLORS[seed % COLORS.length]
    escaped_title = CGI.escapeHTML(title)
    lines = title_lines(title).each_with_index.map do |line, i|
      %(<tspan x="78" y="#{270 + i * 71}">#{CGI.escapeHTML(line)}</tspan>)
    end.join
    motif = case seed % 3
            when 0
              '<circle cx="1025" cy="125" r="164"/><circle cx="1025" cy="125" r="116"/><circle cx="1025" cy="125" r="66"/>'
            when 1
              '<path d="M840 96h270l-135 233z M915 122h214l-107 185z"/>'
            else
              '<path d="M855 70h270v215H855z M900 115h180v125H900z M944 153h93v50h-93z"/>'
            end
    <<~SVG
      <svg xmlns="http://www.w3.org/2000/svg" width="1200" height="675" viewBox="0 0 1200 675" role="img" aria-labelledby="headline">
        <title id="headline">#{escaped_title}</title>
        <defs><linearGradient id="background" x2="1" y2="1"><stop stop-color="#{bg}"/><stop offset="1" stop-color="#{mid}"/></linearGradient></defs>
        <rect width="1200" height="675" fill="url(#background)"/>
        <g fill="none" stroke="#{accent}" stroke-width="4" opacity=".32">#{motif}</g>
        <rect x="78" y="86" width="68" height="6" rx="3" fill="#{accent}"/>
        <text x="78" y="152" fill="#{accent}" font-family="sans-serif" font-weight="700" font-size="28" letter-spacing="4">AI NEWS　#{date}</text>
        <text fill="#f8fafc" font-family="'Noto Sans JP','Yu Gothic','Hiragino Sans',sans-serif" font-size="50" font-weight="700">#{lines}</text>
        <path d="M78 598h1044" stroke="#{accent}" opacity=".45"/>
        <text x="78" y="640" fill="#f8fafc" font-family="sans-serif" font-size="23" opacity=".8">garyohosu.github.io</text>
      </svg>
    SVG
  end

  # Select the earliest source image for each group of byte-identical copies.
  # A distinct illustration stays intact even if the post has the same title.
  def self.replace_copies(site)
    groups = Dir.glob(File.join(site.source, "assets/img/ai-news-manga-*.png"))
                .select { |file| File.file?(file) }
                .sort.group_by { |file| File.size(file) }
                .values.select { |files| files.length > 1 }
                .flat_map { |files| files.group_by { |file| Digest::SHA256.file(file).hexdigest }.values }
    copies = groups.flat_map { |files| files.drop(1) }.to_h do |path|
      ["/assets/img/#{File.basename(path)}", true]
    end

    site.posts.docs.each do |post|
      image = post.data["image"]
      path = image.is_a?(Hash) ? image["path"] : image
      next unless path.is_a?(String) && NEWS.match?(path) && copies[path]

      title = post.data["title"].to_s
      date = path[/\d{4}-\d{2}-\d{2}/]
      hash = Digest::SHA256.hexdigest("#{post.relative_path}\0#{title}")
      filename = "#{date}-#{hash[0, 12]}.svg"
      site.static_files << CoverFile.new(site, filename, svg(title, date, hash[0, 8].to_i(16)))
      post.data["image"] = (image.is_a?(Hash) ? image.dup : {}).merge(
        "path" => "/#{DIRECTORY}/#{filename}", "alt" => title
      )
      # Chirpy already shows the front-matter cover in the article. Do not
      # also show the old copied illustration in a standalone Markdown line.
      old = Regexp.escape(path)
      post.content = post.content.gsub(/^[ \t]*!\[[^\]\r\n]*\]\(#{old}(?:[ \t]+"[^"\r\n]*")?\)[ \t]*\r?\n?/, "")
    end
  end
end

Jekyll::Hooks.register :site, :pre_render do |site, _payload|
  UniqueNewsCovers.replace_copies(site)
end
