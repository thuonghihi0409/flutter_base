import '../../domain/entities/two_fa_entity.dart';

class TwoFaModel {
  final String secret;
  final String qrImage;

  const TwoFaModel({required this.secret, required this.qrImage});

  factory TwoFaModel.fromJson(Map<String, dynamic> json) {
    return TwoFaModel(
      secret: json['secret'] as String,
      qrImage: json['qrImage'] as String,
    );
  }

  TwoFaEntity toEntity() {
    return TwoFaEntity(secret: secret, qrImage: qrImage);
  }
}
