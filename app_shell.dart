import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:home_widget/home_widget.dart';
import '../models/reflection.dart';
import '../services/content.dart';

class AppShell extends StatefulWidget {
 const AppShell({super.key,required this.prefs}); final SharedPreferences? prefs;
 @override State<AppShell> createState()=>_AppShellState();
}
class _AppShellState extends State<AppShell> {
 List<Reflection> items=[]; bool loading=true; String lang='en'; String? loadError; int index=0,tab=0;
 @override void initState(){super.initState(); _load();}
 Future<void> _load() async {
  try {
   lang=widget.prefs?.getString('language')??'en';
   final today=DateTime.now();
   final dayOfYear=today.difference(DateTime(today.year,1,1)).inDays;
   items=await Content.load();
   if(items.isNotEmpty) {
    final saved=widget.prefs?.getInt('selected_reflection');
    index=(saved!=null && saved>=0 && saved<items.length)?saved:(dayOfYear%items.length);
   }
  } catch(e,st) {
   debugPrint('GitaWall startup content error: $e');
   debugPrintStack(stackTrace: st);
   loadError='GitaWall could not load its reflection content. Please reinstall the latest build.';
  } finally { if(mounted)setState(()=>loading=false); }
 }
 String t(Map<String,String> m)=>m[lang]??m['en']??'';
 Future<void> _select(int n) async {setState(()=>index=n); await widget.prefs?.setInt('selected_reflection',n);}
 Future<void> _widget() async {
  if(items.isEmpty)return; final r=items[index];
  await HomeWidget.saveWidgetData<String>('daily_title',t(r.title));
  await HomeWidget.saveWidgetData<String>('daily_reflection',t(r.body));
  await HomeWidget.saveWidgetData<String>('daily_id',r.id);
  await HomeWidget.updateWidget(name:'DailyReflectionWidgetProvider', androidName:'DailyReflectionWidgetProvider');
  if(mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Widget updated. Add GitaWall from your launcher’s Widgets menu.')));
 }
 @override Widget build(BuildContext context)=>Scaffold(
  body:SafeArea(child:loading?const Center(child:CircularProgressIndicator()):loadError!=null?Center(child:Padding(padding:const EdgeInsets.all(24),child:Text(loadError!,textAlign:TextAlign.center))):IndexedStack(index:tab,children:[_home(),_read(),_wallpapers(),_settings()])),
  bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),backgroundColor:const Color(0xFF19191F),
   destinations:const [NavigationDestination(icon:Icon(Icons.home_outlined),label:'Home'),NavigationDestination(icon:Icon(Icons.menu_book_outlined),label:'Read Gita'),NavigationDestination(icon:Icon(Icons.wallpaper_outlined),label:'Wallpapers'),NavigationDestination(icon:Icon(Icons.settings_outlined),label:'Settings') ]));
 Widget _home(){if(items.isEmpty)return const Center(child:Text('No content found'));
  final r=items[index]; return ListView(padding:const EdgeInsets.all(20),children:[
   const Text('GitaWall',style:TextStyle(fontSize:29,fontWeight:FontWeight.w600)),const SizedBox(height:4),
   Text('A quiet moment with the Bhagavad Gita',style:TextStyle(color:Colors.white.withValues(alpha:.6))),const SizedBox(height:20),
   Container(height:190,decoration:BoxDecoration(borderRadius:BorderRadius.circular(22),gradient:const LinearGradient(colors:[Color(0xFF28364B),Color(0xFF75563D),Color(0xFF171923)])),child:Stack(children:[const Positioned(left:18,top:18,child:Text('GITAWALL',style:TextStyle(letterSpacing:4,color:Color(0xFFE9D4A5),fontSize:10))),Center(child:Icon(Icons.self_improvement,size:100,color:Color(0xFFE9D4A5).withValues(alpha:.8))),const Positioned(right:18,bottom:16,child:Text('श्री कृष्ण',style:TextStyle(fontSize:23,color:Colors.white)))])),
   const SizedBox(height:24),const Text('TODAY’S REFLECTION',style:TextStyle(color:Color(0xFFC6A15B),letterSpacing:2,fontSize:11)),const SizedBox(height:12),
   Text(t(r.title),style:const TextStyle(fontSize:25,height:1.3,fontWeight:FontWeight.w500)),const SizedBox(height:12),
   Text(t(r.body),style:TextStyle(fontSize:16,height:1.6,color:Colors.white.withValues(alpha:.82))),const SizedBox(height:16),
   Text(r.reference,style:const TextStyle(color:Color(0xFFE3C98F))),const SizedBox(height:8),
   Text(t(r.note),style:TextStyle(fontSize:11,color:Colors.white.withValues(alpha:.48))),const SizedBox(height:20),
   OutlinedButton.icon(onPressed:()=>_select((index+1)%items.length),icon:const Icon(Icons.navigate_next),label:const Text('Next reflection')),
   FilledButton.icon(onPressed:_widget,icon:const Icon(Icons.widgets_outlined),label:const Text('Update home-screen widget'))]); }
 Widget _read()=>ListView(padding:const EdgeInsets.all(16),children:[const Text('Daily reflections',style:TextStyle(fontSize:27,fontWeight:FontWeight.w600)),const SizedBox(height:12),...items.asMap().entries.map((e)=>Card(color:e.key==index?const Color(0xFF302A20):const Color(0xFF19191F),child:ListTile(onTap:()=>_select(e.key),leading:CircleAvatar(child:Text('${e.key+1}')),title:Text(t(e.value.title),maxLines:2,overflow:TextOverflow.ellipsis),subtitle:Text(e.value.reference),trailing:e.key==index?const Icon(Icons.check,color:Color(0xFFC6A15B)):null)))]);
 Widget _wallpapers()=>ListView(padding:const EdgeInsets.all(20),children:[const Text('Wallpapers',style:TextStyle(fontSize:27,fontWeight:FontWeight.w600)),const SizedBox(height:16),Container(height:360,decoration:BoxDecoration(borderRadius:BorderRadius.circular(22),gradient:const LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:[Color(0xFF28364B),Color(0xFF75563D),Color(0xFF171923)])),child:const Center(child:Icon(Icons.self_improvement,size:130,color:Color(0xFFE9D4A5)))),const SizedBox(height:14),const Text('Artwork placeholder',style:TextStyle(fontSize:18)),const SizedBox(height:6),const Text('Your 20 Gemini wallpapers can be added here. Wallpaper browsing and automatic setting are not implemented in this starter version.',style:TextStyle(height:1.5,color:Colors.white70))]);
 Widget _settings()=>ListView(padding:const EdgeInsets.all(20),children:[const Text('Settings',style:TextStyle(fontSize:27,fontWeight:FontWeight.w600)),const SizedBox(height:20),const Text('LANGUAGE',style:TextStyle(color:Color(0xFFC6A15B),letterSpacing:2)),const SizedBox(height:8),Card(child:Column(children:[_language('English','en'),const Divider(height:1),_language('தமிழ்','ta'),const Divider(height:1),_language('हिन्दी','hi')])),const SizedBox(height:18),const ListTile(leading:Icon(Icons.cloud_off_outlined),title:Text('Offline-first'),subtitle:Text('No account required. Reflections are bundled with the app.'))]);
 Widget _language(String name,String code)=>RadioListTile<String>(value:code,groupValue:lang,title:Text(name),activeColor:const Color(0xFFC6A15B),onChanged:(v)async{if(v==null)return;setState(()=>lang=v);await widget.prefs?.setString('language',v);});
}
