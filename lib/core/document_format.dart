class FormatPart {
  final String text;
  final bool bold, italic, underline;
  const FormatPart(
    this.text, {
    this.bold = false,
    this.italic = false,
    this.underline = false,
  });
}

class FormatLine {
  final List<FormatPart> parts;
  final bool heading, bullet;
  const FormatLine(this.parts, {this.heading = false, this.bullet = false});
}

List<FormatLine> formatDocument(String value) {
  final pattern = RegExp(r'\*\*([^*]+)\*\*|__([^_]+)__|\*([^*]+)\*');
  return value.split('\n').map((line) {
    final heading = line.startsWith('# '), bullet = line.startsWith('- ');
    if (heading || bullet) line = line.substring(2);
    final parts = <FormatPart>[];
    var offset = 0;
    for (final m in pattern.allMatches(line)) {
      if (m.start > offset)
        parts.add(FormatPart(line.substring(offset, m.start)));
      parts.add(
        FormatPart(
          m.group(1) ?? m.group(2) ?? m.group(3)!,
          bold: m.group(1) != null,
          underline: m.group(2) != null,
          italic: m.group(3) != null,
        ),
      );
      offset = m.end;
    }
    if (offset < line.length) parts.add(FormatPart(line.substring(offset)));
    return FormatLine(parts, heading: heading, bullet: bullet);
  }).toList();
}
