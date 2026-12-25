require 'rdoc'
require 'rdoc/markdown'

markdown = File.read(File.expand_path('../content/frames-privacy.md', __dir__), encoding: 'UTF-8')
options = RDoc::Options.new
options.output_decoration = false
options.pipe = true
formatter = RDoc::Markup::ToHtml.new(options)
policy = RDoc::Markdown.parse(markdown).accept(formatter)

puts <<~HTML
  <!doctype html>
  <html lang="en">
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Frames · Privacy policy</title>
  <link rel="icon" href="../icon.png">
  <link rel="stylesheet" href="../style.css">
  <main>
    <div class="brand"><img src="../icon.png" alt="" width="44" height="44">Frames</div>
  #{policy.rstrip}
  </main>
  </html>
HTML
