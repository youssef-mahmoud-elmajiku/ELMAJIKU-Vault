import 'package:drift/drift.dart';
import '../database.dart';

part 'trash_dao.g.dart';

@DriftAccessor(tables: [Trash, Files])
class TrashDao extends DatabaseAccessor<AppDatabase> with _$TrashDaoMixin {
  final AppDatabase db;
  TrashDao(this.db) : super(db);

  /// جلب الملفات الموجودة في السلة مع بياناتها الأصلية
  Future<List<FileEntry>> getTrashedFiles() async {
    final query = select(files).join([
      innerJoin(trash, trash.fileId.equalsExp(files.id)),
    ]);
    final results = await query.get();
    return results.map((row) => row.readTable(files)).toList();
  }

  /// نقل ملف إلى سلة المحذوفات
  Future<int> moveToTrash(TrashCompanion trashEntry) {
    return into(trash).insert(trashEntry);
  }

  /// استعادة ملف من السلة
  Future<int> restoreFile(String fileId) {
    return (delete(trash)..where((t) => t.fileId.equals(fileId))).go();
  }

  /// حذف نهائي لملف من السلة
  Future<int> deleteFromTrash(String fileId) {
    return (delete(trash)..where((t) => t.fileId.equals(fileId))).go();
  }
}
