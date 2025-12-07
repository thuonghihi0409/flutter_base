class CaptchaModel {
  final String captchaCode; // Base64 image data
  final String captchaId;

  const CaptchaModel({required this.captchaCode, required this.captchaId});

  factory CaptchaModel.fromJson(Map<String, dynamic> json) {
    return CaptchaModel(
      captchaCode: json['captchaCode'] ?? '',
      captchaId: json['captchaId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'captchaCode': captchaCode, 'captchaId': captchaId};
  }
}
