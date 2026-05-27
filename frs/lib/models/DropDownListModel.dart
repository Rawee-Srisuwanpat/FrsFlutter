class DropdownListModel {
  String?  code ;
  String?  name;
  String?  display;

  DropdownListModel({
    this.code ,
    this.name ,
    this.display
  });

  DropdownListModel.fromJson(Map<String,dynamic> json)
  {
    code = json['code'];
    name = json['name'];
    display = '$code | $name' ;
  }
}
