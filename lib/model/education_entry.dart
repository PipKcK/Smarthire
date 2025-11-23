class EducationEntry {
  String course;
  String board;
  String college;
  DateTime? startdate;
  DateTime? enddate;

  EducationEntry({
    this.course = "Graduate",
    this.board = "CBSE",
    this.college = "Other",
    this.startdate,
    this.enddate,
  });

  bool get isValid => course.isNotEmpty && board.isNotEmpty && college.isNotEmpty;

  String get formattedStart => startdate != null
      ? "${startdate!.day.toString().padLeft(2, '0')}/${startdate!.month.toString().padLeft(2, '0')}/${startdate!.year}"
      : "";

  String get formattedEnd => enddate != null
      ? "${enddate!.day.toString().padLeft(2, '0')}/${enddate!.month.toString().padLeft(2, '0')}/${enddate!.year}"
      : "";
}
