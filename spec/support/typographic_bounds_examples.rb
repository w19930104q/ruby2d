# Shared examples for the typographic bounds every text object reports.
#
# Scalable (`Text`) and bitmap (`BitmapText`) text describe their layout with
# the same box: `x`/`y` is its top-left corner, `width` the line's width, and
# `height` the full line height, whatever glyphs the line holds. Layout that
# derives from those bounds — a caret spanning `y` to `y + height` just past
# `x + width`, an underline at `y + height` — comes out the same for either
# font kind, so both run the same examples here. Include with the class and
# the kwargs its constructor takes beyond the content:
#
#   include_examples 'typographic bounds', Text, size: 20
#   include_examples 'typographic bounds', BitmapText, scale: 3
shared_examples 'typographic bounds' do |klass, kwargs = {}|
  it 'frames the text from its top bound y to its bottom bound y + height' do
    t = klass.new('Ag', x: 40, y: 30, **kwargs)
    expect(t.contains?(t.x, t.y)).to be true
    expect(t.contains?(t.x, t.y + t.height)).to be false
  end

  it 'keeps the line height whatever glyphs the line holds' do
    plain = klass.new('hello', **kwargs)
    mixed = klass.new('Agj|', **kwargs)
    expect(mixed.height).to eq(plain.height)
  end

  it 'keeps a zero-width, line-tall box for empty content, so a caret keeps its height' do
    t = klass.new('hello', **kwargs)
    line_height = t.height
    t.content = ''
    expect(t.width).to eq(0)
    expect(t.height).to eq(line_height)
  end

  it 'grows the line width as content is appended, so a caret tracks the end of the line' do
    t = klass.new('ab', **kwargs)
    end_of_line = t.x + t.width
    t.content = 'abc'
    expect(t.x + t.width).to be > end_of_line
  end
end
