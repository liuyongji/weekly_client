
import '../../bean/init.dart';
import 'base/json_convert_content.dart';

Init $InitFromJson(Map<String, dynamic> json) {
  final Init init = Init();
  final int? showPay = jsonConvert.convert<int>(json['show_pay']);
  if (showPay != null) {
    init.showPay = showPay;
  }
  final int? showSubscribe = jsonConvert.convert<int>(json['show_subscribe']);
  if (showSubscribe != null) {
    init.showSubscribe = showSubscribe;
  }
  final String? userUrl = jsonConvert.convert<String>(json['user_url']);
  if (userUrl != null) {
    init.userUrl = userUrl;
  }
  final String? renewUrl = jsonConvert.convert<String>(json['renew_url']);
  if (renewUrl != null) {
    init.renewUrl = renewUrl;
  }
  final String? memberUrl = jsonConvert.convert<String>(json['member_url']);
  if (memberUrl != null) {
    init.memberUrl = memberUrl;
  }
  final String? agreementUrl = jsonConvert.convert<String>(
      json['agreement_url']);
  if (agreementUrl != null) {
    init.agreementUrl = agreementUrl;
  }
  final String? feedbackUrl = jsonConvert.convert<String>(json['feedback_url']);
  if (feedbackUrl != null) {
    init.feedbackUrl = feedbackUrl;
  }
  final String? customerService = jsonConvert.convert<String>(
      json['customer_service']);
  if (customerService != null) {
    init.customerService = customerService;
  }
  final int? showRecommendDrama = jsonConvert.convert<int>(
      json['show_recommend_drama']);
  if (showRecommendDrama != null) {
    init.showRecommendDrama = showRecommendDrama;
  }
  
  final List<String>? bannerImg = (json['banner_img'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<String>(e) as String).toList();
  if (bannerImg != null) {
    init.bannerImg = bannerImg;
  }
  return init;
}

Map<String, dynamic> $InitToJson(Init entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['show_pay'] = entity.showPay;
  data['show_subscribe'] = entity.showSubscribe;
  data['user_url'] = entity.userUrl;
  data['renew_url'] = entity.renewUrl;
  data['member_url'] = entity.memberUrl;
  data['agreement_url'] = entity.agreementUrl;
  data['feedback_url'] = entity.feedbackUrl;
  data['customer_service'] = entity.customerService;
  data['show_recommend_drama'] = entity.showRecommendDrama;
  
  data['banner_img'] = entity.bannerImg;
  return data;
}

extension InitExtension on Init {
  Init copyWith({
    int? showPay,
    int? showSubscribe,
    String? userUrl,
    String? renewUrl,
    String? memberUrl,
    String? agreementUrl,
    String? feedbackUrl,
    String? customerService,
    int? showRecommendDrama,
    
    List<String>? bannerImg,
  }) {
    return Init()
      ..showPay = showPay ?? this.showPay
      ..showSubscribe = showSubscribe ?? this.showSubscribe
      ..userUrl = userUrl ?? this.userUrl
      ..renewUrl = renewUrl ?? this.renewUrl
      ..memberUrl = memberUrl ?? this.memberUrl
      ..agreementUrl = agreementUrl ?? this.agreementUrl
      ..feedbackUrl = feedbackUrl ?? this.feedbackUrl
      ..customerService = customerService ?? this.customerService
      ..showRecommendDrama = showRecommendDrama ?? this.showRecommendDrama
     
      ..bannerImg = bannerImg ?? this.bannerImg;
  }
}

