///event事件源
///key可用于区分不同事件
///value用于事件传值
class EventTaskBean{
  EventTaskBean(this.key, this.value);

  int key;
  Object value;

  static const int paySuccess=1000;
  static const int drawSuccess=1001;
  static const int img2VideoSuccess=1002;
  static const int yjcpVideoSuccess=1003;
  static const int addCollectionSuccess=1004;

}


