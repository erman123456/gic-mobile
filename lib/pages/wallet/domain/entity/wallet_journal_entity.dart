import 'package:json_annotation/json_annotation.dart';

part 'wallet_journal_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WalletJournalEntity {
  List<WalletJournalItem> records;

  WalletJournalEntity({
    required this.records,
  });

  factory WalletJournalEntity.fromJson(Map<String, dynamic> json) {
    return _$WalletJournalEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WalletJournalEntityToJson(this);
}

enum WalletTxType {
  @JsonValue(0)
  all,
  @JsonValue(1)
  withdraw,
  @JsonValue(2)
  deposit,
  @JsonValue(3)
  transfer,
  @JsonValue(4)
  fundTransfer,
  @JsonValue(5)
  exchange,
  @JsonValue(6)
  voucher,
  @JsonValue(7)
  socialTrade,
  @JsonValue(8)
  initialDeposit,
}

enum WalletTxStatus {
  @JsonValue(0)
  all,
  @JsonValue(1)
  pending,
  @JsonValue(2)
  done,
  @JsonValue(3)
  rejected,
}

enum AmountType {
  @JsonValue("balance_in")
  balanceIn,
  @JsonValue("balance_out")
  balanceOut,
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WalletJournalItem {
  final num id;
  final num memberId;
  final WalletTxType actTypeId;
  final num actTableId;
  final num amount;
  final AmountType amountType;
  final num? amountCurrency;
  final String? amountCurrencyIso;
  final num? depositPrice;
  final String? exchangeCurrencyFrom;
  final String? exchangeCurrencyTo;
  final num? exchangeAmount;
  final String? fundTransferFromAccount;
  final String? fundTransferToAccount;
  final String? cryptoTransferFromAddress;
  final String? cryptoTransferToAddress;
  final num? withdrawPrice;
  final String? voucherType;
  final String? socialTradeFollowerEmail;
  final String? socialTradeMasterName;
  final String? socialTradeType;
  final num status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String statusValue;
  final String action;

  WalletJournalItem({
    required this.id,
    required this.memberId,
    required this.actTypeId,
    required this.actTableId,
    required this.amount,
    required this.amountType,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.statusValue,
    required this.action,
    this.amountCurrency,
    this.amountCurrencyIso,
    this.depositPrice,
    this.exchangeCurrencyFrom,
    this.exchangeCurrencyTo,
    this.exchangeAmount,
    this.fundTransferFromAccount,
    this.fundTransferToAccount,
    this.cryptoTransferFromAddress,
    this.cryptoTransferToAddress,
    this.withdrawPrice,
    this.voucherType,
    this.socialTradeFollowerEmail,
    this.socialTradeMasterName,
    this.socialTradeType,
  });

  factory WalletJournalItem.fromJson(Map<String, dynamic> json) {
    return _$WalletJournalItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WalletJournalItemToJson(this);
}
