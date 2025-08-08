// import 'dart:async';
// import 'dart:io';
// import 'dart:typed_data';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
//
// import '../../../../utils/components/appbar/app_appbar.dart';
// import '../../../../utils/components/text/app_text.dart';
// import '../../../../utils/constants/app_sizes.dart';
// import 'package:open_file/open_file.dart';
// import 'package:http/http.dart' as http;
//
// class PdfViewScreen extends StatefulWidget {
//   final String tripId;
//
//   PdfViewScreen({Key? key, required this.tripId}) : super(key: key);
//
//   @override
//   _PdfViewScreenState createState() => _PdfViewScreenState();
// }
//
// class _PdfViewScreenState extends State<PdfViewScreen> {
//   late PdfViewerController _pdfViewerController;
//   Uint8List? _pdfData;
// TripController controller = Get.put(TripController());
//
//   @override
//   void initState() {
//     super.initState();
//     controller.getPdfUrl(widget.tripId);
//     _loadPdfData();
//   }
//
//   // Load PDF from URL
//   Future<void> _loadPdfData() async {
//     try {
//       final response = await http.get(Uri.parse(controller.pdfUrl.value));
//       if (response.statusCode == 200) {
//         setState(() {
//           _pdfData = response.bodyBytes;
//         });
//       } else {
//         // Handle the error when PDF is not available
//         Get.snackbar('Error', 'Failed to load PDF');
//       }
//     } catch (e) {
//       // Catch network or other errors
//       Get.snackbar('Error', 'An error occurred: $e');
//     }
//   }
//
//   // Download PDF to local storage
//   Future<void> _downloadPdf() async {
//     if (_pdfData == null) {
//       Get.snackbar('Error', 'No PDF data available for download');
//       return;
//     }
//
//     try {
//       final directory = await getApplicationDocumentsDirectory();
//       final file = File('${directory.path}/pdf.pdf');
//       await file.writeAsBytes(_pdfData!);
//       await OpenFile.open(file.path);
//       Get.snackbar('Success', 'PDF downloaded successfully');
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to download PDF: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size(width, height * 0.07),
//         child: AppAppBar(
//           title: 'PDF View',
//           isBackIcon: false,
//         ),
//       ),
//       body: Column(
//         children: [
//           // Display loading spinner while the PDF is loading
//           if (_pdfData == null)
//             Center(child: CircularProgressIndicator())
//           else
//           // Use Expanded to ensure the PDF viewer has constraints
//             Expanded(
//               child: SfPdfViewer.memory(
//                 _pdfData!,
//                 onDocumentLoaded: (PdfDocumentLoadedDetails details) {
//                   print('PDF loaded: ${details.document}');
//                 },
//               ),
//             ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _downloadPdf,
//         child: const Icon(Icons.download),
//       ),
//     );
//   }
// }

///ttttt

// import 'dart:async';
// import 'dart:io';
// import 'dart:typed_data';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
//
// import '../../../../utils/components/appbar/app_appbar.dart';
// import '../../../../utils/components/text/app_text.dart';
// import '../../../../utils/constants/app_sizes.dart';
// import 'package:open_file/open_file.dart';
// import 'package:http/http.dart' as http;
//
// class PdfViewScreen extends StatefulWidget {
//   final String tripId;
//
//   PdfViewScreen({Key? key, required this.tripId}) : super(key: key);
//
//   @override
//   _PdfViewScreenState createState() => _PdfViewScreenState();
// }
//
// class _PdfViewScreenState extends State<PdfViewScreen> {
//   late PdfViewerController _pdfViewerController;
//   Uint8List? _pdfData;
//
//   TripController controller = Get.put(TripController());
//
//   @override
//   void initState() {
//     super.initState();
//     // Get the PDF URL after the widget is rendered to avoid setState() during the build phase
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       controller.getPdfUrl(widget.tripId);
//     });
//   }
//
//   // Load PDF from URL
//   Future<void> _loadPdfData() async {
//     try {
//       final response = await http.get(Uri.parse(controller.pdfUrl.value));
//       if (response.statusCode == 200) {
//         setState(() {
//           _pdfData = response.bodyBytes;
//         });
//       } else {
//         // Handle the error when PDF is not available
//         Get.snackbar('Error', 'Failed to load PDF');
//       }
//     } catch (e) {
//       // Catch network or other errors
//       Get.snackbar('Error', 'An error occurred: $e');
//     }
//   }
//
//   // Download PDF to local storage
//   Future<void> _downloadPdf() async {
//     if (_pdfData == null) {
//       Get.snackbar('Error', 'No PDF data available for download');
//       return;
//     }
//
//     try {
//       final directory = await getApplicationDocumentsDirectory();
//       final file = File('${directory.path}/pdf.pdf');
//       await file.writeAsBytes(_pdfData!);
//       await OpenFile.open(file.path);
//       Get.snackbar('Success', 'PDF downloaded successfully');
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to download PDF: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size(width, height * 0.07),
//         child: AppAppBar(
//           title: 'PDF View',
//           isBackIcon: false,
//         ),
//       ),
//       body: Column(
//         mainAxisSize: MainAxisSize.max,
//         children: [
//           // Use Obx to reactively load and display the PDF when the URL is updated
//           Obx(() {
//             if (controller.pdfUrl.value.isEmpty) {
//               return Container(height: height * 0.85, child: Center(child: CircularProgressIndicator()),);
//             } else {
//               // Load the PDF data when the URL is available
//               if (_pdfData == null) {
//                 _loadPdfData();
//                 return Container(height: height * 0.85, child: Center(child: CircularProgressIndicator()),);
//               }
//               return Expanded(
//                 child: SfPdfViewer.memory(
//                   _pdfData!,
//                   onDocumentLoaded: (PdfDocumentLoadedDetails details) {
//                     print('PDF loaded: ${details.document}');
//                   },
//                 ),
//               );
//             }
//           }),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _downloadPdf,
//         child: const Icon(Icons.download),
//       ),
//     );
//   }
// }


///
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_sizes.dart';
import 'package:open_file/open_file.dart';
import 'package:http/http.dart' as http;

class PdfViewScreen extends StatefulWidget {
  final String tripId;

  PdfViewScreen({Key? key, required this.tripId}) : super(key: key);

  @override
  _PdfViewScreenState createState() => _PdfViewScreenState();
}

class _PdfViewScreenState extends State<PdfViewScreen> {
  late PdfViewerController _pdfViewerController;
  Uint8List? _pdfData;
  int _retryCount = 0;

  TripController controller = Get.put(TripController());

  @override
  void initState() {
    super.initState();
    // Get the PDF URL after the widget is rendered to avoid setState() during the build phase
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getPdfUrl(widget.tripId);
    });
  }

  // Load PDF from URL
  Future<void> _loadPdfData() async {
    try {
      final response = await http.get(Uri.parse(controller.pdfUrl.value));
      if (response.statusCode == 200) {
        setState(() {
          _pdfData = response.bodyBytes;
        });
      } else {
        // Handle the error when PDF is not available
        if (_retryCount < 2) {
          _retryCount++;
          _loadPdfData(); // Retry loading the PDF
        } else {
          Get.snackbar('Error', 'Failed to load PDF after 2 attempts');
        }
      }
    } catch (e) {
      // Catch network or other errors
      if (_retryCount < 2) {
        _retryCount++;
        _loadPdfData(); // Retry loading the PDF
      } else {
        Get.snackbar('Error', 'An error occurred: $e');
      }
    }
  }

  // Download PDF to local storage
  Future<void> _downloadPdf() async {
    if (_pdfData == null) {
      Get.snackbar('Error', 'No PDF data available for download');
      return;
    }

    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/pdf.pdf');
      await file.writeAsBytes(_pdfData!);
      await OpenFile.open(file.path);
      Get.snackbar('Success', 'PDF downloaded successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to download PDF: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(width, height * 0.07),
        child: AppAppBar(
          title: 'PDF View',
          isBackIcon: false,
        ),
      ),
      body: Column(
        children: [
          // Use Obx to reactively load and display the PDF when the URL is updated
          Obx(() {
            if (controller.pdfUrl.value.isEmpty) {
              return Center(child: CircularProgressIndicator());
            } else {
              // Load the PDF data when the URL is available
              if (_pdfData == null) {
                _loadPdfData();
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'PDF not found. Retrying...',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      CircularProgressIndicator(),
                    ],
                  ),
                );
              }
              return Expanded(
                child: SfPdfViewer.memory(
                  _pdfData!,
                  onDocumentLoaded: (PdfDocumentLoadedDetails details) {
                    print('PDF loaded: ${details.document}');
                  },
                ),
              );
            }
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _downloadPdf,
        child: const Icon(Icons.download),
      ),
    );
  }
}

