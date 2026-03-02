import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/pin/data/pin_provider.dart';
import 'package:gic_mobile/pages/pin/domain/entity/pin_correct_entity.dart';
import 'package:gic_mobile/pages/pin/domain/entity/pin_status_entity.dart';

abstract class IPinRepository {
  Future<Either<String?, PinStatusEntity>> getPinStatus();

  Future<Either<String?, void>> setPin(String pin);

  Future<Either<String?, void>> switchPinStatus();

  Future<Either<String?, PinCorrectEntity>> verifyPin(String pin);
}

class PinRepository implements IPinRepository {
  final IPinProvider pinProvider;

  PinRepository(
    this.pinProvider,
  );

  @override
  Future<Either<String?, PinStatusEntity>> getPinStatus() async {
    return pinProvider.getStatus();
  }

  @override
  Future<Either<String?, void>> setPin(String pin) async {
    return pinProvider.setPin(pin);
  }

  @override
  Future<Either<String?, void>> switchPinStatus() async {
    return pinProvider.switchStatus();
  }

  @override
  Future<Either<String?, PinCorrectEntity>> verifyPin(String pin) async {
    return pinProvider.verify(pin);
  }
}
