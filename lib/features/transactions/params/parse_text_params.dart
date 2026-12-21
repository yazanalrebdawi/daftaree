class ParseTextParams {
  const ParseTextParams({required this.text});

  final String text;

  Map<String, dynamic> toJson() => {'text': text};
}
