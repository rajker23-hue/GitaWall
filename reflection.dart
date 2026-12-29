class Reflection {
  const Reflection({required this.id, required this.title, required this.body, required this.reference, required this.note});
  final String id, reference;
  final Map<String,String> title, body, note;
  factory Reflection.fromJson(Map<String,dynamic> j) {
    Map<String,String> m(dynamic x)=>(x as Map<String,dynamic>).map((k,v)=>MapEntry(k,v.toString()));
    return Reflection(id:j['id'], title:m(j['title']), body:m(j['reflection']), reference:j['verse_reference'], note:m(j['source_note']));
  }
  String get(Map<String,String> map, String lang)=>map[lang]??map['en']??'';
}
