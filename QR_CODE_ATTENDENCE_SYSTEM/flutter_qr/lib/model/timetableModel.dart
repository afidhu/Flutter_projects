class TimetablePerCr {
  int? timetableId;
  String? day;
  String? date;
  String? startTime;
  String? endTime;
  int? classYear;
  String? classLevel;
  int? programId;
  String? programName;

  TimetablePerCr(
      {this.timetableId,
        this.day,
        this.date,
        this.startTime,
        this.endTime,
        this.classYear,
        this.classLevel,
        this.programId,
        this.programName});

  TimetablePerCr.fromJson(Map<String, dynamic> json) {
    timetableId = json['timetable_id'];
    day = json['day'];
    date = json['date'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    classYear = json['class_year'];
    classLevel = json['class_level'];
    programId = json['program_id'];
    programName = json['program_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['timetable_id'] = this.timetableId;
    data['day'] = this.day;
    data['date'] = this.date;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['class_year'] = this.classYear;
    data['class_level'] = this.classLevel;
    data['program_id'] = this.programId;
    data['program_name'] = this.programName;
    return data;
  }
}
