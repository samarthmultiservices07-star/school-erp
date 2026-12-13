# School & College Management System — Product Requirements Document

**Source:** Marathi PRD PDF ("स्कूल आणि कॉलेज मॅनेजमेंट सिस्टम प्रोजेक्ट रिक्वायरमेंट डॉक्युमेंट")
**Date:** Dec 12, 2026 · Author: Bhakti

## Purpose & Scope

Operate a school, junior college, and senior college through a single software product.
Single Flutter codebase for Web, Desktop (Windows), and Android. Web and Desktop run entirely via keyboard.
Modules are enabled or disabled per institution type.

**Deployment model:** SaaS — multiple institutions share the same software. Every table has an `institution_id`.

**Users:** Admin, Principal, Teacher, Clerk, Accountant, Parent, Student.

**Technology:** Frontend and business logic in Dart. Data in Neon (PostgreSQL). Hosting on Cloudflare. Code on GitHub.

## Budget & Timeline

- Timeline: pricing checked Dec 12, 2026. (No fixed timeline stated in the PRD.)
- Cloudflare Workers' official language is not Dart — Dart API is therefore suggested to run in Containers. Containers require the Cloudflare Workers Paid plan, starting at $5/month. Neon Free plan: 1 GB storage per project and 100 CU-hours per month — sufficient for development.
- Free alternative: API written in TypeScript, running on Workers.

## Work Split

| Scope | Component |
|-------|-----------|
| App | Flutter (Dart) — Web, Windows Desktop, Android |
| API | Dart server (Dart Frog or shelf) — rules, permissions, computation |
| API hosting | Cloudflare Containers — running Dart server and delivering frontend |
| Web hosting | Cloudflare Workers static assets — Flutter Web files |
| Files | Cloudflare R2 — photos, TCs, documents |
| Database | Neon (PostgreSQL), Singapore region — all data |
| Code & deployment | GitHub + GitHub Actions — versioning, testing, auto-deploy |
| Security | JWT + role-based permissions |

## Common UI Layout & Keyboard Conventions (Web & Desktop)

**Common screen layout:** All modules share one frame, but each module has its own name, icon, and colors.

- **Top bar:** logo, search (`/`), institution/branch selector, `+` New, notifications, Settings, profile
- **Left bar:** dark color, icon + name, selected module highlighted
- **Header:** module name, with tabs below it
- **Main area:** cards, charts, lists/tables
- **Form:** two columns, Save and Cancel at bottom. Single column on mobile.
- **Right pane:** help, tasks, documents
- **Android:** drawer instead of left bar, bottom navigation bar at bottom

**Keyboard actions:**
- `/` — search any screen or action from anywhere
- `Alt+N` — new record
- `Enter` / `Tab` — next field
- `Shift+Tab` — previous field
- `Ctrl+S` — save
- `Esc` — cancel / close
- `↑` `↓` + `Enter` — navigate list and open record
- `F2` — rename selected field
- `Alt+1…9` — switch tabs
- `F1` — keyboard shortcut help

## Modules — 25 Total, 7 Phases

| # | Module | Phase | College |
|---|--------|-------|---------|
| 1 | Institution Setup | 1 | Yes |
| 2 | Users, Roles, Permissions | 1 | Yes |
| 3 | Audit, Backup, Consent | 2 | Yes |
| 4 | Inquiry & Admission | 1 | Yes |
| 5 | Student Information | 1 | Yes |
| 6 | Student Attendance | 1 | Yes |
| 7 | Promotion, TC, Certificates | 2 | Yes |
| 8 | Subjects & Syllabus | 2 | Yes |
| 9 | Timetable | 2 | Yes |
| 10 | Homework & Study Material | 2 | Yes |
| 11 | Exams & Results | 1 | Yes |
| 12 | Courses, Semesters, Credits | 3 | College |
| 13 | Internal Marks & ATKT | 3 | College |
| 14 | Placement & Alumni | 3 | College |
| 15 | Fees | 1 | Yes |
| 16 | Scholarship | 2 | Yes |
| 17 | Accounting & Expense | 2 | Yes |
| 18 | Staff, Leave, Payroll | 2 | Yes |
| 19 | Library | 3 | Yes |
| 20 | Transport | 3 | Yes |
| 21 | Hostel | 3 | Yes |
| 22 | Store & Inventory | 3 | Yes |
| 23 | Notices & Messages | 2 | Yes |
| 24 | Parent, Student, Teacher Portal | 2 | Yes |
| 25 | Dashboard & Reports | 2 | Yes |

**Phase rollout:** Phase 1 covers day-to-day school operations.
- Phase 1: Modules 1, 2, 4, 5, 6, 11, 15
- Phase 2: Modules 3, 7–10, 16–18, 23–25
- Phase 3: Modules 12–14, 19–22

Open questions: one institution or many (SaaS)? Which boards/universities first? Offline attendance and fees? Cloudflare Paid plan? SMS/WhatsApp provider?

Student data is sensitive. Parental consent and DPDP Act provisions must be legally verified before launch.

## Base Table Spec (All Modules)

Every table automatically has these columns: `id`, `institution_id`, `created_by`, `created_at`, `updated_at`. `*` means required field.

### Module 1 — Institution Setup

**UI:** Tabs: Profile, Branch, Academic Year, Class & Division. Left side: tree Branch → Class → Division. Right side: form.

**Tables:** `institutions`, `academic_years`, `classes`, `divisions`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Institution name * | `name` | Text | |
| Institution type * | `type` | Dropdown | School / Junior College / Senior College |
| UDISE / College code * | `reg_code` | Text | Unique |
| Board / University * | `board` | Dropdown | |
| Address * | `address` | Multiline | |
| Mobile * | `phone` | Number | 10 digits |
| Academic year * | `year_name` | Text | e.g. 2026-27 |
| Class & Division * | `class_name`, `division` | Text | Unique per year |

### Module 2 — Users, Roles & Permissions

**UI:** Tabs: Users, Roles. User list table. Role screen has Module × (View, Add, Edit, Delete) checkbox grid; Space to check.

**Tables:** `users`, `roles`, `permissions`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Full name * | `full_name` | Text | |
| Mobile * | `phone` | Number | Unique |
| Email | `email` | Email | Unique |
| Password * | `password_hash` | Password | Min 8 chars, store hashed |
| Role * | `role_id` | Dropdown | |
| Branch * | `branch_id` | Multi-select | |
| Active * | `is_active` | Switch | Default: On |

### Module 3 — Audit, Backup & Consent

**UI:** Tabs: Audit Log, Backup, Parental Consent. Read-only table with date and user filters.

**Tables:** `consents`, `audit_logs` (auto-populated)

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Student * | `student_id` | Search | |
| Guardian name * | `guardian_name` | Text | |
| Consent type * | `purpose` | Dropdown | Data / Photo / APAAR |
| Decision * | `status` | Radio | Approved / Rejected / Withdrawn |
| Date * | `consent_date` | Date | |
| Proof | `proof_file` | File | PDF or Photo |

### Module 4 — Inquiry & Admission

**UI:** Tabs: Inquiry, Admission, Merit List, Transfer-In. Top cards: New, Pending, Approved, Vacant Seats. Below: Admission list.

**Tables:** `admissions`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Applicant name * | `applicant_name` | Text | |
| Date of birth * | `dob` | Date | Age check |
| Class / Course * | `class_id` | Dropdown | Seat check |
| Guardian mobile * | `guardian_phone` | Number | 10 digits |
| Admission type * | `admission_type` | Dropdown | New / Transfer / RTE |
| Category | `category` | Dropdown | |
| Previous school | `previous_school` | Text | Required for Transfer |
| TC received * | `tc_status` | Dropdown | Received / Pending |
| Status * | `status` | Dropdown | Application / Verification / Temporary / Confirmed |

### Module 5 — Student Information

**UI:** List (GR No., Name, Class, Mobile, Fee Balance). Profile tabs: Personal, Guardian, Academic, Documents, Fees, Attendance.

**Tables:** `students`, `guardians`, `student_documents`

### Module 6 — Student Attendance

**UI:** Top: Date, Class, Division. Below: student checkbox grid. All default Present. `A` Absent, `P` Present, `L` Leave, `Ctrl+S` Save. Monthly report in separate tab.

**Tables:** `student_attendance`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| TC applied * | `tc_status` | Dropdown | Applied / Pending |
| Status * | `status` | Dropdown | Admission / Verification / Temporary / Confirmed |

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| GR No. * | `gr_no` | Text | Unique per institution |
| Full name * | `full_name` | Text | |
| Gender * | `gender` | Radio | |
| Date of birth | `dob` | Date | |
| Aadhaar | `aadhaar_enc` | Number | Encrypted, last 4 digits shown |
| PEN / APAAR | `pen_no`, `apaar_id` | Text | Duplicate check |
| Class / Division * | `division_id` | Dropdown | |
| Roll number | `roll_no` | Number | Unique per division |
| Parent name & mobile * | `guardians` | Sub-form | Min 1 |
| Photo | `photo_url` | File | Max 2 MB |

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Date * | `att_date` | Date | Not future |
| Division * | `division_id` | Dropdown | |
| Period * | `period_no` | Number | For college |

### Module 7 — Promotion, TC & Certificates

**UI:** Tabs: Promotion (bulk select), TC, Bonafide, ID Card. Preview before print.

**Tables:** `certificates`, `enrollments`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Student * | `student_id` | Grid | Date + Period unique |
| Status * | `status` | Key | P / A / L |
| Remark | `remark` | Text | |

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Student * | `student_id` | Search | |
| Certificate type * | `cert_type` | Dropdown | TC / Bonafide / ID |
| Certificate No. * | `cert_no` | Auto | Unique |
| Date * | `issue_date` | Date | |
| Reason | `reason` | Text | Required for TC |
| Next class * | `next_class_id` | Dropdown | For promotion |

### Module 8 — Subjects & Syllabus

**UI:** Tabs: Subject, Syllabus, Lesson Plan. On class selection, subject list on left; units & progress pane on right.

**Tables:** `subjects`, `syllabus_units`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Subject name * | `name` | Text | |
| Subject code * | `code` | Text | Unique |
| Class / Course * | `class_id` | Dropdown | |
| Type * | `subject_type` | Dropdown | Compulsory / Optional / Practical |
| Teacher * | `teacher_id` | Search | |

### Module 9 — Timetable

**UI:** Weekly grid (day × period). Select cell with arrow keys, Enter to assign subject. Teacher double-booked = red warning. Substitute periods tab.

**Tables:** `timetable_slots`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Division * | `division_id` | Dropdown | |
| Day * | `weekday` | Dropdown | |
| Period * | `period_no` | Number | |
| Time | `start_time`, `end_time` | Time | |
| Subject * | `subject_id` | Dropdown | |
| Teacher * | `teacher_id` | Dropdown | Time clash check |
| Room | `room` | Text | |

### Module 10 — Homework & Study Material

**UI:** Tabs: Homework, Material, Submissions. Card list: each with class, last date, submission count.

**Tables:** `assignments`, `submissions`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Title * | `title` | Text | |
| Division * | `division_id` | Multi-select | |
| Subject * | `subject_id` | Dropdown | |
| Instructions | `instructions` | Multiline | |
| File | `file_url` | File | Max 10 MB |
| Due date * | `due_date` | Date | Today or future |

### Module 11 — Exams & Results

**UI:** Tabs: Exam, Question Paper, Marks Entry, Results. Marks entry like Excel sheet, Enter to move to next student.

**Tables:** `exams`, `exam_subjects`, `marks`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Exam name * | `name` | Text | |
| Class * | `class_id` | Dropdown | |
| Subject * | `subject_id` | Dropdown | |
| Date * | `exam_date` | Date | |
| Total / Pass marks * | `max_marks`, `pass_marks` | Number | Pass ≤ Total |
| Student marks * | `marks_obtained` | Grid | 0 to Total |
| Absent | `is_absent` | Checkbox | |

### Module 12 — Courses, Semesters & Credits (College)

**UI:** Tabs: Courses, Semesters, Subject Selection. Tree: Course → Semester → Subject. Sum of selected credits shown at top.

**Tables:** `courses`, `semesters`, `course_subjects`, `elective_choices`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Department * | `department_id` | Dropdown | |
| Course name * | `course_name` | Text | |
| Duration * | `semester_count` | Number | |
| Semester * | `semester_no` | Dropdown | |
| Subject * | `subject_id` | Search | |
| Credits * | `credits` | Number | > 0 |

### Module 13 — Internal Marks & ATKT (College)

**UI:** Tabs: Internal, External, Backlog. Marks grid and SGPA/CGPA cards. Grade rules set per university in Settings.

**Tables:** `assessments`, `backlogs`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Student * | `student_id` | Grid | |
| Course Subject * | `course_subject_id` | Dropdown | |
| Internal marks * | `internal_marks` | Number | Up to max |
| External marks | `external_marks` | Number | Up to max |
| Attempt no. * | `attempt_no` | Number | |
| Result | `result` | Auto | Pass / Fail / ATKT |

### Module 14 — Placement & Alumni (College)

**UI:** Tabs: Companies, Drives, Applications, Alumni. Drive status in Kanban cards.

**Tables:** `placement_drives`, `placement_applications`, `alumni`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Company * | `company_name` | Text | |
| Job role * | `job_role` | Text | |
| Eligibility | `eligibility` | Multiline | |
| Drive date * | `drive_date` | Date | |
| Package | `package_lpa` | Number | |
| Student status | `status` | Dropdown | Applied / Interview / Selected |

### Module 15 — Fees

**UI:** Tabs: Fee Structure, Collection, Dues, Receipts. Top cards: Today's Collection, Total Dues, Overdue. Collection screen: Student search → Pending instalments → Amount → Ctrl+S → Receipt.

**Tables:** `fee_structures`, `fee_dues`, `fee_receipts`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Fee type * | `fee_head` | Dropdown | |
| Class * | `class_id` | Dropdown | |
| Student * | `student_id` | Search | |
| Instalment no. & due date * | `installment_no`, `due_date` | Number, Date | |
| Discount | `discount` | Currency | Permission required |
| Amount paid * | `amount_paid` | Currency | Not more than dues |
| Method * | `pay_mode` | Dropdown | Cash / UPI / Bank / Cheque |
| Reference no. | `ref_no` | Text | Required except Cash |

### Module 16 — Scholarship

**UI:** Tabs: Scheme, Applications, Distribution. List filterable by status.

**Tables:** `scholarships`, `scholarship_applications`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Scheme name * | `scheme_name` | Dropdown | |
| Student * | `student_id` | Search | |
| Application no. | `portal_ref` | Text | Government portal ref |
| Approved amount | `amount` | Currency | |
| Documents | `documents` | Multi-file | |
| Status * | `status` | Dropdown | Application / Approved / Disbursed / Rejected |

### Module 17 — Accounting & Expense

**UI:** Dashboard like screenshot: Profit/Loss, Cash Flow, Income vs Expense. Tabs: Voucher, Ledger, Day Book, Trial Balance.

**Tables:** `ledgers`, `vouchers`, `voucher_lines`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Voucher type * | `voucher_type` | Dropdown | Receipt / Payment / Journal / Contra |
| Date * | `voucher_date` | Date | |
| Ledger * | `ledger_id` | Search | |
| Debit / Credit * | `debit`, `credit` | Grid | Both sums equal |
| Narration | `narration` | Text | |
| Attachment | `attachment` | File | |

### Module 18 — Staff, Leave & Payroll

**UI:** Tabs: Employee, Attendance, Leave, Payroll. Payroll screen: monthly grid and payslip preview.

**Tables:** `staff`, `staff_attendance`, `leaves`, `payroll`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Name * | `full_name` | Text | |
| Designation & Dept * | `designation`, `department_id` | Dropdown | |
| Join date * | `join_date` | Date | |
| Basic pay * | `basic_pay` | Currency | Authorized roles only |
| Bank details | `bank_enc` | Text | Encrypted |
| Leave type & dates | `leave_type`, `from_date`, `to_date` | Dropdown, Date | Date clash check |

### Module 19 — Library

**UI:** Tabs: Books, Issues, Returns, Fines. Barcode scan or type code + Enter.

**Tables:** `books`, `book_issues`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Accession no. * | `accession_no` | Text | Unique |
| Book & Author * | `title`, `author` | Text | |
| Member * | `member_id` | Search | Student or Staff |
| Issue date * | `issue_date` | Date | |
| Due date * | `due_date` | Date | |
| Fine | `fine` | Currency | Auto-calculated |

### Module 20 — Transport

**UI:** Tabs: Vehicles, Routes, Stops, Student Allocation. Cards by route and vacant seats.

**Tables:** `vehicles`, `routes`, `stops`, `transport_allocations`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Vehicle no. * | `vehicle_no` | Text | Unique |
| Capacity * | `capacity` | Number | |
| Driver | `driver_name`, `driver_phone` | Text | |
| Route & Stop * | `route_id`, `stop_id` | Dropdown | |
| Student * | `student_id` | Search | Capacity check |
| Insurance / Fitness expiry | `expiry_date` | Date | Alert 30 days before |

### Module 21 — Hostel

**UI:** Tabs: Buildings, Rooms, Allocation, Gate Pass. Colour-coded room grid: Vacant / Full.

**Tables:** `rooms`, `hostel_allocations`, `gate_passes`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Building & Room * | `block`, `room_no` | Text | Unique |
| Beds * | `beds` | Number | |
| Student * | `student_id` | Search | One active allocation |
| From date * | `from_date` | Date | |
| Gate pass time | `out_time`, `in_time` | DateTime | Parental consent |

### Module 22 — Store & Inventory

**UI:** Tabs: Items, Inward, Outward, Assets. Low-stock card on top.

**Tables:** `items`, `stock_movements`, `assets`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Item name * | `item_name` | Text | |
| Transaction * | `movement_type` | Radio | Inward / Outward |
| Quantity * | `quantity` | Number | Outward not more than stock |
| Rate | `rate` | Currency | |
| Supplier / Party | `party` | Text | |
| Reorder level | `reorder_level` | Number | |

### Module 23 — Notices & Messages

**UI:** Tabs: Notices, SMS/WhatsApp, Templates, Sent. Form on left, message preview on right.

**Tables:** `notices`, `message_logs`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Title * | `title` | Text | |
| Message * | `body` | Multiline | |
| Audience * | `audience` | Multi-select | Class / Role / Person |
| Channel * | `channel` | Checkbox | App / SMS / WhatsApp |
| Send time | `send_at` | DateTime | Empty = immediately |

### Module 24 — Parent, Student & Teacher Portal

**UI:** Mainly Android. Cards: Attendance, Fee Dues, Homework, Results, Notices. Each sees only their own data.

**Tables:** `portal_requests` (remaining data read from other modules)

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Request type * | `request_type` | Dropdown | Leave / Certificate / Complaint |
| Student * | `student_id` | Dropdown | Own children only |
| Dates | `from_date`, `to_date` | Date | For leave |
| Details * | `details` | Multiline | |
| Attachment | `attachment` | File | |

### Module 25 — Dashboard & Reports

**UI:** Layout like screenshot. Tabs: Overview, Students, Fees, Attendance, Accounts. Cards: Total Students, Today's Attendance, Fee Dues, Cash Flow chart. PDF and Excel export. UDISE+ and NAAC data reports.

**Tables:** `saved_reports`

| Field | Column | Input | Rule |
|-------|--------|-------|------|
| Report type * | `report_type` | Dropdown | |
| Period * | `from_date`, `to_date` | Date range | |
| Branch / Class | `branch_id`, `class_id` | Dropdown | As per permission |
| Format * | `format` | Radio | Screen / PDF / Excel |

## Phases & Open Questions

**Phase rollout:** Phase 1 covers day-to-day school operations.
- Phase 1: Modules 1, 2, 4, 5, 6, 11, 15
- Phase 2: Modules 3, 7–10, 16–18, 23–25
- Phase 3: Modules 12–14, 19–22

Student data is sensitive. Parental consent and DPDP Act provisions must be legally verified before launch.

**Open questions:**
- Single institution or multi-institution SaaS?
- Which boards and universities first?
- Offline attendance and fee entry required?
- Will the Cloudflare Paid plan be used?
- Which SMS and WhatsApp service provider?
