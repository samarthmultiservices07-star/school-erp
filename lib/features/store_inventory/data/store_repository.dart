import 'package:drift/drift.dart';
import 'package:school_erp/core/error/result.dart';
import 'package:school_erp/data/database/app_database.dart';
import 'package:school_erp/features/store_inventory/domain/store.dart';

abstract class StoreRepository {
  Future<Result<List<Item>, Failure>> listItems({required int institutionId});
  Future<Result<List<StockMovement>, Failure>> listMovements({required int institutionId});
  Future<Result<int, Failure>> createItem(Item i);
  Future<Result<int, Failure>> createMovement(StockMovement m);
  Stream<List<Item>> watchItems({required int institutionId});
}

class StoreRepositoryImpl implements StoreRepository {
  StoreRepositoryImpl(this._db); final AppDatabase _db;
  Item _map(ItemsData r) => Item(id: r.id, name: r.name, quantity: r.quantity, rate: r.rate, reorderLevel: r.reorderLevel, institutionId: r.institutionId ?? 0);

  @override Future<Result<List<Item>, Failure>> listItems({required int institutionId}) async {
    try { final rows = await (_db.select(_db.items)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map(_map).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<List<StockMovement>, Failure>> listMovements({required int institutionId}) async {
    try { final rows = await (_db.select(_db.stockMovements)..where((t)=>t.institutionId.equals(institutionId))).get(); return Ok(rows.map((r) => StockMovement(id: r.id, itemId: r.itemId, movementType: r.movementType, quantity: r.quantity, party: r.party, institutionId: r.institutionId ?? 0)).toList()); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); }
  }
  @override Future<Result<int, Failure>> createItem(Item i) async => _db.transaction(() async { try { final id = await _db.into(_db.items).insert(ItemsCompanion(name: Value(i.name), quantity: Value(i.quantity), rate: Value(i.rate), reorderLevel: Value(i.reorderLevel), institutionId: Value(i.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Future<Result<int, Failure>> createMovement(StockMovement m) async => _db.transaction(() async { try { final id = await _db.into(_db.stockMovements).insert(StockMovementsCompanion(itemId: Value(m.itemId), movementType: Value(m.movementType), quantity: Value(m.quantity), party: Value(m.party), institutionId: Value(m.institutionId), createdBy: const Value(null), createdAt: Value(DateTime.now()), updatedAt: Value(DateTime.now()))); return Ok(id); } on Exception catch (e) { return Err(UnknownFailure(params: {'error': e.toString()})); } });
  @override Stream<List<Item>> watchItems({required int institutionId}) => (_db.select(_db.items)..where((t)=>t.institutionId.equals(institutionId))).watch().map((rows)=>rows.map(_map).toList());
}
