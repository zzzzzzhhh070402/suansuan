import '../../data/models/bazi_input.dart';
import '../../data/models/bazi_chart.dart';
import '../../data/models/bazi_report.dart';

abstract class BaziRepository {
  Future<BaziChart> getChart(BaziInput input);
  Future<BaziReport> getReport(String chartId);
}
