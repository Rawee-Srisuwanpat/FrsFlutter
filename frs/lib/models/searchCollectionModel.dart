class SearchCollectionField {
  //list column field
  static final List<String> values = [
    applicationId,
    nm,
    osamt,
    odamt,
    addr,
    isActive,
  ];

  //กำหนดแต่ละฟิลด์ของตาราง
  static final String applicationId = "application_id";
  static final String nm = "name";
  static final String osamt = "osamt";
  static final String odamt = "odamt";
  static final String addr = "address";
  static final String isActive = "is_active";
}

//data medel
class SearchCollection {
  final String applicationId;
  final String nm;
  final String osamt;
  final String odamt;
  final String addr;
  final String isActive;

  //constructor
  const SearchCollection({
    required this.applicationId,
    required this.nm,
    required this.osamt,
    required this.odamt,
    required this.addr,
    required this.isActive,
  });

  //แปลงข้อมูลจาก Json เป็น  object
  static SearchCollection fromJson(Map<String, Object?> json) => SearchCollection(
    applicationId: json[SearchCollectionField.applicationId] as String,
    nm: json[SearchCollectionField.nm] as String,
    osamt: json[SearchCollectionField.osamt] as String,
    odamt: json[SearchCollectionField.odamt] as String,
    addr: json[SearchCollectionField.addr] as String,
    isActive: json[SearchCollectionField.isActive] as String,
    // active: json[UserFields.active] == 1,
  );
}
