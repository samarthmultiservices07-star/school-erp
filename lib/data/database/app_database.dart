library school_erp.data.database;

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

part 'app_database.g.dart';

// ---------------------------------------------------------------------------
// Base columns: every table gets id, institution_id, created_by,
// created_at, updated_at.
// ---------------------------------------------------------------------------
class BaseTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get institutionId => integer().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}

// ===========================================================================
// Module 1 — Institution Setup
// ===========================================================================
@DataClassName('InstitutionsData', companion: 'InstitutionsCompanion')
class Institutions extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get type =>
      text().withLength(min: 1)(); // school / junior / senior
  TextColumn get regCode => text().withLength(min: 1, max: 50)();
  TextColumn get board => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get yearName => text().nullable()();


}

@DataClassName('AcademicYearsData', companion: 'AcademicYearsCompanion')
class AcademicYears extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get yearName => text().withLength(min: 1, max: 20)();

}

@DataClassName('ClassesData', companion: 'ClassesCompanion')
class Classes extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get academicYearId => integer().references(AcademicYears, #id)();

}

@DataClassName('DivisionsData', companion: 'DivisionsCompanion')
class Divisions extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 50)();
  IntColumn get classId => integer().references(Classes, #id)();

}

// ===========================================================================
// Module 2 — Users, Roles, Permissions
// ===========================================================================
@DataClassName('UsersData', companion: 'UsersCompanion')
class Users extends BaseTable {
  TextColumn get fullName => text().withLength(min: 1, max: 200)();
  TextColumn get phone => text().withLength(min: 1, max: 20)();
  TextColumn get email => text().nullable()();
  TextColumn get passwordHash => text().withLength(min: 8)();
  IntColumn get roleId => integer().references(Roles, #id)();
  IntColumn get isActive => integer().nullable()(); // 0/1

}

@DataClassName('RolesData', companion: 'RolesCompanion')
class Roles extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 100)();

}

@DataClassName('PermissionsData', companion: 'PermissionsCompanion')
class Permissions extends BaseTable {
  IntColumn get roleId => integer().references(Roles, #id)();
  TextColumn get module => text().withLength(min: 1, max: 100)();
  BoolColumn get canView => boolean().withDefault(const Constant(true))();
  BoolColumn get canAdd => boolean().withDefault(const Constant(false))();
  BoolColumn get canEdit => boolean().withDefault(const Constant(false))();
  BoolColumn get canDelete => boolean().withDefault(const Constant(false))();

}

// ===========================================================================
// Module 3 — Audit, Backup, Consent
// ===========================================================================
@DataClassName('ConsentsData', companion: 'ConsentsCompanion')
class Consents extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get guardianName => text().withLength(min: 1, max: 200)();
  TextColumn get purpose =>
      text().withLength(min: 1)(); // data / photo / apaar
  TextColumn get status =>
      text().withLength(min: 1)(); // approved / rejected / withdrawn
  DateTimeColumn get consentDate => dateTime().nullable()();
  TextColumn get proofFile => text().nullable()(); // R2 path

}

@DataClassName('AuditLogsData', companion: 'AuditLogsCompanion')
class AuditLogs extends BaseTable {
  IntColumn get userId => integer().nullable()();
  TextColumn get action => text().withLength(min: 1, max: 100)();
  TextColumn get entity => text().withLength(min: 1, max: 100)();
  IntColumn get entityId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();

}

// ===========================================================================
// Module 4 — Inquiry & Admission
// ===========================================================================
@DataClassName('AdmissionsData', companion: 'AdmissionsCompanion')
class Admissions extends BaseTable {
  TextColumn get applicantName => text().withLength(min: 1, max: 200)();
  DateTimeColumn get dob => dateTime().nullable()();
  IntColumn get classId => integer().references(Classes, #id)();
  TextColumn get guardianPhone => text().withLength(min: 1, max: 20)();
  TextColumn get admissionType =>
      text().withLength(min: 1)(); // new / transfer / rte
  TextColumn get category => text().nullable()();
  TextColumn get previousSchool => text().nullable()();
  TextColumn get tcStatus =>
      text().withLength(min: 1)(); // received / pending
  TextColumn get status =>
      text().withLength(min: 1)(); // application / verification / temporary / confirmed

}

// ===========================================================================
// Module 5 — Student Information
// ===========================================================================
@DataClassName('StudentsData', companion: 'StudentsCompanion')
class Students extends BaseTable {
  TextColumn get grNo => text().withLength(min: 1, max: 100)();
  TextColumn get fullName => text().withLength(min: 1, max: 200)();
  TextColumn get gender => text().nullable()(); // male / female / other
  DateTimeColumn get dob => dateTime().nullable()();
  TextColumn get aadhaarEnc => text().nullable()(); // encrypted
  TextColumn get penNo => text().nullable()();
  TextColumn get apaarId => text().nullable()();
  IntColumn get divisionId => integer().references(Divisions, #id)();
  IntColumn get rollNo => integer().nullable()();
  TextColumn get photoUrl => text().nullable()(); // max 2 MB
  TextColumn get tcStatus => text().nullable()();
  TextColumn get admissionStatus => text().nullable()();


}

@DataClassName('GuardiansData', companion: 'GuardiansCompanion')
class Guardians extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get phone => text().withLength(min: 1, max: 20)();

}

@DataClassName('StudentDocumentsData', companion: 'StudentDocumentsCompanion')
class StudentDocuments extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get fileUrl => text().withLength(min: 1)(); // R2 path
  TextColumn get fileType => text().nullable()();

}

// ===========================================================================
// Module 6 — Student Attendance
// ===========================================================================
@DataClassName('StudentAttendanceData', companion: 'StudentAttendanceCompanion')
class StudentAttendance extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get divisionId => integer().references(Divisions, #id)();
  DateTimeColumn get attDate => dateTime().nullable()();
  IntColumn get periodNo => integer().nullable()(); // college
  TextColumn get status => text().withLength(min: 1)(); // P / A / L
  TextColumn get remark => text().nullable()();


}

// ===========================================================================
// Module 7 — Promotion, TC, Certificates
// ===========================================================================
@DataClassName('CertificatesData', companion: 'CertificatesCompanion')
class Certificates extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get certType =>
      text().withLength(min: 1)(); // tc / bonafide / id
  TextColumn get certNo => text().withLength(min: 1, max: 100)();
  DateTimeColumn get issueDate => dateTime().nullable()();
  TextColumn get reason => text().nullable()();
  IntColumn get nextClassId =>
      integer().references(Classes, #id).nullable()();

}

@DataClassName('EnrollmentsData', companion: 'EnrollmentsCompanion')
class Enrollments extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get divisionId => integer().references(Divisions, #id)();
  IntColumn get academicYearId => integer().references(AcademicYears, #id)();
  TextColumn get status => text().withLength(min: 1)();

}

// ===========================================================================
// Module 8 — Subjects & Syllabus
// ===========================================================================
@DataClassName('SubjectsData', companion: 'SubjectsCompanion')
class Subjects extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get code => text().withLength(min: 1, max: 100)();
  IntColumn get classId => integer().references(Classes, #id)();
  TextColumn get subjectType =>
      text().withLength(min: 1)(); // compulsory / optional / practical
  IntColumn get teacherId =>
      integer().references(Users, #id).nullable()();


}

@DataClassName('SyllabusUnitsData', companion: 'SyllabusUnitsCompanion')
class SyllabusUnits extends BaseTable {
  IntColumn get subjectId => integer().references(Subjects, #id)();
  TextColumn get unitTitle => text().withLength(min: 1, max: 200)();
  IntColumn get orderNo => integer().nullable()();
  IntColumn get periods => integer().nullable()();

}

// ===========================================================================
// Module 9 — Timetable
// ===========================================================================
@DataClassName('TimetableSlotsData', companion: 'TimetableSlotsCompanion')
class TimetableSlots extends BaseTable {
  IntColumn get divisionId => integer().references(Divisions, #id)();
  TextColumn get weekday => text().withLength(min: 1, max: 20)();
  IntColumn get periodNo => integer().nullable()();
  TextColumn get startTime => text().nullable()(); // HH:mm
  TextColumn get endTime => text().nullable()(); // HH:mm
  IntColumn get subjectId => integer().references(Subjects, #id)();
  IntColumn get teacherId => integer().references(Users, #id)();
  TextColumn get room => text().nullable()();

}

// ===========================================================================
// Module 10 — Homework & Study Material
// ===========================================================================
@DataClassName('AssignmentsData', companion: 'AssignmentsCompanion')
class Assignments extends BaseTable {
  TextColumn get title => text().withLength(min: 1, max: 200)();
  IntColumn get subjectId => integer().references(Subjects, #id)();
  TextColumn get instructions => text().nullable()();
  TextColumn get fileUrl => text().nullable()(); // max 10 MB
  DateTimeColumn get dueDate => dateTime().nullable()();

}

@DataClassName('AssignmentDivisionsData', companion: 'AssignmentDivisionsCompanion')
class AssignmentDivisions extends BaseTable {
  IntColumn get assignmentId => integer().references(Assignments, #id)();
  IntColumn get divisionId => integer().references(Divisions, #id)();

  @override
  Set<Column> get primaryKey => {assignmentId, divisionId};
}

@DataClassName('SubmissionsData', companion: 'SubmissionsCompanion')
class Submissions extends BaseTable {
  IntColumn get assignmentId => integer().references(Assignments, #id)();
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get fileUrl => text().nullable()();
  DateTimeColumn get submittedAt => dateTime().nullable()();

}

// ===========================================================================
// Module 11 — Exams & Results
// ===========================================================================
@DataClassName('ExamsData', companion: 'ExamsCompanion')
class Exams extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();
  IntColumn get classId => integer().references(Classes, #id)();
  DateTimeColumn get examDate => dateTime().nullable()();

}

@DataClassName('ExamSubjectsData', companion: 'ExamSubjectsCompanion')
class ExamSubjects extends BaseTable {
  IntColumn get examId => integer().references(Exams, #id)();
  IntColumn get subjectId => integer().references(Subjects, #id)();
  IntColumn get maxMarks => integer().nullable()();
  IntColumn get passMarks => integer().nullable()();

}

@DataClassName('MarksData', companion: 'MarksCompanion')
class Marks extends BaseTable {
  IntColumn get examSubjectId => integer().references(ExamSubjects, #id)();
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get marksObtained => integer().nullable()();
  BoolColumn get isAbsent => boolean().withDefault(const Constant(false))();

}

// ===========================================================================
// Module 12-14 — College (Courses/Semesters/Credits, Internal/ATKT, Placement)
// ===========================================================================
@DataClassName('CoursesData', companion: 'CoursesCompanion')
class Courses extends BaseTable {
  IntColumn get departmentId => integer().nullable()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  IntColumn get semesterCount => integer().nullable()();

}

@DataClassName('SemestersData', companion: 'SemestersCompanion')
class Semesters extends BaseTable {
  IntColumn get courseId => integer().references(Courses, #id)();
  IntColumn get semesterNo => integer().nullable()();

}

@DataClassName('CourseSubjectsData', companion: 'CourseSubjectsCompanion')
class CourseSubjects extends BaseTable {
  IntColumn get semesterId => integer().references(Semesters, #id)();
  IntColumn get subjectId => integer().references(Subjects, #id)();
  IntColumn get credits => integer().nullable()();

}

@DataClassName('ElectiveChoicesData', companion: 'ElectiveChoicesCompanion')
class ElectiveChoices extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get courseSubjectId => integer().references(CourseSubjects, #id)();

}

@DataClassName('AssessmentsData', companion: 'AssessmentsCompanion')
class Assessments extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get courseSubjectId => integer().references(CourseSubjects, #id)();
  IntColumn get internalMarks => integer().nullable()();
  IntColumn get externalMarks => integer().nullable()();
  IntColumn get attemptNo => integer().nullable()();
  TextColumn get result => text().nullable()(); // pass / fail / atkt

}

@DataClassName('BacklogsData', companion: 'BacklogsCompanion')
class Backlogs extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get courseSubjectId => integer().references(CourseSubjects, #id)();
  DateTimeColumn get createdAt => dateTime().nullable()();

}

@DataClassName('PlacementDrivesData', companion: 'PlacementDrivesCompanion')
class PlacementDrives extends BaseTable {
  TextColumn get companyName => text().withLength(min: 1, max: 200)();
  TextColumn get jobRole => text().nullable()();
  TextColumn get eligibility => text().nullable()();
  DateTimeColumn get driveDate => dateTime().nullable()();
  RealColumn get packageLpa => real().nullable()();

}

@DataClassName('PlacementApplicationsData', companion: 'PlacementApplicationsCompanion')
class PlacementApplications extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get driveId => integer().references(PlacementDrives, #id)();
  TextColumn get status => text().nullable()(); // applied / interview / selected

}

@DataClassName('AlumniData', companion: 'AlumniCompanion')
class Alumni extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get companyName => text().nullable()();
  TextColumn get jobRole => text().nullable()();

}

// ===========================================================================
// Module 15 — Fees
// ===========================================================================
@DataClassName('FeeStructuresData', companion: 'FeeStructuresCompanion')
class FeeStructures extends BaseTable {
  TextColumn get feeHead => text().withLength(min: 1, max: 100)();
  IntColumn get classId => integer().references(Classes, #id)();
  RealColumn get amount => real().nullable()();

}

@DataClassName('FeeDuesData', companion: 'FeeDuesCompanion')
class FeeDues extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get feeStructureId => integer().references(FeeStructures, #id)();
  IntColumn get installmentNo => integer().nullable()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  RealColumn get amount => real().nullable()();
  RealColumn get amountPaid => real().withDefault(const Constant(0.0))();

}

@DataClassName('FeeReceiptsData', companion: 'FeeReceiptsCompanion')
class FeeReceipts extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get feeDueId => integer().references(FeeDues, #id)();
  RealColumn get amountPaid => real().nullable()();
  DateTimeColumn get paidAt => dateTime().nullable()();
  TextColumn get payMode =>
      text().withLength(min: 1)(); // cash / upi / bank / cheque
  TextColumn get refNo => text().nullable()();

}

// ===========================================================================
// Module 16 — Scholarship
// ===========================================================================
@DataClassName('ScholarshipsData', companion: 'ScholarshipsCompanion')
class Scholarships extends BaseTable {
  TextColumn get schemeName => text().withLength(min: 1, max: 200)();
  RealColumn get amount => real().nullable()();

}

@DataClassName('ScholarshipApplicationsData', companion: 'ScholarshipApplicationsCompanion')
class ScholarshipApplications extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get scholarshipId => integer().references(Scholarships, #id)();
  TextColumn get portalRef => text().nullable()();
  RealColumn get amount => real().nullable()();
  TextColumn get status => text().withLength(min: 1)();

}

// ===========================================================================
// Module 17 — Accounting & Expense
// ===========================================================================
@DataClassName('LedgersData', companion: 'LedgersCompanion')
class Ledgers extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();

}

@DataClassName('VouchersData', companion: 'VouchersCompanion')
class Vouchers extends BaseTable {
  TextColumn get voucherType =>
      text().withLength(min: 1)(); // receipt / payment / journal / contra
  DateTimeColumn get voucherDate => dateTime().nullable()();
  TextColumn get narration => text().nullable()();

}

@DataClassName('VoucherLinesData', companion: 'VoucherLinesCompanion')
class VoucherLines extends BaseTable {
  IntColumn get voucherId => integer().references(Vouchers, #id)();
  IntColumn get ledgerId => integer().references(Ledgers, #id)();
  RealColumn get debit => real().withDefault(const Constant(0.0))();
  RealColumn get credit => real().withDefault(const Constant(0.0))();

}

// ===========================================================================
// Module 18 — Staff, Leave, Payroll
// ===========================================================================
@DataClassName('StaffData', companion: 'StaffCompanion')
class Staff extends BaseTable {
  TextColumn get fullName => text().withLength(min: 1, max: 200)();
  TextColumn get designation => text().nullable()();
  IntColumn get departmentId => integer().nullable()();
  DateTimeColumn get joinDate => dateTime().nullable()();
  RealColumn get basicPay => real().nullable()();
  TextColumn get bankEnc => text().nullable()(); // encrypted

}

@DataClassName('StaffAttendanceData', companion: 'StaffAttendanceCompanion')
class StaffAttendance extends BaseTable {
  IntColumn get staffId => integer().references(Staff, #id)();
  DateTimeColumn get attDate => dateTime().nullable()();
  TextColumn get status => text().nullable()(); // P / A / L

}

@DataClassName('LeavesData', companion: 'LeavesCompanion')
class Leaves extends BaseTable {
  IntColumn get staffId => integer().references(Staff, #id)();
  TextColumn get leaveType => text().nullable()();
  DateTimeColumn get fromDate => dateTime().nullable()();
  DateTimeColumn get toDate => dateTime().nullable()();

}

@DataClassName('PayrollData', companion: 'PayrollCompanion')
class Payroll extends BaseTable {
  IntColumn get staffId => integer().references(Staff, #id)();
  IntColumn get month => integer().nullable()();
  IntColumn get year => integer().nullable()();
  RealColumn get netPay => real().nullable()();

}

// ===========================================================================
// Module 19 — Library
// ===========================================================================
@DataClassName('BooksData', companion: 'BooksCompanion')
class Books extends BaseTable {
  TextColumn get accessionNo => text().withLength(min: 1, max: 100)();
  TextColumn get title => text().withLength(min: 1, max: 500)();
  TextColumn get author => text().nullable()();


}

@DataClassName('BookIssuesData', companion: 'BookIssuesCompanion')
class BookIssues extends BaseTable {
  IntColumn get bookId => integer().references(Books, #id)();
  IntColumn get memberId => integer().nullable()(); // student or staff
  TextColumn get memberType =>
      text().nullable()(); // student / staff
  DateTimeColumn get issueDate => dateTime().nullable()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  RealColumn get fine => real().withDefault(const Constant(0.0))();

}

// ===========================================================================
// Module 20 — Transport
// ===========================================================================
@DataClassName('VehiclesData', companion: 'VehiclesCompanion')
class Vehicles extends BaseTable {
  TextColumn get vehicleNo => text().withLength(min: 1, max: 100)();
  IntColumn get capacity => integer().nullable()();
  TextColumn get driverName => text().nullable()();
  TextColumn get driverPhone => text().nullable()();
  DateTimeColumn get expiryDate => dateTime().nullable()(); // insurance/fitness


}

@DataClassName('RoutesData', companion: 'RoutesCompanion')
class Routes extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();

}

@DataClassName('StopsData', companion: 'StopsCompanion')
class Stops extends BaseTable {
  IntColumn get routeId => integer().references(Routes, #id)();
  TextColumn get name => text().withLength(min: 1, max: 200)();

}

@DataClassName('TransportAllocationsData', companion: 'TransportAllocationsCompanion')
class TransportAllocations extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get routeId => integer().references(Routes, #id)();
  IntColumn get stopId => integer().references(Stops, #id)();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();

}

// ===========================================================================
// Module 21 — Hostel
// ===========================================================================
@DataClassName('RoomsData', companion: 'RoomsCompanion')
class Rooms extends BaseTable {
  TextColumn get block => text().withLength(min: 1, max: 100)();
  TextColumn get roomNo => text().withLength(min: 1, max: 100)();
  IntColumn get beds => integer().nullable()();


}

@DataClassName('HostelAllocationsData', companion: 'HostelAllocationsCompanion')
class HostelAllocations extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  IntColumn get roomId => integer().references(Rooms, #id)();
  DateTimeColumn get fromDate => dateTime().nullable()();

}

@DataClassName('GatePassesData', companion: 'GatePassesCompanion')
class GatePasses extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  DateTimeColumn get outTime => dateTime().nullable()();
  DateTimeColumn get inTime => dateTime().nullable()();

}

// ===========================================================================
// Module 22 — Store & Inventory
// ===========================================================================
@DataClassName('ItemsData', companion: 'ItemsCompanion')
class Items extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();
  IntColumn get quantity => integer().nullable()();
  RealColumn get rate => real().nullable()();
  IntColumn get reorderLevel => integer().nullable()();

}

@DataClassName('StockMovementsData', companion: 'StockMovementsCompanion')
class StockMovements extends BaseTable {
  IntColumn get itemId => integer().references(Items, #id)();
  TextColumn get movementType =>
      text().withLength(min: 1)(); // inward / outward
  IntColumn get quantity => integer().nullable()();
  TextColumn get party => text().nullable()();

}

@DataClassName('AssetsData', companion: 'AssetsCompanion')
class Assets extends BaseTable {
  TextColumn get name => text().withLength(min: 1, max: 200)();
  IntColumn get quantity => integer().nullable()();

}

// ===========================================================================
// Module 23 — Notices & Messages
// ===========================================================================
@DataClassName('NoticesData', companion: 'NoticesCompanion')
class Notices extends BaseTable {
  TextColumn get title => text().withLength(min: 1, max: 200)();
  TextColumn get body => text().withLength(min: 1)();
  DateTimeColumn get sendAt => dateTime().nullable()();

}

@DataClassName('MessageLogsData', companion: 'MessageLogsCompanion')
class MessageLogs extends BaseTable {
  IntColumn get noticeId => integer().references(Notices, #id)();
  TextColumn get channel => text().nullable()(); // app / sms / whatsapp
  TextColumn get status => text().nullable()();

}

// ===========================================================================
// Module 24 — Portal
// ===========================================================================
@DataClassName('PortalRequestsData', companion: 'PortalRequestsCompanion')
class PortalRequests extends BaseTable {
  IntColumn get studentId => integer().references(Students, #id)();
  TextColumn get requestType =>
      text().withLength(min: 1)(); // leave / certificate / complaint
  DateTimeColumn get fromDate => dateTime().nullable()();
  DateTimeColumn get toDate => dateTime().nullable()();
  TextColumn get details => text().nullable()();
  TextColumn get attachment => text().nullable()();

}

// ===========================================================================
// Module 25 — Dashboard & Reports
// ===========================================================================
@DataClassName('SavedReportsData', companion: 'SavedReportsCompanion')
class SavedReports extends BaseTable {
  TextColumn get reportType => text().withLength(min: 1, max: 100)();
  DateTimeColumn get fromDate => dateTime().nullable()();
  DateTimeColumn get toDate => dateTime().nullable()();
  TextColumn get format => text().withLength(min: 1, max: 20)();

}

// ===========================================================================
// Database
// ===========================================================================
@DriftDatabase(
  tables: [
    Institutions,
    AcademicYears,
    Classes,
    Divisions,
    Users,
    Roles,
    Permissions,
    Consents,
    AuditLogs,
    Admissions,
    Students,
    Guardians,
    StudentDocuments,
    StudentAttendance,
    Certificates,
    Enrollments,
    Subjects,
    SyllabusUnits,
    TimetableSlots,
    Assignments,
    AssignmentDivisions,
    Submissions,
    Exams,
    ExamSubjects,
    Marks,
    Courses,
    Semesters,
    CourseSubjects,
    ElectiveChoices,
    Assessments,
    Backlogs,
    PlacementDrives,
    PlacementApplications,
    Alumni,
    FeeStructures,
    FeeDues,
    FeeReceipts,
    Scholarships,
    ScholarshipApplications,
    Ledgers,
    Vouchers,
    VoucherLines,
    Staff,
    StaffAttendance,
    Leaves,
    Payroll,
    Books,
    BookIssues,
    Vehicles,
    Routes,
    Stops,
    TransportAllocations,
    Rooms,
    HostelAllocations,
    GatePasses,
    Items,
    StockMovements,
    Assets,
    Notices,
    MessageLogs,
    PortalRequests,
    SavedReports,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'school_erp',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
