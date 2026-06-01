part of 'main.dart';

String escapeJsx(String text) {
  return text
      .replaceAll(r'\', r'\\')
      .replaceAll('"', r'\"')
      .replaceAll('\n', r'\r');
}

String generateJsx(Map<String, dynamic> data) {
  final type = data["type"];

  if (type == "question") {
    return '''
addQuestion(page, "${escapeJsx(data["question"] ?? "")}");
''';
  }

  if (type == "zebraInfo") {
    return '''
addZebraInfo(page, "${escapeJsx(data["info"] ?? "")}");
''';
  }

  if (type == "assessment") {
    final choices = data["choices"] as List;

    return '''
addAssessmentQuestion(
  page,
  "${escapeJsx(data["question"] ?? "")}",
  [
    "${escapeJsx(choices[0])}",
    "${escapeJsx(choices[1])}",
    "${escapeJsx(choices[2])}"
  ]
);
''';
  }

  if (type == "mathProblem") {
    return '''
addMathProblem(
  page,
  "${escapeJsx(data["question"] ?? "")}"
);
''';
  }
  if (type == "numberLine") {
    return '''
addNumberLine(
  page,
  "${escapeJsx(data["question"] ?? "")}",
  ${data["start"]},
  ${data["end"]},
  ${data["step"]}
);
''';
  }

  if (type == "gridTable") {
    return '''
addGridTable(
  page,
  ${jsonEncode(data["cells"])}
);
''';
  }

  return "// JSX oluşturulamadı";
}
