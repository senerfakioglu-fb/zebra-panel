import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

part 'json_builder.dart';
part 'jsx_generator.dart';

void main() {
  runApp(const ZebraPanelApp());
}

class ZebraPanelApp extends StatelessWidget {
  const ZebraPanelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zebra Panel',
      theme: ThemeData(useMaterial3: true),
      home: const PanelPage(),
    );
  }
}

class PanelPage extends StatefulWidget {
  const PanelPage({super.key});

  @override
  State<PanelPage> createState() => _PanelPageState();
}

class _PanelPageState extends State<PanelPage> {
  String selectedType = "question";

  final titleController = TextEditingController();
  final questionController = TextEditingController();

  final optionAController = TextEditingController();
  final optionBController = TextEditingController();
  final optionCController = TextEditingController();

  final rowController = TextEditingController();
  final columnController = TextEditingController();

  final numberLineStartController = TextEditingController();
  final numberLineEndController = TextEditingController();
  final numberLineStepController = TextEditingController();

  List<List<TextEditingController>> cellControllers = [];

  void rebuildCells() {
    final rows = int.tryParse(rowController.text) ?? 0;
    final columns = int.tryParse(columnController.text) ?? 0;

    cellControllers = List.generate(
      rows,
      (r) => List.generate(columns, (c) => TextEditingController()),
    );
    print(cellControllers);
    setState(() {});
  }

  List<List<String>> getCells() {
    return cellControllers
        .map((row) => row.map((cell) => cell.text).toList())
        .toList();
  }

  Map<String, dynamic> buildJson() {
    return buildPanelJson(
      selectedType: selectedType,
      title: titleController.text,
      question: questionController.text,
      optionA: optionAController.text,
      optionB: optionBController.text,
      optionC: optionCController.text,
      rows: int.tryParse(rowController.text) ?? 0,
      columns: int.tryParse(columnController.text) ?? 0,
      cells: getCells(),
      numberLineStart: int.tryParse(numberLineStartController.text) ?? 0,
      numberLineEnd: int.tryParse(numberLineEndController.text) ?? 20,
      numberLineStep: int.tryParse(numberLineStepController.text) ?? 1,
    );
  }

  @override
  Widget build(BuildContext context) {
    final jsonText = const JsonEncoder.withIndent("  ").convert(buildJson());

    return Scaffold(
      appBar: AppBar(title: const Text("Zebra Üretim Paneli TEST")),
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: const InputDecoration(
                      labelText: "Sayfa Tipi",
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: "question",
                        child: Text("Question"),
                      ),
                      DropdownMenuItem(
                        value: "assessment",
                        child: Text("Assessment"),
                      ),
                      DropdownMenuItem(
                        value: "gridTable",
                        child: Text("Grid Table"),
                      ),
                      DropdownMenuItem(
                        value: "zebraInfo",
                        child: Text("Zebra Bilgi"),
                      ),
                      DropdownMenuItem(
                        value: "mathProblem",
                        child: Text("Math Problem"),
                      ),
                      DropdownMenuItem(
                        value: "numberLine",
                        child: Text("Number Line"),
                      ),
                    ],
                    onChanged: (v) {
                      setState(() {
                        selectedType = v!;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: "Başlık",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),

                  const SizedBox(height: 16),

                  if (selectedType != "mathProblem")
                    TextField(
                      controller: questionController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        labelText: selectedType == "zebraInfo"
                            ? "Zebra Bilgi Metni"
                            : "Soru / İçerik",
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),

                  const SizedBox(height: 16),

                  if (selectedType == "assessment") ...[
                    TextField(
                      controller: optionAController,
                      decoration: const InputDecoration(
                        labelText: "A Şıkkı",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: optionBController,
                      decoration: const InputDecoration(
                        labelText: "B Şıkkı",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: optionCController,
                      decoration: const InputDecoration(
                        labelText: "C Şıkkı",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ],

                  if (selectedType == "mathProblem") ...[
                    TextField(
                      controller: questionController,
                      decoration: const InputDecoration(
                        labelText: "Problem Metni",
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 4,
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 12),
                  ],

                  if (selectedType == "numberLine") ...[
                    TextField(
                      controller: questionController,
                      decoration: const InputDecoration(
                        labelText: "Soru Metni",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: numberLineStartController,
                      decoration: const InputDecoration(
                        labelText: "Başlangıç",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: numberLineEndController,
                      decoration: const InputDecoration(
                        labelText: "Bitiş",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: numberLineStepController,
                      decoration: const InputDecoration(
                        labelText: "Artış",
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 12),
                  ],

                  if (selectedType == "gridTable") ...[
                    TextField(
                      controller: rowController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Satır Sayısı",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: columnController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Kolon Sayısı",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: rebuildCells,
                      child: const Text("Tablo Hücrelerini Oluştur"),
                    ),
                    const SizedBox(height: 16),

                    for (int r = 0; r < cellControllers.length; r++) ...[
                      Text(
                        "${r + 1}. Satır",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      for (int c = 0; c < cellControllers[r].length; c++) ...[
                        TextField(
                          controller: cellControllers[r][c],
                          decoration: InputDecoration(
                            labelText: "Satır ${r + 1} / Kolon ${c + 1}",
                            border: const OutlineInputBorder(),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: 8),
                      ],
                      const SizedBox(height: 12),
                    ],
                  ],
                ],
              ),
            ),
          ),

          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: jsonText));
                        },
                        child: const Text("JSON Kopyala"),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final jsx = generateJsx(buildJson());

                          Clipboard.setData(ClipboardData(text: jsx));
                          // birazdan buraya JSX üretme kodu gelecek
                        },
                        child: const Text("JSX Oluştur"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Expanded(
                  child: Container(
                    color: Colors.black,
                    padding: const EdgeInsets.all(16),

                    child: SingleChildScrollView(
                      child: SelectableText(
                        jsonText,
                        style: const TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 16,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
