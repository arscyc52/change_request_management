import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfService {
  static Future<Uint8List> generateCrfPdf({
    required int crNumber,
    required DateTime requestDate,
    required String scopeOfChange,
    required String description,
    required String changeInitiator,
    required String downtimeRequired,
    required String activityDuration,
    required String activityStartDate,
    required String activityEndDate,
    required String applicableSite,
    required String priority,
    required String changeImpact,
    required String overallChangeImpact,
    required List<Map<String, String>> activities,
    required String supportingDocument,
    // Approval fields (optional for now)
    String? hodName,
    String? hodDesignation,
    String? hodDepartment,
    String? name,
    String? designation,
    String? department,
    String? hodDate,
    String? hodDowntimeApproved,
    // String? hodDuration,
    String? ceoName,
    String? ceoDesignation,
    String? ceoDate,
    String? duration,
    // String? ceoDuration,
    String? changeReviewerName,
    String? changeReviewerDesignation,
    String? changeReviewerSignature,
    String? actualTime,
    String? mins,
    String? st,
    String? ed,
    String? implementationDate,
    String? implementationStatus,
    String? implementationComments,
    String? implementerName,
    String? implementerSignature,
    String? implementerDesignation,
    String? implementerDate,
    String? lineManagerName,
    String? lineManagerSignature,
    String? lineManagerDesignation,
    String? lineManagerDate,
    String? conclusiveComments,
  }) async {
    try {
      final pdf = pw.Document();

      // Load fonts
      final fontData = await rootBundle.load("fonts/OpenSans-Regular.ttf");
      final fontBoldData = await rootBundle.load("fonts/OpenSans-Bold.ttf");
      final ttf = pw.Font.ttf(fontData);
      final ttfBold = pw.Font.ttf(fontBoldData);

      // Load logo
      final img = await rootBundle.load('assets/images/vrg_logo_small.png');
      final imageBytes = img.buffer.asUint8List();
      final logo = pw.MemoryImage(imageBytes);

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a3,
          margin: pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                _buildHeader(ttf, ttfBold, logo),
                // pw.SizedBox(height: 8),
                _buildRedHeader(ttf, ttfBold),
                // pw.SizedBox(height: 8),
                _buildFormFields(
                  ttf,
                  ttfBold,
                  crNumber,
                  requestDate,
                  scopeOfChange,
                  changeInitiator,
                  applicableSite,
                  priority,
                  changeImpact,
                  overallChangeImpact,
                  activities,
                ),
                // pw.SizedBox(height: 8),
                _buildTechnicalDetailsHeader(ttf, ttfBold),
                // pw.SizedBox(height: 6),
                _buildTechnicalDetailsTable(ttf, ttfBold, activities),
                // pw.SizedBox(height: 8),
                _buildBottomSection(
                  ttf,
                  ttfBold,
                  downtimeRequired,
                  activityDuration,
                  activityStartDate,
                  activityEndDate,
                  activities,
                ),
                // pw.SizedBox(height: 8),
                _buildApprovalStatusSection(
                  ttf,
                  ttfBold,
                  hodName,
                  hodDesignation,
                  hodDepartment,
                  name,
                  designation,
                  department,
                  hodDate,
                  hodDowntimeApproved,
                  // hodDuration,
                  ceoName,
                  ceoDesignation,
                  ceoDate,
                  // ceoDuration,
                  changeReviewerName,
                  changeReviewerDesignation,
                  changeReviewerSignature,
                  actualTime,
                  mins,
                  st,
                  ed,
                  implementationDate,
                  implementationStatus,
                  implementationComments,
                  implementerName,
                  implementerSignature,
                  implementerDesignation,
                  implementerDate,
                  lineManagerName,
                  lineManagerSignature,
                  lineManagerDesignation,
                  lineManagerDate,
                  conclusiveComments,
                  duration,
                  activities,
                ),
              ],
            );
          },
        ),
      );

      return await pdf.save();
    } catch (e) {
      throw Exception('Error generating PDF: $e');
    }
  }

  // Header
  static pw.Widget _buildHeader(
    pw.Font ttf,
    pw.Font ttfBold,
    pw.MemoryImage logo,
  ) {
    return pw.Container(
      padding: pw.EdgeInsets.all(8),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.black, width: 1),
      ),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Container(
            width: 60,
            height: 60,
            child: pw.Image(logo, fit: pw.BoxFit.contain),
          ),
          pw.SizedBox(width: 8),
          // Use Expanded + FittedBox to scale the title if too long
          pw.Expanded(
            child: pw.FittedBox(
              fit: pw.BoxFit.scaleDown,
              child: pw.Text(
                'IT Operations - Change Request Form',
                style: pw.TextStyle(fontSize: 22, font: ttfBold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Red Header
  static pw.Widget _buildRedHeader(pw.Font ttf, pw.Font ttfBold) {
    return pw.Container(
      width: double.infinity,
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('#8B0000'),
        border: pw.Border.all(color: PdfColors.black, width: 1),
      ),
      padding: pw.EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: pw.Flexible(
        child: pw.Text(
          'Please provide necessary details to implement the change with full visibility and control',
          style: pw.TextStyle(
            color: PdfColors.white,
            fontSize: 10,
            font: ttfBold,
          ),
          textAlign: pw.TextAlign.center,
        ),
      ),
    );
  }

  // Form Fields (flexible columns)
  static pw.Widget _buildFormFields(
    pw.Font ttf,
    pw.Font ttfBold,
    int crNumber,
    DateTime requestDate,
    String scopeOfChange,
    String changeInitiator,
    String applicableSite,
    String priority,
    String changeImpact,
    String overallChangeImpact,
    List<Map<String, String>> activities,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.black, width: 1),
      // all flexible columns so text wraps naturally
      columnWidths: {
        0: pw.FlexColumnWidth(2),
        1: pw.FlexColumnWidth(5),
        2: pw.FlexColumnWidth(2),
        3: pw.FlexColumnWidth(5),
      },
      children: [
        _buildDoubleFieldRow(
          'Change Request No:',
          'VRG/$crNumber',
          'Date of Requested Change:',
          DateFormat('dd-MM-yyyy').format(requestDate),
          ttf,
          ttfBold,
        ),
        _buildDoubleFieldRow(
          'Scope of change',
          scopeOfChange,
          'Change Outcome',
          activities.isNotEmpty ? activities.first['changeOutcome'] ?? '' : '',
          ttf,
          ttfBold,
        ),
        _buildDoubleFieldRow(
          'Applicable Site',
          applicableSite,
          'Priority',
          priority,
          ttf,
          ttfBold,
        ),
        _buildDoubleFieldRow(
          'Overall Change Impact',
          overallChangeImpact,
          'Change will Impact',
          changeImpact,
          ttf,
          ttfBold,
        ),
        _buildDoubleFieldRow(
          'Change Initiator',
          changeInitiator,
          'Change type',
          activities.isNotEmpty ? activities.first['changeType'] ?? '' : '',
          ttf,
          ttfBold,
        ),
      ],
    );
  }

  static pw.TableRow _buildDoubleFieldRow(
    String label1,
    String value1,
    String label2,
    String value2,
    pw.Font ttf,
    pw.Font ttfBold,
  ) {
    return pw.TableRow(
      children: [
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            label1,
            style: pw.TextStyle(fontSize: 9, font: ttfBold),
          ),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value1, style: pw.TextStyle(fontSize: 9, font: ttf)),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            label2,
            style: pw.TextStyle(fontSize: 9, font: ttfBold),
          ),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value2, style: pw.TextStyle(fontSize: 9, font: ttf)),
        ),
      ],
    );
  }

  // Technical Details Header
  static pw.Widget _buildTechnicalDetailsHeader(pw.Font ttf, pw.Font ttfBold) {
    return pw.Container(
      width: double.infinity,
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('#D8BFD8'),
        border: pw.Border.all(color: PdfColors.black, width: 1),
      ),
      padding: pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: pw.Text(
        'Technical Details for the Implementation of desired Change',
        style: pw.TextStyle(fontSize: 10, font: ttfBold),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  // Technical Details Table - flexible rows, text wraps
  static pw.Widget _buildTechnicalDetailsTable(
    pw.Font ttf,
    pw.Font ttfBold,
    List<Map<String, String>> activities,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.black, width: 1),
      columnWidths: {
        0: pw.FlexColumnWidth(2),
        1: pw.FlexColumnWidth(2),
        2: pw.FlexColumnWidth(4),
      },
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: PdfColor.fromHex('#8B0000')),
          children: [
            pw.Padding(
              padding: pw.EdgeInsets.all(4),
              child: pw.Text(
                'Action Required',
                style: pw.TextStyle(
                  fontSize: 9,
                  font: ttfBold,
                  color: PdfColors.white,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Padding(
              padding: pw.EdgeInsets.all(4),
              child: pw.Text(
                'Associated Resource',
                style: pw.TextStyle(
                  fontSize: 9,
                  font: ttfBold,
                  color: PdfColors.white,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Padding(
              padding: pw.EdgeInsets.all(4),
              child: pw.Text(
                'Action Impact (Systems, HW, SW, Config, Inventory etc.)',
                style: pw.TextStyle(
                  fontSize: 9,
                  font: ttfBold,
                  color: PdfColors.white,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
            pw.Padding(
              padding: pw.EdgeInsets.all(4),
              child: pw.Text(
                'Change type',
                style: pw.TextStyle(
                  fontSize: 9,
                  font: ttfBold,
                  color: PdfColors.white,
                ),
                textAlign: pw.TextAlign.center,
              ),
            ),
          ],
        ),
        // .map((activity) {
        //   return pw.TableRow(
        //     children: [
        //       pw.Padding(
        //         padding: pw.EdgeInsets.all(4),
        //         child: pw.Text(
        //           activity['actionRequired'] ?? '',
        //           style: pw.TextStyle(fontSize: 8, font: ttf),
        //         ),
        //       ),
        //       pw.Padding(
        //         padding: pw.EdgeInsets.all(4),
        //         child: pw.Text(
        //           activity['associatedResources'] ?? '',
        //           style: pw.TextStyle(fontSize: 8, font: ttf),
        //         ),
        //       ),
        //       pw.Padding(
        //         padding: pw.EdgeInsets.all(4),
        //         child: pw.Text(
        //           activity['actionImpact'] ?? '',
        //           style: pw.TextStyle(fontSize: 8, font: ttf),
        //         ),
        //       ),
        //       pw.Padding(
        //         padding: pw.EdgeInsets.all(4),
        //         child: pw.Text(
        //           activity['changeType'] ?? '',
        //           style: pw.TextStyle(fontSize: 8, font: ttf),
        //         ),
        //       ),
        //     ],
        //   );
        // }),
      ],
    );
  }

  // Bottom Section (flex columns; long text wraps)
  static pw.Widget _buildBottomSection(
    pw.Font ttf,
    pw.Font ttfBold,
    String downtimeRequired,
    String activityDuration,
    String activityStartDate,
    String activityEndDate,
    List<Map<String, String>> activities,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.black, width: 1),
      columnWidths: {0: pw.FlexColumnWidth(2), 1: pw.FlexColumnWidth(8)},
      children: [
        _buildLargeFieldRow(
          'Change Justification',
          activities.isNotEmpty
              ? activities.first['changeJustification'] ?? ''
              : '',
          ttf,
          ttfBold,
        ),
        _buildFieldRow(
          'Down Time Required',
          '$downtimeRequired     Activity Duration: $activityDuration     Activity Time: $activityStartDate     ED: $activityEndDate',
          ttf,
          ttfBold,
        ),
        _buildProductionCriticalImpactRow(ttf, ttfBold, activities),
        _buildFieldRow(
          'UAT Date',
          activities.isNotEmpty ? activities.first['uatDate'] ?? '' : '',
          ttf,
          ttfBold,
        ),
        _buildFieldRow(
          'UAT Sign-off Attached: ',
          activities.isNotEmpty ? activities.first['uatSignedOff'] ?? '' : '',
          ttf,
          ttfBold,
        ),
      ],
    );
  }

  static pw.TableRow _buildLargeFieldRow(
    String label,
    String value,
    pw.Font ttf,
    pw.Font ttfBold,
  ) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            label,
            style: pw.TextStyle(fontSize: 9, font: ttfBold),
          ),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value, style: pw.TextStyle(fontSize: 9, font: ttf)),
        ),
      ],
    );
  }

  static pw.TableRow _buildFieldRow(
    String label,
    String value,
    pw.Font ttf,
    pw.Font ttfBold,
  ) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            label,
            style: pw.TextStyle(fontSize: 9, font: ttfBold),
          ),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value, style: pw.TextStyle(fontSize: 9, font: ttf)),
        ),
      ],
    );
  }

  static pw.TableRow _buildProductionCriticalImpactRow(
    pw.Font ttf,
    pw.Font ttfBold,
    List<Map<String, String>> activities,
  ) {
    String riskAssessment = activities.isNotEmpty
        ? activities.first['productionCriticalImpact1'] ?? ''
        : '';
    String riskMitigation = activities.isNotEmpty
        ? activities.first['productionCriticalImpact2'] ?? ''
        : '';

    return pw.TableRow(
      children: [
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            'Production Critical Impact',
            style: pw.TextStyle(fontSize: 9, font: ttfBold),
          ),
        ),
        pw.Padding(
          padding: pw.EdgeInsets.all(4),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Risk Assessment:',
                style: pw.TextStyle(fontSize: 8, font: ttfBold),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                riskAssessment,
                style: pw.TextStyle(fontSize: 8, font: ttf),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                'Risk Mitigation Strategy:',
                style: pw.TextStyle(fontSize: 8, font: ttfBold),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                riskMitigation,
                style: pw.TextStyle(fontSize: 8, font: ttf),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Approval & implementation sections (kept flexible)
  static pw.Widget _buildApprovalStatusSection(
    pw.Font ttf,
    pw.Font ttfBold,
    String? hodName,
    String? hodDesignation,
    String? hodDepartment,
    String? name,
    String? designation,
    String? department,
    String? hodDate,
    String? hodDowntimeApproved,
    // String? hodDuration,
    String? ceoName,
    String? ceoDesignation,
    String? ceoDate,
    String? changeReviewerName,
    String? changeReviewerDesignation,
    String? changeReviewerSignature,
    String? actualTime,
    String? mins,
    String? st,
    String? ed,
    String? implementationDate,
    String? implementationStatus,
    String? implementationComments,
    String? implementerName,
    String? implementerSignature,
    String? implementerDesignation,
    String? implementerDate,
    String? lineManagerName,
    String? lineManagerSignature,
    String? lineManagerDesignation,
    String? lineManagerDate,
    String? conclusiveComments,
    String? duration,
    List<Map<String, String>> activities,
  ) {
    return pw.Column(
      children: [
        pw.Container(
          width: double.infinity,
          padding: pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: pw.BoxDecoration(
            color: PdfColor.fromHex('#CD5C5C'),
            border: pw.Border.all(color: PdfColors.black, width: 1),
          ),
          child: pw.Text(
            'Approval Status',
            style: pw.TextStyle(fontSize: 12, font: ttfBold),
            textAlign: pw.TextAlign.center,
          ),
        ),
        // pw.SizedBox(height: 6),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.black, width: 1),
          columnWidths: {
            0: pw.FlexColumnWidth(1),
            1: pw.FlexColumnWidth(1),
            2: pw.FlexColumnWidth(1),
          },
          children: [
            pw.TableRow(
              decoration: pw.BoxDecoration(color: PdfColor.fromHex('#FFC0CB')),
              children: [
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Text(
                    'Changes Performed By',
                    style: pw.TextStyle(fontSize: 9, font: ttfBold),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Text(
                    'HOD',
                    style: pw.TextStyle(fontSize: 9, font: ttfBold),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Text(
                    'BUSINESS OWNER/CEO',
                    style: pw.TextStyle(fontSize: 9, font: ttfBold),
                    textAlign: pw.TextAlign.center,
                  ),
                ),
              ],
            ),
            // pw.TableRow(
            //   children: [.map((activity) {
            //       return pw.Padding(
            //         padding: pw.EdgeInsets.all(4),
            //         child: pw.Column(
            //           crossAxisAlignment: pw.CrossAxisAlignment.start,
            //           children: [
            //             _buildSmallField('Name :', hodName ?? '', ttf, ttfBold),
            //             _buildSmallField(
            //               'Designation :',
            //               hodDesignation ?? '',
            //               ttf,
            //               ttfBold,
            //             ),
            //             _buildSmallField(
            //               'Department :',
            //               hodDepartment ?? '',
            //               ttf,
            //               ttfBold,
            //             ),
            //           ],
            //         ),
            //       );
            //     }),
            //     // pw.Padding(
            //     //   padding: pw.EdgeInsets.all(4),
            //     //   child: pw.Column(
            //     //     crossAxisAlignment: pw.CrossAxisAlignment.start,
            //     //     children: [
            //     //       _buildSmallField('Name :', hodName ?? '', ttf, ttfBold),
            //     //       _buildSmallField(
            //     //         'Designation :',
            //     //         hodDesignation ?? '',
            //     //         ttf,
            //     //         ttfBold,
            //     //       ),
            //     //       _buildSmallField(
            //     //         'Department :',
            //     //         hodDepartment ?? '',
            //     //         ttf,
            //     //         ttfBold,
            //     //       ),
            //     //     ],
            //     //   ),
            //     // ),
            //     pw.Column(
            //       crossAxisAlignment: pw.CrossAxisAlignment.start,
            //       children: [
            //         _buildApprovalCell('Name:', name ?? '', ttf, ttfBold),
            //         _buildApprovalCell(
            //           'Designation :',
            //           designation ?? '',
            //           ttf,
            //           ttfBold,
            //         ),
            //         _buildApprovalCell(
            //           'Department :',
            //           department ?? '',
            //           ttf,
            //           ttfBold,
            //         ),
            //         _buildApprovalCell(
            //           'Signature :',
            //           '',
            //           ttf,
            //           ttfBold,
            //           height: 40,
            //         ),
            //       ],
            //     ),
            //     pw.Column(
            //       crossAxisAlignment: pw.CrossAxisAlignment.start,
            //       children: [
            //         _buildApprovalCell('Name:', ceoName ?? '', ttf, ttfBold),
            //         _buildApprovalCell(
            //           'Designation :',
            //           ceoDesignation ?? '',
            //           ttf,
            //           ttfBold,
            //         ),
            //         _buildApprovalCell(
            //           'Signature :',
            //           '',
            //           ttf,
            //           ttfBold,
            //           height: 40,
            //         ),
            //       ],
            //     ),
            //   ],
            // ),
            pw.TableRow(
              children: [
                _buildApprovalCell('Date:', '', ttf, ttfBold),
                _buildApprovalCell('', hodDate ?? '', ttf, ttfBold),
                _buildApprovalCell('', ceoDate ?? '', ttf, ttfBold),
              ],
            ),
            pw.TableRow(
              children: [
                _buildApprovalCell(
                  'Downtime Approved:',
                  hodDowntimeApproved ?? '',
                  ttf,
                  ttfBold,
                ),
                _buildApprovalCell(
                  'Downtime Required:',
                  hodDowntimeApproved ?? '',
                  ttf,
                  ttfBold,
                ),
                _buildApprovalCell('Duration:', duration ?? '', ttf, ttfBold),
              ],
            ),
          ],
        ),
        // pw.SizedBox(height: 6),
        // Implementation details table kept flexible as well
        pw.Container(
          width: double.infinity,
          padding: pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: pw.BoxDecoration(
            color: PdfColor.fromHex('#8B0000'),
            border: pw.Border.all(color: PdfColors.black, width: 1),
          ),
          child: pw.Text(
            'Implementation Details (Final Outcome - Post Deployment)',
            style: pw.TextStyle(
              fontSize: 10,
              font: ttfBold,
              color: PdfColors.white,
            ),
            textAlign: pw.TextAlign.center,
          ),
        ),
        // pw.SizedBox(height: 6),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.black, width: 1),
          columnWidths: {
            0: pw.FlexColumnWidth(2),
            1: pw.FlexColumnWidth(3),
            2: pw.FlexColumnWidth(4),
          },
          children: [
            pw.TableRow(
              children: [
                _buildApprovalCell('Change Reviewed by', '', ttf, ttfBold),
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      _buildSmallField(
                        'Name :',
                        changeReviewerName ?? '',
                        ttf,
                        ttfBold,
                      ),
                      _buildSmallField(
                        'Designation :',
                        changeReviewerDesignation ?? '',
                        ttf,
                        ttfBold,
                      ),
                      _buildSmallField(
                        'Signature :',
                        changeReviewerSignature ?? '',
                        ttf,
                        ttfBold,
                      ),
                    ],
                  ),
                ),
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      _buildSmallField(
                        'Actual Time:',
                        actualTime ?? '',
                        ttf,
                        ttfBold,
                      ),
                      pw.SizedBox(height: 6),
                      _buildSmallField('ST:', mins ?? '', ttf, ttfBold),
                      pw.SizedBox(height: 6),
                      _buildSmallField('ED:', ed ?? '', ttf, ttfBold),
                    ],
                  ),
                ),
              ],
            ),
            pw.TableRow(
              children: [
                _buildApprovalCell(
                  'Date of Change (Implemented)',
                  '',
                  ttf,
                  ttfBold,
                ),
                _buildApprovalCell('', implementationDate ?? '', ttf, ttfBold),
                pw.Container(),
              ],
            ),
            pw.TableRow(
              children: [
                _buildApprovalCell('Status', '', ttf, ttfBold),
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Text(
                    implementationStatus ?? '',
                    style: pw.TextStyle(fontSize: 8, font: ttf),
                  ),
                ),
                pw.Container(),
              ],
            ),
            pw.TableRow(
              children: [
                _buildApprovalCell('Implementation Comments', '', ttf, ttfBold),
                pw.Padding(
                  padding: pw.EdgeInsets.all(4),
                  child: pw.Text(
                    implementationComments ?? '',
                    style: pw.TextStyle(fontSize: 8, font: ttf),
                  ),
                ),
                pw.Container(),
              ],
            ),
          ],
        ),
        // pw.SizedBox(height: 6),

        // // Implementer / Line Manager Section
        // pw.Table(
        //   border: pw.TableBorder.all(color: PdfColors.black, width: 1),
        //   columnWidths: {
        //     0: pw.FlexColumnWidth(1),
        //     1: pw.FlexColumnWidth(1),
        //     2: pw.FlexColumnWidth(1),
        //   },
        //   children: [
        //     pw.TableRow(
        //       decoration: pw.BoxDecoration(color: PdfColor.fromHex('#FFC0CB')),
        //       children: [
        //         _buildApprovalCell('Implementer', '', ttf, ttfBold),
        //         _buildApprovalCell('Line Manager/ HOD', '', ttf, ttfBold),
        //         _buildApprovalCell('Conclusive Comments', '', ttf, ttfBold),
        //       ],
        //     ),
        //     pw.TableRow(
        //       children: [
        //         _buildApprovalCell(
        //           'Name:',
        //           implementerName ?? '',
        //           ttf,
        //           ttfBold,
        //         ),
        //         _buildApprovalCell(
        //           'Name:',
        //           lineManagerName ?? '',
        //           ttf,
        //           ttfBold,
        //         ),
        //         pw.Padding(
        //           padding: pw.EdgeInsets.all(4),
        //           child: pw.Text(
        //             conclusiveComments ?? '',
        //             style: pw.TextStyle(fontSize: 8, font: ttf),
        //           ),
        //         ),
        //       ],
        //     ),
        //     pw.TableRow(
        //       children: [
        //         _buildApprovalCell(
        //           'Signature:',
        //           implementerSignature ?? '',
        //           ttf,
        //           ttfBold,
        //           height: 40,
        //         ),
        //         _buildApprovalCell(
        //           'Signature:',
        //           lineManagerSignature ?? '',
        //           ttf,
        //           ttfBold,
        //           height: 40,
        //         ),
        //         pw.Container(),
        //       ],
        //     ),
        //     pw.TableRow(
        //       children: [
        //         _buildApprovalCell(
        //           'Designation:',
        //           implementerDesignation ?? '',
        //           ttf,
        //           ttfBold,
        //         ),
        //         _buildApprovalCell(
        //           'Designation:',
        //           lineManagerDesignation ?? '',
        //           ttf,
        //           ttfBold,
        //         ),
        //         pw.Container(),
        //       ],
        //     ),
        //     pw.TableRow(
        //       children: [
        //         _buildApprovalCell(
        //           'Date:',
        //           implementerDate ?? '',
        //           ttf,
        //           ttfBold,
        //         ),
        //         _buildApprovalCell(
        //           'Date:',
        //           lineManagerDate ?? '',
        //           ttf,
        //           ttfBold,
        //         ),
        //         pw.Container(),
        //       ],
        //     ),
        //   ],
        // ),
        // pw.SizedBox(height: 8),
        pw.Container(
          width: double.infinity,
          padding: pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          decoration: pw.BoxDecoration(
            color: PdfColor.fromHex('#8B0000'),
            border: pw.Border.all(color: PdfColors.black, width: 1),
          ),
          child: pw.Text(
            'Private & Confidential (For Internal Use Only)',
            style: pw.TextStyle(
              fontSize: 10,
              font: ttfBold,
              color: PdfColors.white,
            ),
            textAlign: pw.TextAlign.center,
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildApprovalCell(
    String label,
    String value,
    pw.Font ttf,
    pw.Font ttfBold, {
    double? height,
  }) {
    return pw.Container(
      padding: pw.EdgeInsets.all(4),
      height: height,
      child: pw.RichText(
        text: pw.TextSpan(
          children: [
            pw.TextSpan(
              text: label,
              style: pw.TextStyle(fontSize: 8, font: ttfBold),
            ),
            pw.TextSpan(
              text: ' $value',
              style: pw.TextStyle(fontSize: 8, font: ttf),
            ),
          ],
        ),
      ),
    );
  }

  static pw.Widget _buildSmallField(
    String label,
    String value,
    pw.Font ttf,
    pw.Font ttfBold,
  ) {
    return pw.Padding(
      padding: pw.EdgeInsets.all(2),
      child: pw.RichText(
        text: pw.TextSpan(
          children: [
            pw.TextSpan(
              text: label,
              style: pw.TextStyle(fontSize: 7, font: ttfBold),
            ),
            pw.TextSpan(
              text: ' $value',
              style: pw.TextStyle(fontSize: 7, font: ttf),
            ),
          ],
        ),
      ),
    );
  }
}
