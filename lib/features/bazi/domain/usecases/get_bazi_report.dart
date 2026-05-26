import '../repositories/bazi_repository.dart';
import '../../data/models/bazi_report.dart';

class GetBaziReport {
  final BaziRepository _repository;

  const GetBaziReport(this._repository);

  Future<BaziReport> call(String chartId) => _repository.getReport(chartId);
}
