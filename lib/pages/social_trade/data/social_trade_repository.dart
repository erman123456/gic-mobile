import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/pages/common/provider/faq_provider.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/social_trade/data/social_trade_provider.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/activity_item_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/check_owned_master_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/create_master_trade_account_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/detail_filter_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/filter_list_option_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follow_bill_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follow_fee_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follow_master_data_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follower_list_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/following_list_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/history_following_list_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_account_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_history_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_list_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/open_order_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/open_trade_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/option_data_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/response_update_fee_detail_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/status_follow_entity.dart';

abstract class ISocialTradeRepository {
  Future<Either<String?, FilterListOptionEntity>> getFilterListOption();

  Future<Either<String?, List<FaqListEntity>>> getFaq();

  Future<Either<String?, PublicFileEntity>> getPublicFile();

  Future<Either<String?, MasterListEntity>> getMasterList({
    int page,
    String? search,
    int? gain,
    int? totalFollower,
  });

  Future<Either<String?, StatusFollowEntity>> getStatusFollow(String id);

  Future<Either<String?, StatusFollowEntity>> getUpdateFollowDetail(String id);

  Future<Either<String?, MasterDetailEntity>> getMasterDetail(String id);

  Future<Either<String?, List<MasterActivityItemEntity>>> getActivity({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
    int page = 1,
  });

  Future<Either<String?, ActivityItemEntity>> getActivityItem({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
  });

  Future<Either<String?, List<OpenTradeItemEntity>>> getOpenTrade({
    required String id,
    int? page,
    int? limit,
  });

  Future<Either<String?, List<OpenOrderItemEntity>>> getOpenOrder({
    required String id,
    int? page,
    int? limit,
  });

  Future<Either<String?, OptionDataEntity>> getOptionData();

  Future<Either<String?, List<ItemEntity>>> getFollowOption({
    required int serverId,
  });

  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getFollowTradeAccount();

  Future<Either<String?, void>> followMaster(FollowMasterDataEntity data);

  Future<Either<String?, void>> unfollowMaster({required int idMaster});

  Future<Either<String?, FollowFeeEntity>> getFollowFee(
    String id, {
    required String? followServerId,
  });

  Future<Either<String?, FollowBillEntity>> getFollowBill(
    String id, {
    String? followServerId,
    required String accountNumber,
  });

  Future<Either<String?, List<FollowingListEntity>>> getFollowingList();

  Future<Either<String?, List<HistoryFollowingListEntity>>>
      getHistoryFollowingList();

  Future<Either<String?, List<FollowerListEntity>>> getFollowerListAll();

  Future<Either<String?, List<FollowerListEntity>>> getFollowerList({
    required String idMaster,
  });

  Future<Either<String?, void>> updateFollowMethod({
    required int followMethodId,
    required int masterId,
    required String followType,
    required num lotPrice,
    required num lotSize,
    required num followMultiplayer,
  });

  Future<Either<String?, void>> updateMasterInfo({
    required String accountName,
    // required num followerCharge,
    required String description,
    required String image,
    required String masterId,
    required String password,
    required String recommendedFollowMethod,
    required int recommendedFollowingOption,
    required int recommendedEquity,
  });

  Future<Either<String?, void>> updateMasterFee({
    required String masterId,
    required String followerCharge,
    required int followFeeTypeId,
    double? profitSharingPercentage,
  });

  Future<Either<String?, CheckOwnedMasterEntity>> checkOwnedMaster({
    required String idMaster,
  });

  Future<Either<String?, List<MasterAccountEntity>>> getAccountsManageMaster();

  Future registerManageMaster({
    required int platFormId,
    required int serverId,
    required String accountName,
    required int accountNumber,
    required String accountPassword,
    required String description,
    required String followerCharge,
    required String image,
    required int followFeeTypeId,
    double? profitSharingPercentage,
  });

  Future registerManageMasterV2({
    required int platFormId,
    required int serverId,
    required String accountName,
    required int accountNumber,
    required String accountPassword,
    required String description,
    required String followerCharge,
    required String image,
    required int followFeeTypeId,
    required String recommendedFollowMethod,
    required int recommendedFollowingOption,
    required int recommendedEquity,
    double? profitSharingPercentage,
  });

  Future<Either<String?, void>> deleteMaster({
    required String idMaster,
    required String reason,
  });

  Future<Either<String?, InfoGuideEntity>> getInfoDelete();

  Future<Either<String?, InfoGuideEntity>> getInfoCreateProfitSharing();

  Future<Either<String?, InfoGuideEntity>> getInfoCreateMonthly();

  Future<Either<String?, InfoGuideEntity>> getInfoFollow();

  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getCreateMasterTradeAccount();

  Future<Either<String?, ResponseUpdateFeeDetailEntity>>
      getResponseUpdateFeeDetail({required String id});

  Future<Either<String?, void>> approveUpdateFee({required String id});

  Future<Either<String?, void>> rejectUpdateFee({required String id});

  Future<Either<String?, List<DetailFilterEntity>>> getDetailFilter();
}

class SocialTradeRepository implements ISocialTradeRepository {
  final ISocialTradeProvider provider;
  final IFAQProvider faqProvider;
  final IPublicFileProvider publicFileProvider;
  final IInfoGuideProvider infoGuideProvider;

  SocialTradeRepository(
    this.provider,
    this.faqProvider,
    this.publicFileProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, FilterListOptionEntity>> getFilterListOption() {
    return provider.getFilterListOption();
  }

  @override
  Future<Either<String?, List<FaqListEntity>>> getFaq() {
    return faqProvider.getFaq(slugName: 'social-trade-trades');
  }

  @override
  Future<Either<String?, MasterListEntity>> getMasterList({
    int page = 1,
    String? search,
    int? gain,
    int? totalFollower,
  }) async {
    return provider.getMasterList(
      page: page,
      search: search,
      gain: gain,
      totalFollower: totalFollower,
    );
  }

  @override
  Future<Either<String?, StatusFollowEntity>> getStatusFollow(
      String masterId) async {
    return provider.getStatusFollow(masterId);
  }

  @override
  Future<Either<String?, StatusFollowEntity>> getUpdateFollowDetail(
      String id) async {
    return provider.getUpdateFollowDetail(id);
  }

  @override
  Future<Either<String?, MasterDetailEntity>> getMasterDetail(String id) async {
    return provider.getDetail(id);
  }

  @override
  Future<Either<String?, List<MasterActivityItemEntity>>> getActivity({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
    int page = 1,
  }) async {
    return provider.getActivity(
      id: id,
      dateFilter: dateFilter,
      page: page,
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<Either<String?, ActivityItemEntity>> getActivityItem({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
  }) async {
    return provider.getActivityItem(
      id: id,
      dateFilter: dateFilter,
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<Either<String?, List<OpenTradeItemEntity>>> getOpenTrade(
      {required String id, int? page = 1, int? limit = 10}) async {
    return provider.getOpenTrade(id: id, page: page, limit: limit);
  }

  @override
  Future<Either<String?, List<OpenOrderItemEntity>>> getOpenOrder({
    required String id,
    int? page = 1,
    int? limit = 10,
  }) async {
    return provider.getOpenOrder(id: id, page: page, limit: limit);
  }

  @override
  Future<Either<String?, OptionDataEntity>> getOptionData() async {
    return provider.getOptionData();
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getFollowOption({
    required int serverId,
  }) async {
    return provider.getFollowOption(serverId: serverId);
  }

  @override
  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getFollowTradeAccount() async {
    return provider.getFollowTradeAccount();
  }

  @override
  Future<Either<String?, void>> followMaster(
      FollowMasterDataEntity data) async {
    return provider.followMaster(data);
  }

  @override
  Future<Either<String?, void>> unfollowMaster({required int idMaster}) async {
    return provider.unfollowMaster(idMaster: idMaster);
  }

  @override
  Future<Either<String?, FollowFeeEntity>> getFollowFee(
    String id, {
    required String? followServerId,
  }) {
    return provider.getFollowFee(id, followServerId: followServerId);
  }

  @override
  Future<Either<String?, FollowBillEntity>> getFollowBill(
    String id, {
    String? followServerId,
    required String accountNumber,
  }) {
    return provider.getFollowBill(
      id,
      followServerId: followServerId,
      accountNumber: accountNumber,
    );
  }

  @override
  Future<Either<String?, List<FollowingListEntity>>> getFollowingList() async {
    return provider.getFollowingList();
  }

  @override
  Future<Either<String?, List<HistoryFollowingListEntity>>>
      getHistoryFollowingList() async {
    return provider.getHistoryFollowingList();
  }

  @override
  Future<Either<String?, List<FollowerListEntity>>> getFollowerListAll() async {
    return provider.getFollowerListAll();
  }

  @override
  Future<Either<String?, List<FollowerListEntity>>> getFollowerList({
    required String idMaster,
  }) {
    return provider.getFollowerList(idMaster: idMaster);
  }

  @override
  Future<Either<String?, void>> updateFollowMethod({
    required int followMethodId,
    required int masterId,
    required String followType,
    required num lotPrice,
    required num lotSize,
    required num followMultiplayer,
  }) async {
    return provider.updateFollowMethod(
      followMethodId: followMethodId,
      masterId: masterId,
      followType: followType,
      lotPrice: lotPrice,
      lotSize: lotSize,
      followMultiplayer: followMultiplayer,
    );
  }

  @override
  Future<Either<String?, void>> updateMasterInfo({
    required String accountName,
    required String description,
    required String image,
    required String masterId,
    required String password,
    required String recommendedFollowMethod,
    required int recommendedFollowingOption,
    required int recommendedEquity,
  }) async {
    return provider.updateMasterInfo(
      accountName: accountName,
      // followerCharge: followerCharge,
      description: description,
      image: image,
      masterId: masterId,
      password: password,
      recommendedEquity: recommendedEquity,
      recommendedFollowingOption: recommendedFollowingOption,
      recommendedFollowMethod: recommendedFollowMethod,
    );
  }

  @override
  Future<Either<String?, void>> updateMasterFee({
    required String masterId,
    required String followerCharge,
    required int followFeeTypeId,
    double? profitSharingPercentage,
  }) {
    return provider.updateMasterFee(
      masterId: masterId,
      followerCharge: followerCharge,
      followFeeTypeId: followFeeTypeId,
      profitSharingPercentage: profitSharingPercentage,
    );
  }

  @override
  Future<Either<String?, CheckOwnedMasterEntity>> checkOwnedMaster({
    required String idMaster,
  }) {
    return provider.checkOwnedMaster(idMaster: idMaster);
  }

  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() {
    return publicFileProvider.getPublicFile();
  }

  @override
  Future<Either<String?, List<MasterAccountEntity>>> getAccountsManageMaster() {
    return provider.getAccountsManageMaster();
  }

  @override
  Future registerManageMaster({
    required int platFormId,
    required int serverId,
    required String accountName,
    required int accountNumber,
    required String accountPassword,
    required String description,
    required String followerCharge,
    required String image,
    required int followFeeTypeId,
    double? profitSharingPercentage,
  }) async {
    return provider.registerManageMaster(
      platFormId: platFormId,
      serverId: serverId,
      accountName: accountName,
      accountNumber: accountNumber,
      accountPassword: accountPassword,
      description: description,
      followerCharge: followerCharge,
      image: image,
      followFeeTypeId: followFeeTypeId,
      profitSharingPercentage: profitSharingPercentage,
    );
  }

  @override
  Future registerManageMasterV2({
    required int platFormId,
    required int serverId,
    required String accountName,
    required int accountNumber,
    required String accountPassword,
    required String description,
    required String followerCharge,
    required String image,
    required int followFeeTypeId,
    required String recommendedFollowMethod,
    required int recommendedFollowingOption,
    required int recommendedEquity,
    double? profitSharingPercentage,
  }) async {
    return provider.registerManageMasterV2(
      platFormId: platFormId,
      serverId: serverId,
      accountName: accountName,
      accountNumber: accountNumber,
      accountPassword: accountPassword,
      description: description,
      followerCharge: followerCharge,
      image: image,
      followFeeTypeId: followFeeTypeId,
      profitSharingPercentage: profitSharingPercentage,
      recommendedFollowMethod: recommendedFollowMethod,
      recommendedFollowingOption: recommendedFollowingOption,
      recommendedEquity: recommendedEquity,
    );
  }

  @override
  Future<Either<String?, void>> deleteMaster({
    required String idMaster,
    required String reason,
  }) {
    return provider.deleteMaster(
      idMaster: idMaster,
      reason: reason,
    );
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoDelete() {
    return infoGuideProvider.getGuideInfo(slugName: 'info-delete-social-maser');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoCreateProfitSharing() {
    return infoGuideProvider.getGuideInfo(slugName: 'sm-create-profitsharing');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoCreateMonthly() {
    return infoGuideProvider.getGuideInfo(slugName: 'sm-create-monthly');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoFollow() {
    return infoGuideProvider.getGuideInfo(slugName: 'sm-info-follow');
  }

  @override
  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getCreateMasterTradeAccount() {
    return provider.getCreateMasterTradeAccount();
  }

  @override
  Future<Either<String?, ResponseUpdateFeeDetailEntity>>
      getResponseUpdateFeeDetail({required String id}) {
    return provider.getResponseUpdateFeeDetail(id: id);
  }

  @override
  Future<Either<String?, void>> approveUpdateFee({required String id}) {
    return provider.sendResponseUpdateFee(id: id, responseId: 2);
  }

  @override
  Future<Either<String?, void>> rejectUpdateFee({required String id}) {
    return provider.sendResponseUpdateFee(id: id, responseId: 3);
  }

  @override
  Future<Either<String?, List<DetailFilterEntity>>> getDetailFilter() {
    return provider.getDetailFilter();
  }
}
