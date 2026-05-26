import '../../domain/repositories/bazi_repository.dart';
import '../datasources/bazi_remote_datasource.dart';
import '../models/bazi_input.dart';
import '../models/bazi_chart.dart';
import '../models/bazi_report.dart';

class BaziRepositoryImpl implements BaziRepository {
  final BaziRemoteDataSource _remote;

  BaziRepositoryImpl(this._remote);

  @override
  Future<BaziChart> getChart(BaziInput input) => _remote.getChart(input);

  @override
  Future<BaziReport> getReport(String chartId) => _remote.getReport(chartId);
}
