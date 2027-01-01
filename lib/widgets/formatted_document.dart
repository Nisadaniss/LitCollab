import 'package:flutter/material.dart';

import '../core/document_format.dart';

class FormattedDocument extends StatelessWidget {
  final String content;
  const FormattedDocument({super.key, required this.content});
  @override
  Widget build(BuildContext context) => SelectableText.rich(
    TextSpan(
      children: [
        for (final line in formatDocument(content)) ...[
          if (line.bullet) const TextSpan(text: '• '),
          for (final part in line.parts)
            TextSpan(
              text: part.text,
              style: TextStyle(
                fontWeight: line.heading || part.bold
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: line.heading ? 21 : 16,
                fontStyle: part.italic ? FontStyle.italic : FontStyle.normal,
                decoration: part.underline
                    ? TextDecoration.underline
                    : TextDecoration.none,
              ),
            ),
          const TextSpan(text: '\n'),
        ],
      ],
    ),
  );
}
