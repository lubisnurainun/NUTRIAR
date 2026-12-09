import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../services/scan_history_service.dart';
import '../services/user_services.dart';
import 'package:image_picker/image_picker.dart';

class AnalysisResult {
  final String recommendation;
  final String riskLevel;
  final String reason;

  AnalysisResult({
    required this.recommendation,
    required this.riskLevel,
    required this.reason,
  });
}

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  File? imageFile;

  String scannedText = "";
  bool isLoading = false;

  final picker = ImagePicker();

  double parseNumber(String value) {
    final number = RegExp(r'(\d+(?:[.,]\d+)?)').firstMatch(value);

    if (number == null) {
      return 0;
    }

    return double.tryParse(number.group(1)!.replaceAll(',', '.')) ?? 0;
  }

  Map<String, dynamic> analyzeNutrition(Map<String, String> nutrition) {
    double sugar = parseNumber(nutrition["Gula"] ?? "0");

    double sodium = parseNumber(nutrition["Garam"] ?? "0");

    double saturatedFat = parseNumber(nutrition["Lemak Jenuh"] ?? "0");

    double calories = parseNumber(nutrition["Energi"] ?? "0");

    int riskScore = 0;

    List<String> reasons = [];

    // GULA
    if (sugar > 15) {
      riskScore = 2;
      reasons.add("Gula tinggi (${sugar.toStringAsFixed(0)} g)");
    } else if (sugar > 5) {
      riskScore = riskScore < 1 ? 1 : riskScore;
      reasons.add("Gula sedang (${sugar.toStringAsFixed(0)} g)");
    }

    // NATRIUM
    if (sodium > 300) {
      riskScore = 2;
      reasons.add("Natrium tinggi (${sodium.toStringAsFixed(0)} mg)");
    } else if (sodium > 120) {
      riskScore = riskScore < 1 ? 1 : riskScore;
      reasons.add("Natrium sedang (${sodium.toStringAsFixed(0)} mg)");
    }

    // LEMAK JENUH
    if (saturatedFat > 5) {
      riskScore = 2;
      reasons.add("Lemak jenuh tinggi (${saturatedFat.toStringAsFixed(0)} g)");
    } else if (saturatedFat > 2) {
      riskScore = riskScore < 1 ? 1 : riskScore;
      reasons.add("Lemak jenuh sedang (${saturatedFat.toStringAsFixed(0)} g)");
    }

    // KALORI
    if (calories > 250) {
      riskScore = 2;
      reasons.add("Kalori tinggi (${calories.toStringAsFixed(0)} kkal)");
    } else if (calories > 100) {
      riskScore = riskScore < 1 ? 1 : riskScore;
      reasons.add("Kalori sedang (${calories.toStringAsFixed(0)} kkal)");
    }

    String recommendation;
    String riskLevel;

    if (riskScore == 0) {
      recommendation = "Aman Dikonsumsi";
      riskLevel = "low";
    } else if (riskScore == 1) {
      recommendation = "Perlu Dibatasi";
      riskLevel = "medium";
    } else {
      recommendation = "Tidak Disarankan";
      riskLevel = "high";
    }

    return {
      "recommendation": recommendation,
      "riskLevel": riskLevel,
      "analysisReason": reasons.join(", "),
    };
  }

  Future<void> saveScanHistory() async {
    final nutrition = parseNutrition(scannedText);
    print("HASIL NUTRITION:");
    print(nutrition);
    final analysis = analyzeNutrition(nutrition);
    final userId = await UserService.getUserId();

    if (userId == null || userId.isEmpty) {
      return;
    }

    await ScanHistoryService.saveScan(
      userId: userId,

      productName: "Produk Scan",

      servingSize: nutrition["Takaran Saji"] ?? "-",

      calories: parseNumber(nutrition["Energi"] ?? "0"),

      fat: parseNumber(nutrition["Lemak Total"] ?? "0"),

      saturatedFat: parseNumber(nutrition["Lemak Jenuh"] ?? "0"),

      protein: parseNumber(nutrition["Protein"] ?? "0"),

      carbohydrate: parseNumber(nutrition["Karbohidrat"] ?? "0"),

      sugar: parseNumber(nutrition["Gula"] ?? "0"),

      fiber: parseNumber(nutrition["Serat"] ?? "0"),

      sodium: parseNumber(nutrition["Garam"] ?? "0"),

      cholesterol: parseNumber(nutrition["Kolesterol"] ?? "0"),

      recommendation: analysis["recommendation"],
      riskLevel: analysis["riskLevel"],
      analysisReason: analysis["analysisReason"],
    );

    print("SCAN HISTORY BERHASIL DISIMPAN");
  }

  // PICK IMAGE
  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(
      source: source,
      imageQuality: 100,
    );

    if (pickedFile == null) return;

    setState(() {
      imageFile = File(pickedFile.path);
      scannedText = "";
    });

    await scanText();
  }

  // OCR
  Future<void> scanText() async {
    if (imageFile == null) return;

    setState(() {
      isLoading = true;
    });

    try {
      final inputImage = InputImage.fromFile(imageFile!);

      final textRecognizer = TextRecognizer(
        script: TextRecognitionScript.latin,
      );

      final RecognizedText recognizedText = await textRecognizer.processImage(
        inputImage,
      );

      List<TextLine> allLines = [];

      // AMBIL SEMUA LINE

      for (TextBlock block in recognizedText.blocks) {
        for (TextLine line in block.lines) {
          // skip noise kecil
          if (line.text.trim().length <= 1) {
            continue;
          }

          allLines.add(line);
        }
      }

      // SORT OCR LEBIH STABIL

      allLines.sort((a, b) {
        final ay = a.boundingBox.top;
        final by = b.boundingBox.top;

        final ax = a.boundingBox.left;
        final bx = b.boundingBox.left;

        // tolerance kecil
        const rowTolerance = 8;

        // kalau masih 1 baris
        if ((ay - by).abs() < rowTolerance) {
          return ax.compareTo(bx);
        }

        // beda baris
        return ay.compareTo(by);
      });

      // BUILD FINAL TEXT

      String finalText = "";

      for (final line in allLines) {
        String text = line.text.trim();

        // CLEAN OCR DASAR

        // 160mg -> 160 mg
        text = text.replaceAllMapped(
          RegExp(r'(\d)(mg|g|ml|kkal)'),
          (m) => "${m.group(1)} ${m.group(2)}",
        );

        // 9g -> 9 g
        text = text.replaceAllMapped(
          RegExp(r'(\d)(g|mg|ml)'),
          (m) => "${m.group(1)} ${m.group(2)}",
        );

        // Proteln -> Protein
        text = text.replaceAll("Proteln", "Protein");
        text = text.replaceAll("proteln", "protein");

        // Kabohidrat -> Karbohidrat
        text = text.replaceAll("Kabohidrat", "Karbohidrat");

        // Gala -> Gula
        text = text.replaceAll("Gala", "Gula");
        text = text.replaceAll("gu1a", "gula");
        text = text.replaceAll("guia", "gula");
        text = text.replaceAll("guia", "gula");
        text = text.replaceAll("guia total", "gula total");

        // Energl -> Energi
        text = text.replaceAll("Energl", "Energi");

        // SKIP % AKG SAJA
        if (text.trim() == "%" ||
            text.trim() == "%AKG" ||
            text.trim() == "%AKG*") {
          continue;
        }

        finalText += "$text\n";
      }

      scannedText = finalText;

      await saveScanHistory();

      await textRecognizer.close();
    } catch (e) {
      scannedText = "ERROR OCR:\n$e";
    }

    setState(() {
      isLoading = false;
    });
  }

  String normalizeText(String text) {
    String t = text.toLowerCase();
    t = t.replaceAllMapped(RegExp(r'\b(\d+)8\b'), (m) => '${m.group(1)} g');

    t = t.replaceAll("kcal", "kkal");
    t = t.replaceAll("kkai", "kkal");
    t = t.replaceAll(RegExp(r'\bkal\b'), "kkal");

    t = t.replaceAll("energl", "energi");
    t = t.replaceAll("energ!", "energi");
    t = t.replaceAll("energ1", "energi");

    t = t.replaceAll("sajl", "saji");
    t = t.replaceAll("sajlan", "sajian");

    t = t.replaceAll("mq", "mg");

    t = t.replaceAllMapped(RegExp(r'lemak\s*j+enuh'), (m) => "lemak jenuh");

    t = t.replaceAllMapped(
      RegExp(r'serat\s*pangan|seratpangan'),
      (m) => "serat pangan",
    );

    t = t.replaceAllMapped(RegExp(r'\blg\b'), (m) => "1g");

    // Agar tidak menghapus ENTER
    t = t.replaceAll(RegExp(r'[^a-z0-9.,%/\n ]'), ' ');

    // Merapihkan per line
    List<String> lines = t
        .split('\n')
        .map((e) => e.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return lines.join('\n');
  }

  String extractValue(List<String> lines, List<String> keywords, String unit) {
    final nutritionKeywords = [
      "energi",
      "lemak",
      "protein",
      "karbohidrat",
      "gula",
      "garam",
      "natrium",
      "sodium",
      "serat",
      "kolesterol",
      "vitamin",
    ];

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].toLowerCase();

      bool hasKeyword = keywords.any((k) => line.contains(k));

      if (!hasKeyword) continue;

      // REGEX
      final regex = RegExp(
        r'(\d+(?:[.,]\d+)?)\s*' + unit,
        caseSensitive: false,
      );

      // 1. line sendiri
      final sameMatch = regex.firstMatch(line);

      if (sameMatch != null) {
        return "${sameMatch.group(1)} $unit";
      }

      // 2. cek 8 line bawah
      for (int j = i + 1; j <= i + 8 && j < lines.length; j++) {
        final nextLine = lines[j].toLowerCase();

        // STOP jika ada nutrisi lain
        bool anotherNutrition = nutritionKeywords.any(
          (n) => nextLine.contains(n),
        );

        if (anotherNutrition) {
          break;
        }

        final nextMatch = regex.firstMatch(nextLine);

        if (nextMatch != null) {
          return "${nextMatch.group(1)} $unit";
        }
      }
    }

    return "-";
  }

  // ENERGI ROBUST
  String extractEnergy(List<String> lines) {
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].toLowerCase();

      // HANYA fokus energi total
      if (line.contains("energi total") || line.trim() == "energi") {
        // 1. cek line yg sama
        final sameRegex = RegExp(
          r'(\d+(?:[.,]\d+)?)\s*kkal',
          caseSensitive: false,
        );

        final sameMatch = sameRegex.firstMatch(line);

        if (sameMatch != null) {
          return "${sameMatch.group(1)} kkal";
        }

        // 2. cek line bawah
        if (i + 1 < lines.length) {
          final nextLine = lines[i + 1];
          final nextMatch = sameRegex.firstMatch(nextLine);
          if (nextMatch != null) {
            return "${nextMatch.group(1)} kkal";
          }
        }
      }
    }

    return "-";
  }

  String extractServing(List<String> lines) {
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].toLowerCase();

      // cari line takaran saji
      if (line.contains("takaran saji") ||
          line.contains("takaran per sajian") ||
          line.contains("serving size")) {
        final regex = RegExp(
          r'(\d+(?:[.,]\d+)?)\s*(g|gr|ml)',
          caseSensitive: false,
        );

        // 1. cek line yang sama
        final sameMatch = regex.firstMatch(line);
        if (sameMatch != null) {
          String unit = sameMatch.group(2)!;

          if (unit == "gr") {
            unit = "g";
          }

          return "${sameMatch.group(1)} $unit";
        }

        // 2. cek 1 line bawah
        // contoh:
        // Takaran saji :
        // 12 g

        if (i + 1 < lines.length) {
          final nextLine = lines[i + 1];

          final nextMatch = regex.firstMatch(nextLine);

          if (nextMatch != null) {
            String unit = nextMatch.group(2)!;

            if (unit == "gr") {
              unit = "g";
            }

            return "${nextMatch.group(1)} $unit";
          }
        }
      }
    }

    return "-";
  }

  String extractSugar(List<String> lines) {
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].toLowerCase();

      if (line.contains("gula") || line.contains("sugar")) {
        // normal
        final normalRegex = RegExp(
          r'(\d+(?:[.,]\d+)?)\s*g',
          caseSensitive: false,
        );

        final sameMatch = normalRegex.firstMatch(line);

        if (sameMatch != null) {
          return "${sameMatch.group(1)} g";
        }

        for (int j = i + 1; j <= i + 5 && j < lines.length; j++) {
          final nextLine = lines[j].toLowerCase().trim();

          // kasus normal 10 g
          final nextMatch = normalRegex.firstMatch(nextLine);

          if (nextMatch != null) {
            return "${nextMatch.group(1)} g";
          }

          // kasus OCR 108 -> 10 g
          final fakeGMatch = RegExp(r'^(\d+)8$').firstMatch(nextLine);

          if (fakeGMatch != null) {
            String value = fakeGMatch.group(1)!;

            return "$value g";
          }
        }
      }
    }

    return "-";
  }

  // PARSE NUTRITION
  Map<String, String> parseNutrition(String text) {
    final normalized = normalizeText(text);

    final lines = normalized
        .split("\n")
        .where((e) => e.trim().isNotEmpty)
        .toList();

    final result = <String, String>{};

    result["Takaran Saji"] = extractServing(lines);

    result["Energi"] = extractEnergy(lines);

    result["Lemak Total"] = extractValue(lines, [
      "lemak total",
      "total fat",
      "total lemak",
    ], "g");

    result["Lemak Jenuh"] = extractValue(lines, [
      "lemak jenuh",
      "saturated fat",
    ], "g");

    result["Protein"] = extractValue(lines, ["protein"], "g");

    result["Karbohidrat"] = extractValue(lines, [
      "karbohidrat",
      "total carbohydrate",
    ], "g");

    result["Gula"] = extractSugar(lines);

    result["Serat"] = extractValue(lines, [
      "serat pangan",
      "dietary fiber",
      "fiber",
    ], "g");

    result["Garam"] = extractValue(lines, ["garam", "natrium", "sodium"], "mg");

    result["Kolesterol"] = extractValue(lines, [
      "kolesterol",
      "cholesterol",
    ], "mg");

    return result;
  }

  // CARD
  Widget buildNutritionCards() {
    final nutrition = parseNutrition(scannedText);
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: nutrition.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.6,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final key = nutrition.keys.elementAt(index);
        final value = nutrition[key]!;

        final bool notFound = value == "-";

        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: notFound ? Colors.grey.shade300 : Colors.green.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                key,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: notFound
                      ? Colors.grey.shade700
                      : Colors.green.shade900,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nutrition Scanner"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // IMAGE
              if (imageFile != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.file(
                    imageFile!,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.contain,
                  ),
                ),

              const SizedBox(height: 20),

              // LOADING
              if (isLoading) const CircularProgressIndicator(),

              // HASIL
              if (!isLoading && scannedText.isNotEmpty) buildNutritionCards(),

              const SizedBox(height: 24),
              if (!isLoading && scannedText.isEmpty && imageFile == null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.document_scanner_outlined,
                            size: 60,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Belum ada gambar yang dipindai",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Ambil foto dari kamera atau pilih dari galeri",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 25),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => pickImage(ImageSource.camera),
                              icon: const Icon(Icons.camera_alt),
                              label: const Text("Kamera"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: () => pickImage(ImageSource.gallery),
                              icon: const Icon(Icons.image),
                              label: const Text("Galeri"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
