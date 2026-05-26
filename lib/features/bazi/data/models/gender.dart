enum Gender { male, female }

extension GenderX on Gender {
  String get label => this == Gender.male ? '男' : '女';
  String get labelFull => this == Gender.male ? '男性' : '女性';
  bool get isYang => this == Gender.male;
}
