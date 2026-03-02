import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/utils.dart';

class DefaultHtmlWidget extends StatelessWidget {
  final String htmlData;
  final int? maxLines;
  final Map<String, Style>? style;
  final bool isSelectable;

  const DefaultHtmlWidget({
    Key? key,
    required this.htmlData,
    this.style,
    this.maxLines = 2,
    this.isSelectable = false,
  }) : super(key: key);

  static Map<String, Style> defaultStyle = {
    "html": Style(
      color: GicColors.black2,
      fontFamily: FontFamily.roboto,
    ),
  };

  @override
  Widget build(BuildContext context) {
    defaultStyle.addAll(style ?? {});
    if (isSelectable) {
      return SelectableHtml(
        data: htmlData,
        onLinkTap: (url, _, __, ___) {
          if (url != null) {
            Utils.openUrl(url);
          }
        },
        style: defaultStyle,
      );
    }

    return Html(
      data: htmlData,
      onLinkTap: (url, _, __, ___) {
        if (url != null) {
          Utils.openUrl(url);
        }
      },
      style: defaultStyle,
    );
  }
}
