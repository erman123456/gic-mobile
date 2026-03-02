import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/profile/data/provider/sosmed_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/sosmed_status_entity.dart';

abstract class ISosmedRepository {
  Future<Either<String?, SosmedStatusEntity>> getStatus();

  Future<Either<String?, void>> attach({
    required String accessToken,
    required int providerId,
  });

  Future<Either<String?, void>> detach({
    required String password,
    required int providerId,
  });
}

class SosmedRepository implements ISosmedRepository {
  final ISosmedProvider sosmedProvider;

  SosmedRepository(
    this.sosmedProvider,
  );

  @override
  Future<Either<String?, SosmedStatusEntity>> getStatus() async {
    return sosmedProvider.getStatus();
  }

  @override
  Future<Either<String?, void>> attach({
    required String accessToken,
    required int providerId,
  }) {
    return sosmedProvider.attach(
      accessToken: accessToken,
      providerId: providerId,
    );
  }

  @override
  Future<Either<String?, void>> detach({
    required String password,
    required int providerId,
  }) {
    return sosmedProvider.detach(password: password, providerId: providerId);
  }
}
