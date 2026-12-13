import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/library/domain/library.dart';

abstract class LibraryRepository {
  Future<Result<List<Book>, Failure>> listBooks({required int institutionId});
  Future<Result<List<BookIssue>, Failure>> listIssues({required int institutionId});
  Future<Result<int, Failure>> createBook(Book b);
  Future<Result<int, Failure>> createIssue(BookIssue bi);
  Stream<List<Book>> watchBooks({required int institutionId});
}

class LibraryRepositoryImpl implements LibraryRepository {
  LibraryRepositoryImpl(this._db); final AppDatabase _db;
  Book _map(BooksData r) => Book(id: r.id, accessionNo: r.accessionNo, title: r.title, author: r.author, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Book>, Failure>> listBooks({required int institutionId}) async {
    try { final rows = await (_db.select(_db.books)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<BookIssue>, Failure>> listIssues({required int institutionId}) async {
    try { final rows = await (_db.select(_db.bookIssues)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => BookIssue(id: r.id, bookId: r.bookId, memberId: r.memberId, memberType: r.memberType, issueDate: r.issueDate, dueDate: r.dueDate, fine: r.fine, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createBook(Book b) async => _db.transaction(() async { try { final id = await _db.into(_db.books).insert(BooksCompanion(accessionNo: Value(b.accessionNo), title: Value(b.title), author: Value(b.author), institutionId: Value(b.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Future<Result<int, Failure>> createIssue(BookIssue bi) async => _db.transaction(() async { try { final id = await _db.into(_db.bookIssues).insert(BookIssuesCompanion(bookId: Value(bi.bookId), memberId: Value(bi.memberId), memberType: Value(bi.memberType), issueDate: Value(bi.issueDate), dueDate: Value(bi.dueDate), fine: Value(bi.fine ?? 0), institutionId: Value(bi.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Book>> watchBooks({required int institutionId}) => (_db.select(_db.books)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
