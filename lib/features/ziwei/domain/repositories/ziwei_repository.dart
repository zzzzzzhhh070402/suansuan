import '../../data/models/ziwei_chart.dart';
import '../../../bazi/data/models/bazi_input.dart';

abstract class ZiweiRepository {
  Future<ZiweiChart> getChart(BaziInput input);
}
