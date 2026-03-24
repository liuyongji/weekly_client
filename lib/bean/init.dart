import 'dart:convert';

import '../generated/json/base/json_field.dart';
import '../generated/json/init.g.dart';

@JsonSerializable()
class Init {
	@JSONField(name: 'show_pay')
	late int showPay = 0;
	@JSONField(name: 'show_subscribe')
	late int showSubscribe = 0;
	@JSONField(name: 'user_url')
	late String userUrl = '';
	@JSONField(name: 'renew_url')
	late String renewUrl = '';
	@JSONField(name: 'member_url')
	late String memberUrl = '';
	@JSONField(name: 'agreement_url')
	late String agreementUrl = '';
	@JSONField(name: 'feedback_url')
	late String feedbackUrl = '';
	@JSONField(name: 'customer_service')
	late String customerService = '';
	@JSONField(name: 'show_recommend_drama')
	late int showRecommendDrama = 0;

	@JSONField(name: 'banner_img')
	late List<String> bannerImg = [];

	Init();

	factory Init.fromJson(Map<String, dynamic> json) => $InitFromJson(json);

	Map<String, dynamic> toJson() => $InitToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}


