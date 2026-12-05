import 'package:drift/drift.dart';
import '../database.dart';

part 'files_dao.g.dart';

@DriftAccessor(tables: [Files, Trash])
class FilesDao extends DatabaseAccessor<AppDatabase> with _$FilesDaoMixin {
  final AppDatabase db;
  FilesDao(this.db) : super(db);

  /// جلب جميع الملفات النشطة (التي ليست في سلة المحذوفات)
  Future<List<FileEntry>> getActiveFiles() async {
    final trashedIdsQuery = select(trash).join([])..addColumns([trash.fileId]);
    final trashedIds = await trashedIdsQuery.map((row) => row.read(trash.fileId)!).get();
    
    final query = select(files);
    if (trashedIds.isNotEmpty) {
      query.where((t) => t.id.isNotIn(trashedIds));
    }
    return query.get();
  }

  /// جلب الملفات المفضلة
  Future<List<FileEntry>> getFavoriteFiles() {
    return (select(files)..where((t) => t.isFavorite.equals(true))).get();
  }

  /// البحث عن الملفات
  Future<List<FileEntry>> searchFiles(String keyword) {
    return (select(files)..where((t) => t.displayName.like('%$keyword%'))).get();
  }

  /// إدراج ملف جديد
  Future<int> insertFile(FilesCompanion file) {
    return into(files).insert(file);
  }

  /// تحديث حالة المفضلة
  Future<int> toggleFavorite(String fileId, bool isFavorite) {
    return (update(files)..where((t) => t.id.equals(fileId))).write(
      FilesCompanion(isFavorite: Value(isFavorite)),
    );
  }

  /// حذف نهائي لملف من جدول الملفات
  Future<int> deleteFile(String fileId) {
    return (delete(files)..where((t) => t.id.equals(fileId))).go();
  }
}
