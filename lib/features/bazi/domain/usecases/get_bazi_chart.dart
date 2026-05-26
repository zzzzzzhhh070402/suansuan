import '../repositories/bazi_repository.dart';
import '../../data/models/bazi_input.dart';
import '../../data/models/bazi_chart.dart';

class GetBaziChart {
  final BaziRepository _repository;

  const GetBaziChart(this._repository);

  Future<BaziChart> call(BaziInput input) => _repository.getChart(input);
}
