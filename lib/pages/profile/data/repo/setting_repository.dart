import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/currency_selected_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/currency_selection_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/language_selected_entity.dart';
import 'package:gic_mobile/pages/profile/data/provider/bank_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/currency_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/language_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/notification_status_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/password_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/language_selection_entity.dart';

abstract class ISettingRepository {
  Future changeLanguage({required String languageKey});

  Future<Either<String?, List<LanguageSelectionEntity>>> getListLanguage();

  Future<Either<String?, LanguageSelectedEntity>> getLanguageSelected();

  Future changeCurrency({required int currencyId});

  Future<Either<String?, List<CurrencySelectionEntity>>> getListCurrency();

  Future<Either<String?, CurrencySelectedEntity>> getCurrencySelected();

  Future<Either<String?, List<BankEntity>>> getBankSelection();

  Future<Either<String?, BankDataEntity>> getBankById(String id);

  Future<Either<String?, List<BankDataEntity>>> getBankList();

  Future deleteBank(String page);

  Future addBank({
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  });

  Future updateBank({
    required String id,
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  });

  Future changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<Either<String?, InfoGuideEntity>> getInfoBankKyc();

  Future<Either<String?, bool>> getNotificationStatus();

  Future<Either<String?, bool>> toggleNotificationStatus();
}

class SettingRepository implements ISettingRepository {
  final ILanguageProvider languageProvider;
  final ICurrencyProvider currencyProvider;
  final IBankProvider bankProvider;
  final IPasswordProvider passwordProvider;
  final IInfoGuideProvider infoGuideProvider;
  final INotificationStatusProvider notificationStatusProvider;

  SettingRepository(
    this.languageProvider,
    this.currencyProvider,
    this.bankProvider,
    this.passwordProvider,
    this.infoGuideProvider,
    this.notificationStatusProvider,
  );

  @override
  Future<Either<String?, List<BankEntity>>> getBankSelection() {
    return bankProvider.getBankSelection();
  }

  @override
  Future<Either<String?, List<BankDataEntity>>> getBankList() {
    return bankProvider.getBankList();
  }

  @override
  Future<Either<String?, BankDataEntity>> getBankById(String id) {
    return bankProvider.getBankById(id);
  }

  @override
  Future addBank({
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  }) {
    return bankProvider.addBank(
      bankId: bankId,
      accountNumber: accountNumber,
      accountName: accountName,
      bankCity: bankCity,
    );
  }

  @override
  Future updateBank({
    required String id,
    required int bankId,
    required String accountNumber,
    required String accountName,
    required String bankCity,
  }) {
    return bankProvider.updateBank(
      id: id,
      bankId: bankId,
      accountNumber: accountNumber,
      accountName: accountName,
      bankCity: bankCity,
    );
  }

  @override
  Future deleteBank(String id) {
    return bankProvider.deleteBank(id);
  }

  @override
  Future changeLanguage({required String languageKey}) {
    return languageProvider.changeLanguage(languageKey: languageKey);
  }

  @override
  Future<Either<String?, List<LanguageSelectionEntity>>> getListLanguage() {
    return languageProvider.getListLanguage();
  }

  @override
  Future<Either<String?, LanguageSelectedEntity>> getLanguageSelected() async {
    return languageProvider.getLanguageSelected();
  }

  @override
  Future changeCurrency({required int currencyId}) {
    return currencyProvider.changeCurrency(currencyId: currencyId);
  }

  @override
  Future<Either<String?, List<CurrencySelectionEntity>>> getListCurrency() {
    return currencyProvider.getListCurrency();
  }

  @override
  Future<Either<String?, CurrencySelectedEntity>> getCurrencySelected() async {
    return currencyProvider.getCurrencySelected();
  }

  @override
  Future changePassword({
    required String oldPassword,
    required String newPassword,
  }) {
    return passwordProvider.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoBankKyc() {
    return infoGuideProvider.getGuideInfo(slugName: 'bank-info-kyc');
  }

  @override
  Future<Either<String?, bool>> getNotificationStatus() {
    return notificationStatusProvider.getStatus();
  }

  @override
  Future<Either<String?, bool>> toggleNotificationStatus() {
    return notificationStatusProvider.switchNotificationStatus();
  }
}
