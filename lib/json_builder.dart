part of 'main.dart';

Map<String, dynamic> buildPanelJson({
  required String selectedType,
  required String title,
  required String question,
  required String optionA,
  required String optionB,
  required String optionC,
  required int rows,
  required int columns,
  required List<List<String>> cells,
  required int numberLineStart,
  required int numberLineEnd,
  required int numberLineStep,
}) {
  return {
    "type": selectedType,
    "title": title,

    if (selectedType == "question") "question": question,

    if (selectedType == "zebraInfo") "info": question,

    if (selectedType == "assessment") ...{
      "question": question,
      "choices": [optionA, optionB, optionC],
    },

    if (selectedType == "mathProblem") ...{
      "question": question,
      "answerArea": true,
    },
    if (selectedType == "numberLine") ...{
      "question": question,
      "start": numberLineStart,
      "end": numberLineEnd,
      "step": numberLineStep,
    },

    if (selectedType == "gridTable") ...{
      "rows": rows,
      "columns": columns,
      "cells": cells,
    },
  };
}
