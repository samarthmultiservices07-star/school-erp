import 'package:equatable/equatable.dart';

class Book extends Equatable {
  const Book({required this.id, required this.accessionNo, required this.title, this.author, required this.institutionId});
  final int id; final String accessionNo; final String title; final String? author; final int institutionId;
  @override List<Object?> get props => [id, accessionNo, title, author, institutionId];
}

class BookIssue extends Equatable {
  const BookIssue({required this.id, required this.bookId, this.memberId, this.memberType, this.issueDate, this.dueDate, this.fine, required this.institutionId});
  final int id; final int bookId; final int? memberId; final String? memberType; final DateTime? issueDate; final DateTime? dueDate; final double? fine; final int institutionId;
  @override List<Object?> get props => [id, bookId, memberId, memberType, issueDate, dueDate, fine, institutionId];
}
