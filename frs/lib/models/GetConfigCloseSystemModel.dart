class Getconfigclosesystemmodel {
  String? day_type_code;
  String? effecitive_date_from;
  String? effecitive_date_to;
  String? end_time;
  int? id;
  String? is_active;
  String? is_deleted;
  String? message_close_system;
  String? message_save_after_closed;
  String? remind_message;
  String? remind_time_mins;
  String? start_time;

  Getconfigclosesystemmodel({
    this.day_type_code,
    this.effecitive_date_from,
    this.effecitive_date_to,
    this.end_time,
    this.id,
    this.is_active,
    this.is_deleted,
    this.message_close_system,
    this.message_save_after_closed,
    this.remind_message,
    this.remind_time_mins,
    this.start_time,
  });

  Getconfigclosesystemmodel.fromJson(Map<String,dynamic> json) {
      day_type_code = json['day_type_code'];
      effecitive_date_from = json['effecitive_date_from'];
      effecitive_date_to= json['effecitive_date_to'] ;
      end_time = json['end_time'];
      id = json['id'];
      is_active = json['is_active'];
      is_deleted = json['is_deleted'];
      message_close_system = json['message_close_system'];
      message_save_after_closed = json['message_save_after_closed'];
      remind_message = json['remind_message'];
      remind_time_mins = json['remind_time_mins'];
      start_time = json['start_time'];

  }
}