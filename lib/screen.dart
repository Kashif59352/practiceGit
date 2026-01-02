import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;
import 'package:project/model/user_model.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  pw.ImageProvider? urlImage;
  bool isLoad = false;
  String url =
      "https://expertcardiologist.co.uk/wp-content/uploads/bb-plugin/cache/adobestock_416300963-circle-9251c52126b153d9e9f61595d08102db-1e6rowas79bq.webp";
  @override
  void initState() {
    super.initState();
    loadImage(url);
  }

  Future<void> loadImage(String url) async {
    final response = await http.get(Uri.parse(url));
    urlImage = pw.MemoryImage(response.bodyBytes);
  }

  Future<pw.ImageProvider> loadAssetImage(String path) async {
    final data = await rootBundle.load(path);
    return pw.MemoryImage(data.buffer.asUint8List());
  }

  Future<Uint8List> generateReportPdf(
    //   {
    //   required String paitentId,
    //   required String responseId,
    //   required String dateAndTime,
    //   required String modelVersion,
    //   required String scoreTherishold,
    // }
  ) async {
    final pdf = pw.Document();
    final headerImage = await loadAssetImage("assets/Report_header.png");
    final inPutImage = await loadAssetImage("assets/input.jpeg");
    final outPutImage1 = await loadAssetImage("assets/output1.jpeg");
    final outPutImage2 = await loadAssetImage("assets/output2.jpeg");
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.only(left: 32, right: 32, bottom: 32, top: 20),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              /// HEADER
              pw.Container(
                height: 80,
                // color: PdfColors.blue100,
                decoration: pw.BoxDecoration(
                  image: pw.DecorationImage(
                    image: headerImage,
                    fit: pw.BoxFit.fill,
                  ),
                ),
              ),
              pw.SizedBox(height: 5),

              reportDetailsHeader("Report Details"),
              pw.SizedBox(height: 5),

              /// GRADING SECTION
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      'Patient ID: \n'
                      'Request ID: \n'
                      'Date & Time: \n'
                      'Model Version: \n'
                      'Score Threshold: \n',
                    ),
                  ),
                  // changing this section
                  pw.Expanded(
                    child: pw.Text(
                      'Distinction\n'
                      'Merit\n'
                      'Pass\n'
                      'Narrow Fail\n'
                      'Fail',
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 4),
              reportDetailsHeader("Section: Input Angiogram"),
              pw.SizedBox(height: 5),

              // pw.Text('Pass With Merit'),
              pw.Container(
                // width: 400,
                height: 100,
                width: 200,
                decoration: pw.BoxDecoration(
                  // border: pw.Border.all(width: 2),
                  image: pw.DecorationImage(
                    image: inPutImage,
                    fit: pw.BoxFit.fill,
                  ),
                ),
              ),

              pw.SizedBox(height: 10),
              reportDetailsHeader("Section: AI Prediction Overlay"),

              pw.SizedBox(height: 10),
              pw.Row(
                children: [
                  pw.Expanded(
                    child: pw.Container(
                      // width: 400,
                      height: 100,
                      decoration: pw.BoxDecoration(
                        // border: pw.Border.all(width: 2),
                        image: pw.DecorationImage(
                          image: outPutImage1,
                          fit: pw.BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 10),
                  pw.Expanded(
                    child: pw.Container(
                      // width: 400,
                      height: 100,
                      decoration: pw.BoxDecoration(
                        // border: pw.Border.all(width: 2),
                        image: pw.DecorationImage(
                          image: outPutImage2,
                          fit: pw.BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 10),
              reportDetailsHeader(
                "Section: Explainable AI  Occlusion Sensitivity",
              ),

              pw.SizedBox(height: 10),
              pw.Text(
                'Explanation text (important):',
                style: pw.TextStyle(
                  fontSize: 13,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                'The occlusion heatmap illustrates image regions that most influenced the model prediction./n'
                'Warmer colors indicate higher contribution to the final decision.',
              ),
              pw.SizedBox(height: 10),
              reportDetailsHeader("Section: Severity Estimation (Pixel-Based)"),

              pw.Row(
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      'Parameter',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Text(
                      'Value',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                  ),
                ],
              ),
              pw.Row(
                children: [
                  pw.Expanded(
                    child: pw.Text(
                      'Number of detected regions\n'
                      'Highest confidence score\n'
                      'Maximum estimated width (pixels)\n'
                      'Severity Category',
                    ),
                  ),
                  pw.Expanded(
                    child: pw.Text(
                      '1\n'
                      '0.987\n'
                      '13.37px\n'
                      'Sever',
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 5),

              pw.Container(
                height: 90,
                width: double.infinity,
                decoration: pw.BoxDecoration(
                  // border: pw.Border.all(width: 2),
                  gradient: pw.RadialGradient(
                    colors: [PdfColors.blue200, PdfColors.blue100],
                  ),
                ),
                child: pw.Padding(
                  padding: pw.EdgeInsets.all(10),
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Disclaimer & Clinical Note',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      pw.SizedBox(height: 5),

                      pw.Text(
                        'This is NOT Quantitative Coronary Angiography (QCA)',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.normal,
                          fontSize: 12,
                        ),
                      ),
                      pw.SizedBox(height: 2),

                      pw.Text(
                        'Results should NOT be used as a sole diagnostic decision',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.normal,
                          fontSize: 12,
                        ),
                      ),
                      pw.SizedBox(height: 2),

                      pw.Text(
                        'Clinical validation by a qualified cardiologist is required',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.normal,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  // report header
  pw.Widget reportDetailsHeader(String title) {
    return pw.Container(
      height: 25,
      decoration: pw.BoxDecoration(
        gradient: pw.LinearGradient(
          colors: [PdfColors.blue800, PdfColors.blue500, PdfColors.blue300],
          begin: pw.Alignment.centerLeft,
          end: pw.Alignment.centerRight,
        ),
      ),
      padding: const pw.EdgeInsets.symmetric(horizontal: 5),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          // Title text
          pw.Text(
            title,
            style: pw.TextStyle(
              color: PdfColors.white,
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // pw.Widget rowText(String left, String right) {
  //   return pw.Row(
  //     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //     children: [
  //       pw.Expanded(
  //         flex: 2,
  //         child: pw.Text(
  //           left,
  //           style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
  //         ),
  //       ),
  //       pw.Expanded(flex: 4, child: pw.Text(right)),
  //     ],
  //   );
  // }

  void showPdf() async {
    final bytes = await generateReportPdf();
    Printing.layoutPdf(onLayout: (format) async => bytes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HEAR Report PDF')),
      body: Center(
        child: ElevatedButton(
          onPressed: showPdf,
          child: const Text('Print / Show Report'),
        ),
      ),
    );
  }
}

// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class Screen extends StatefulWidget {
//   const Screen({super.key});

//   @override
//   State<Screen> createState() => _ScreenState();
// }

// class _ScreenState extends State<Screen> {
//   pw.ImageProvider? pdfImage;
//   bool loading = false;

//   /// 🔹 ANY IMAGE URL (you can change this)
//   final String imageUrl =
//       'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaoHs_ja2LQSFq1HQAkWwd5whBF89q2CrWKQ&s';

//   /// 🔹 Preload image (VERY IMPORTANT FOR WEB)
//   Future<void> _loadImage() async {
//     final response = await http.get(Uri.parse(imageUrl));
//     pdfImage = pw.MemoryImage(response.bodyBytes);
//   }

//   /// 🔹 Generate PDF
//   Future<Uint8List> generatePdf() async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         pageFormat: PdfPageFormat.a4,
//         margin: const pw.EdgeInsets.all(32),
//         build: (context) {
//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Container(
//                 width: double.infinity,
//                 padding: const pw.EdgeInsets.all(12),
//                 color: PdfColors.blue100,
//                 child: pw.Text(
//                   'AI-Assisted Coronary Stenosis Report',
//                   style: pw.TextStyle(
//                     fontSize: 16,
//                     fontWeight: pw.FontWeight.bold,
//                   ),
//                 ),
//               ),

//               pw.SizedBox(height: 20),

//               pw.Text(
//                 'Section: Input Angiogram',
//                 style: pw.TextStyle(
//                   fontSize: 14,
//                   fontWeight: pw.FontWeight.bold,
//                 ),
//               ),

//               pw.SizedBox(height: 10),

//               pw.Container(
//                 height: 200,
//                 decoration: pw.BoxDecoration(
//                   border: pw.Border.all(width: 2),
//                 ),
//                 child: pw.Image(
//                   pdfImage!,
//                   fit: pw.BoxFit.contain,
//                 ),
//               ),

//               pw.SizedBox(height: 20),

//               pw.Text(
//                 'Explanation:',
//                 style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
//               ),

//               pw.Text(
//                 'This angiogram image is used as input for AI-based coronary stenosis detection.',
//               ),
//             ],
//           );
//         },
//       ),
//     );

//     return pdf.save();
//   }

//   /// 🔹 Show PDF
//   Future<void> showPdf() async {
//     if (pdfImage == null) return;

//     setState(() => loading = true);

//     final pdfBytes = await generatePdf();

//     await Printing.layoutPdf(
//       onLayout: (format) async => pdfBytes,
//     );

//     setState(() => loading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('PDF Web Demo')),
//       body: Center(
//         child: loading
//             ? const CircularProgressIndicator()
//             : ElevatedButton(
//                 onPressed: showPdf,
//                 child: const Text('Generate PDF'),
//               ),
//       ),
//     );
//   }
// }
