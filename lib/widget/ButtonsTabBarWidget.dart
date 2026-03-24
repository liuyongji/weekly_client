import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonsTabBarWidget extends StatefulWidget{
  final List<Widget> tabs;
  final Function onTap;
  final TabController? controller;
  double fontsize;
  double height;
  Color boderColor;
  ButtonsTabBarWidget(this.tabs,this.onTap,{this.controller,this.fontsize=28.0,this.height=70,this.boderColor=Colors.transparent});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return ButtonsTabBarWidgetState();
  }

}
class ButtonsTabBarWidgetState extends State<ButtonsTabBarWidget>  with AutomaticKeepAliveClientMixin,SingleTickerProviderStateMixin{
  @override
  bool get wantKeepAlive => true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return ButtonsTabBar(
      controller: widget.controller,
      decoration: BoxDecoration(
        color: Color(0xff333333),
      ),
      borderColor: widget.boderColor,
      borderWidth: 1,
      unselectedDecoration: BoxDecoration(
        color: Colors.transparent,
      ),
      contentCenter:true,
      height: widget.height.h,
      contentPadding:EdgeInsets.fromLTRB(10, 0, 10, 0).w,
      // width:150.w,
      onTap:(value){

        widget.onTap.call(value);
      },
      // Customize the appearance and behavior of the tab bar

      labelStyle: TextStyle(
        fontSize: widget.fontsize.sp,
        color: Colors.white,
        // fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: widget.fontsize.sp,
        color: Colors.grey,
        // fontWeight: FontWeight.bold,
      ),
      // Add your tabs here
      tabs: widget.tabs,
    );
  }

}