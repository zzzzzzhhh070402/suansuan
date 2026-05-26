import '../../domain/repositories/ziwei_repository.dart';
import '../datasources/ziwei_remote_datasource.dart';
import '../../../bazi/data/models/bazi_input.dart';
import '../models/ziwei_chart.dart';

class ZiweiRepositoryImpl implements ZiweiRepository {
  final ZiweiRemoteDataSource _remote;

  ZiweiRepositoryImpl(this._remote);

  @override
  Future<ZiweiChart> getChart(BaziInput input) => _remote.getChart(input);
}
