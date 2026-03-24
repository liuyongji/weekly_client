
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../user/user_page.dart';
import 'main_logic.dart';
import 'main_state.dart';
import '../index/index_page.dart';
import '../tools/tools_page.dart';
import '../airelated/airelated_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>  with SingleTickerProviderStateMixin {
  final logic = Get.find<MainLogic>();
  final MainState state = Get.find<MainLogic>().state;
  late PageController _pageConIntloller;
  late TabController _tabController;
  List<Widget> pages = [const IndexPage(), const ToolsPage(), const AiRelatedPage(), UserPage()];
  double barHeight=60.h;

  @override
  void initState() {
    super.initState();
    _pageConIntloller = PageController();
    _tabController = TabController(length: pages.length, vsync: this);
    logic.init();
    logic.login();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
          controller: _pageConIntloller,
          onPageChanged: (index) {
            state.selectedIndex.value = index;
            // 同步更新底部导航栏
            _tabController.animateTo(index);
          },
          children: pages, //这个就类似于 viewpager
        ),
       bottomNavigationBar:
            ConvexAppBar(
              color: Colors.black,
              activeColor: Colors.black,
              backgroundColor: Colors.white,
              style: TabStyle.react,
              controller:_tabController,
              items: [
                TabItem(icon: Image(image: AssetImage("assets/navigaten/tab1_unselect.png")),activeIcon: Image(image: AssetImage("assets/navigaten/tab1.png")), title: ''),
                TabItem(icon: Image(image: AssetImage("assets/navigaten/tab2_unselect.png")),activeIcon: Image(image: AssetImage("assets/navigaten/tab2.png")), title: ''),
                // TabItem(icon: Image(image: AssetImage("assets/images/camera.png")), title: ''),
                TabItem(icon: Image(image: AssetImage("assets/navigaten/tab3_unselect.png")),activeIcon: Image(image: AssetImage("assets/navigaten/tab3.png")), title: ''),
                TabItem(icon: Image(image: AssetImage("assets/navigaten/tab4_unselect.png")),activeIcon: Image(image: AssetImage("assets/navigaten/tab4.png")), title: ''),
              ],

              onTap: (index){

                _pageConIntloller.jumpToPage(index);
              },
            ) 

      // bottomNavigationBar:Obx( ()=>
      //     BottomNavigationBar(
      //       showSelectedLabels:false,
      //       showUnselectedLabels:false,
      //       items: [
      //         BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab1_unselect.png"),width: 50,),activeIcon: Image(image: AssetImage("assets/navigaten/tab1.png"),width: 50,), label: ""),
      //         BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab2_unselect.png"),width: 50,),activeIcon: Image(image: AssetImage("assets/navigaten/tab2.png"),width: 50,), label: ""),
      //         BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab3_unselect.png"),width: 50,),activeIcon: Image(image: AssetImage("assets/navigaten/tab3.png"),width: 50,), label: ""),
      //         BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab4_unselect.png"),width: 50,),activeIcon: Image(image: AssetImage("assets/navigaten/tab4.png"),width: 50,), label: ""),
      //         // BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab1_unselect.png"),height: barHeight,fit: BoxFit.fitHeight,),activeIcon: Image(image: AssetImage("assets/navigaten/tab1.png"),height: barHeight,fit: BoxFit.fitHeight,), label: ""),
      //         // BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab2_unselect.png"),height: barHeight,fit: BoxFit.fitHeight,),activeIcon: Image(image: AssetImage("assets/navigaten/tab2.png"),height: barHeight,fit: BoxFit.fitHeight,), label: ""),
      //         // BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab3_unselect.png"),height: barHeight,fit: BoxFit.fitHeight,),activeIcon: Image(image: AssetImage("assets/navigaten/tab3.png"),height: barHeight,fit: BoxFit.fitHeight,), label: ""),
      //         // BottomNavigationBarItem(icon: Image(image: AssetImage("assets/navigaten/tab4_unselect.png"),height: barHeight,fit: BoxFit.fitHeight,),activeIcon: Image(image: AssetImage("assets/navigaten/tab4.png"),height: barHeight,fit: BoxFit.fitHeight,), label: ""),
      //       ],
      //       currentIndex: state.selectedIndex.value,
      //       fixedColor: Colors.transparent,
      //       type: BottomNavigationBarType.fixed,
      //       onTap: _onItemTapped,
      //     ),
      // ),
    );
  }

  @override
  void dispose() {
    _pageConIntloller.dispose();
    _tabController.dispose();
    // Get.delete<MainLogic>();
    super.dispose();
  }




}
