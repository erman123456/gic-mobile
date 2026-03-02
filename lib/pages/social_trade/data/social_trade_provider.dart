import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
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
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum SocialTradeEndpoint {
  getFilterListOption,
  getMasterList,
  getStatusFollow,
  getUpdateFollowDetail,
  getDetail,
  getActivity,
  getActivityItem,
  getOpenTrade,
  getOpenOrder,
  getOptionData,
  getFollowTradeAccount,
  getFollowOption,
  checkFollowStatus,
  followMaster,
  unfollowMaster,
  getFollowFee,
  getFollowBill,
  getFollowingList,
  getHistoryFollowingList,
  getFollowerListAll,
  getFollowerList,
  updateFollowMethod,
  updateMasterInfo,
  updateMasterFee,
  checkOwnedMaster,
  getAccountsManageMaster,
  registerManageMaster,
  registerManageMasterV2,
  deleteMaster,
  getCreateMasterTradeAccount,
  getResponseUpdateFeeDetail,
  responseUpdateFee,
  getDetailFilter
}

class SocialTradeRoute implements ApiRouteConfigurable {
  final SocialTradeEndpoint endpoint;
  final String params;

  SocialTradeRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case SocialTradeEndpoint.getFilterListOption:
        return RequestOptions(
          path: '/social-trade/masters/filter-list-options',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getMasterList:
        return RequestOptions(
          path: '/social-trade/masters',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getStatusFollow:
        return RequestOptions(
          path: '/user/social-trade/check-status-follow/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getUpdateFollowDetail:
        return RequestOptions(
          path: '/user/social-trade/update-follow-detail/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getDetail:
        return RequestOptions(
          path: '/social-trade/masters/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getActivity:
        return RequestOptions(
          path: '/social-trade/masters/$params/histories',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getActivityItem:
        return RequestOptions(
          path: '/social-trade/masters/$params/activity-detail',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getOpenTrade:
        return RequestOptions(
          path: '/social-trade/masters/$params/open-trades',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getOpenOrder:
        return RequestOptions(
          path: '/social-trade/masters/$params/open-orders',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getOptionData:
        return RequestOptions(
          path: '/user/social-trade/option-data',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getFollowOption:
        return RequestOptions(
          path: '/user/social-trade/follow-option',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getFollowTradeAccount:
        return RequestOptions(
          path: '/user/social-trade/follower/live-trade-accounts',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.checkFollowStatus:
        return RequestOptions(
          path: '/user/social-trade/check-status-follow/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.followMaster:
        return RequestOptions(
          path: '/user/social-trade/follower/follow-master',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.unfollowMaster:
        return RequestOptions(
          path: '/user/social-trade/follower/unfollow-master',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.getFollowFee:
        return RequestOptions(
          path: '/user/social-trade/follower/follow-fee/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getFollowBill:
        return RequestOptions(
          path: '/user/social-trade/follower/follow-bill/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getFollowingList:
        return RequestOptions(
          path: '/user/social-trade/follower/following-list',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getHistoryFollowingList:
        return RequestOptions(
          path: '/user/social-trade/follower/following-histories',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getFollowerListAll:
        return RequestOptions(
          path: '/user/social-trade/master/follower-list',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getFollowerList:
        return RequestOptions(
          path: '/user/social-trade/master/follower-list/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.updateFollowMethod:
        return RequestOptions(
          path: '/user/social-trade/follower/update-follow-master',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.updateMasterInfo:
        return RequestOptions(
          path: '/user/social-trade/master/update-info/$params',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.updateMasterFee:
        return RequestOptions(
          path: '/user/social-trade/master/update-fee/$params',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.checkOwnedMaster:
        return RequestOptions(
          path: '/user/social-trade/check-owned-master-id/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getAccountsManageMaster:
        return RequestOptions(
          path: '/user/social-trade/my-accounts',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.registerManageMaster:
        return RequestOptions(
          path: '/user/social-trade/master/register',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.registerManageMasterV2:
        return RequestOptions(
          path: '/user/social-trade/master/register-v2',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.deleteMaster:
        return RequestOptions(
          path: '/user/social-trade/my-accounts/delete/$params',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.getCreateMasterTradeAccount:
        return RequestOptions(
          path: '/user/social-trade/master/live-trade-accounts',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.getResponseUpdateFeeDetail:
        return RequestOptions(
          path: '/user/social-trade/follower/change-fee-notification/$params',
          method: ApiMethod.get,
        );
      case SocialTradeEndpoint.responseUpdateFee:
        return RequestOptions(
          path: '/user/social-trade/follower/change-fee-notification/$params',
          method: ApiMethod.post,
        );
      case SocialTradeEndpoint.getDetailFilter:
        return RequestOptions(
          path: '/social-trade/masters/detail-filter',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class ISocialTradeProvider {
  Future<Either<String?, FilterListOptionEntity>> getFilterListOption();

  Future<Either<String?, MasterListEntity>> getMasterList({
    int page,
    int limit,
    String? search,
    int? gain,
    int? totalFollower,
  });

  Future<Either<String?, StatusFollowEntity>> getStatusFollow(String masterId);

  Future<Either<String?, StatusFollowEntity>> getUpdateFollowDetail(String id);

  Future<Either<String?, MasterDetailEntity>> getDetail(String id);

  Future<Either<String?, List<MasterActivityItemEntity>>> getActivity({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
    int page,
    int limit,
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
    String? followServerId,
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

  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getCreateMasterTradeAccount();

  Future<Either<String?, ResponseUpdateFeeDetailEntity>>
      getResponseUpdateFeeDetail({
    required String id,
  });

  Future<Either<String?, void>> sendResponseUpdateFee({
    required String id,
    required int responseId,
  });

  Future<Either<String?, List<DetailFilterEntity>>> getDetailFilter();
}

class SocialTradeProvider implements ISocialTradeProvider {
  final ApiClientService client;

  SocialTradeProvider(this.client);

  @override
  Future<Either<String?, FilterListOptionEntity>> getFilterListOption() async {
    final res = await client.request(
      route: SocialTradeRoute(SocialTradeEndpoint.getFilterListOption),
      decodeData: (data) => FilterListOptionEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MasterListEntity>> getMasterList({
    int page = 1,
    int limit = 10,
    String? search,
    int? gain,
    int? totalFollower,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      'search': search,
      'gain': gain,
      'total_follower': totalFollower,
    };

    final res = await client.request<MasterListEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getMasterList),
      decodeData: (data) => MasterListEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, StatusFollowEntity>> getStatusFollow(
      String masterId) async {
    final res = await client.request<StatusFollowEntity>(
      route: SocialTradeRoute(
        SocialTradeEndpoint.getStatusFollow,
        params: masterId,
      ),
      decodeData: (data) => StatusFollowEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, StatusFollowEntity>> getUpdateFollowDetail(
      String id) async {
    final res = await client.request<StatusFollowEntity>(
      route: SocialTradeRoute(
        SocialTradeEndpoint.getUpdateFollowDetail,
        params: id,
      ),
      decodeData: (data) => StatusFollowEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, MasterDetailEntity>> getDetail(String id) async {
    final res = await client.request<MasterDetailEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getDetail, params: id),
      decodeData: (data) => MasterDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<MasterActivityItemEntity>>> getActivity({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
    int page = 1,
    int limit = 10,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      'date_filter': dateFilter,
      'start_date': startDate,
      'end_date': endDate,
    };

    final res = await client.requestRecords<MasterActivityItemEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getActivity, params: id),
      decodeData: (data) => MasterActivityItemEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ActivityItemEntity>> getActivityItem({
    required String id,
    required int dateFilter,
    required String startDate,
    required String endDate,
  }) async {
    final queryParams = {
      'date_filter': dateFilter,
      'start_date': startDate,
      'end_date': endDate,
    };

    final res = await client.request<ActivityItemEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getActivityItem, params: id),
      decodeData: (data) => ActivityItemEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<OpenTradeItemEntity>>> getOpenTrade({
    required String id,
    int? page,
    int? limit,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<OpenTradeItemEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getOpenTrade, params: id),
      decodeData: (data) => OpenTradeItemEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<OpenOrderItemEntity>>> getOpenOrder({
    required String id,
    int? page,
    int? limit,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<OpenOrderItemEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getOpenOrder, params: id),
      decodeData: (data) => OpenOrderItemEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, OptionDataEntity>> getOptionData() async {
    final res = await client.request<OptionDataEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getOptionData),
      decodeData: (data) => OptionDataEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getFollowOption({
    required int serverId,
  }) async {
    final query = {
      'server_id': serverId,
    };

    final res = await client.requestList<ItemEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getFollowOption),
      decodeData: (data) => ItemEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getFollowTradeAccount() async {
    final res = await client.requestList<CreateMasterTradeAccountEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getFollowTradeAccount),
      decodeData: (data) => CreateMasterTradeAccountEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> followMaster(
      FollowMasterDataEntity data) async {
    final res = await client.requestIgnoreData<void>(
      route: SocialTradeRoute(SocialTradeEndpoint.followMaster),
      data: data.toJson(),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> unfollowMaster({required int idMaster}) async {
    final data = {
      "master_id": idMaster,
    };

    final res = await client.requestIgnoreData<void>(
      route: SocialTradeRoute(SocialTradeEndpoint.unfollowMaster),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, FollowFeeEntity>> getFollowFee(
    String id, {
    String? followServerId,
  }) async {
    final query = {
      'server_id': followServerId,
    };

    final res = await client.request<FollowFeeEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getFollowFee, params: id),
      decodeData: (data) => FollowFeeEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, FollowBillEntity>> getFollowBill(
    String id, {
    String? followServerId,
    required String accountNumber,
  }) async {
    final query = {
      'server_id': followServerId,
      'account_number': accountNumber,
    };

    final res = await client.request<FollowBillEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getFollowBill, params: id),
      decodeData: (data) => FollowBillEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<FollowingListEntity>>> getFollowingList() async {
    final res = await client.requestList<FollowingListEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getFollowingList),
      decodeData: (data) => FollowingListEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<HistoryFollowingListEntity>>>
      getHistoryFollowingList() async {
    final res = await client.requestList<HistoryFollowingListEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getHistoryFollowingList),
      decodeData: (data) => HistoryFollowingListEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<FollowerListEntity>>> getFollowerListAll() async {
    final res = await client.requestList<FollowerListEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getFollowerListAll),
      decodeData: (data) => FollowerListEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<FollowerListEntity>>> getFollowerList({
    required String idMaster,
  }) async {
    final res = await client.requestList<FollowerListEntity>(
      route: SocialTradeRoute(
        SocialTradeEndpoint.getFollowerList,
        params: idMaster,
      ),
      decodeData: (data) => FollowerListEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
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
    final form = {
      "follow_method_id": followMethodId,
      "master_id": masterId,
      "follow_type": followType,
      "lot_price": lotPrice,
      "lot_size": lotSize,
      "follow_multiplier": followMultiplayer,
    };

    final res = await client.requestIgnoreData(
      route: SocialTradeRoute(SocialTradeEndpoint.updateFollowMethod),
      data: form,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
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
  }) async {
    final profileImageCompress = (image != '')
        ? await Utils.multipartFileFromFilePath(image, isCompressed: true)
        : '';
    final formData = FormData.fromMap({
      "account_name": accountName,
      // "follower_charge": followerCharge,
      "description": description,
      "image": profileImageCompress,
      "password": password,
      'recommended_follow_method': recommendedFollowMethod,
      'recommended_following_option': recommendedFollowingOption,
      'recommended_equity': recommendedEquity
    });

    final res = await client.requestIgnoreData(
      route: SocialTradeRoute(SocialTradeEndpoint.updateMasterInfo,
          params: masterId),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> updateMasterFee({
    required String masterId,
    required String followerCharge,
    required int followFeeTypeId,
    double? profitSharingPercentage,
  }) async {
    final formData = FormData.fromMap({
      "follower_charge": followerCharge,
      "follow_fee_type_id": followFeeTypeId,
      "profit_sharing_percentage": profitSharingPercentage,
    });

    final res = await client.requestIgnoreData(
      route: SocialTradeRoute(
        SocialTradeEndpoint.updateMasterFee,
        params: masterId,
      ),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, CheckOwnedMasterEntity>> checkOwnedMaster(
      {required String idMaster}) async {
    final res = await client.request<CheckOwnedMasterEntity>(
      route: SocialTradeRoute(
        SocialTradeEndpoint.checkOwnedMaster,
        params: idMaster,
      ),
      decodeData: (data) => CheckOwnedMasterEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<MasterAccountEntity>>>
      getAccountsManageMaster() async {
    final res = await client.requestList<MasterAccountEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getAccountsManageMaster),
      decodeData: (data) => MasterAccountEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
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
    final profileImageCompress = (image != '')
        ? await Utils.multipartFileFromFilePath(image, isCompressed: true)
        : '';

    final data = {
      'platform_id': platFormId,
      'server_id': serverId,
      'account_name': accountName,
      'account_number': accountNumber,
      'account_password': accountPassword,
      'description': description,
      'follower_charge': followerCharge,
      'image': profileImageCompress,
      'follow_fee_type_id': followFeeTypeId,
      'profit_sharing_percentage': profitSharingPercentage,
    };

    final formData = FormData.fromMap(data);

    final res = await client.requestIgnoreData(
      route: SocialTradeRoute(SocialTradeEndpoint.registerManageMaster),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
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
    final profileImageCompress = (image != '')
        ? await Utils.multipartFileFromFilePath(image, isCompressed: true)
        : '';

    final data = {
      'platform_id': platFormId,
      'server_id': serverId,
      'account_name': accountName,
      'account_number': accountNumber,
      'account_password': accountPassword,
      'description': description,
      'follower_charge': followerCharge,
      'image': profileImageCompress,
      'follow_fee_type_id': followFeeTypeId,
      'profit_sharing_percentage': profitSharingPercentage,
      'recommended_follow_method': recommendedFollowMethod,
      'recommended_following_option': recommendedFollowingOption,
      'recommended_equity': recommendedEquity,
    };

    final formData = FormData.fromMap(data);

    final res = await client.requestIgnoreData(
      route: SocialTradeRoute(SocialTradeEndpoint.registerManageMasterV2),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> deleteMaster({
    required String idMaster,
    required String reason,
  }) async {
    final data = {
      'reason': reason,
    };

    final res = await client.requestIgnoreData(
      route: SocialTradeRoute(
        SocialTradeEndpoint.deleteMaster,
        params: idMaster,
      ),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getCreateMasterTradeAccount() async {
    final res = await client.requestList<CreateMasterTradeAccountEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getCreateMasterTradeAccount),
      decodeData: (data) => CreateMasterTradeAccountEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ResponseUpdateFeeDetailEntity>>
      getResponseUpdateFeeDetail({
    required String id,
  }) async {
    final res = await client.request<ResponseUpdateFeeDetailEntity>(
      route: SocialTradeRoute(SocialTradeEndpoint.getResponseUpdateFeeDetail,
          params: id),
      decodeData: (data) => ResponseUpdateFeeDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendResponseUpdateFee({
    required String id,
    required int responseId,
  }) async {
    final formData = {
      'type': responseId,
    };

    final res = await client.requestIgnoreData<ResponseUpdateFeeDetailEntity>(
      route: SocialTradeRoute(
        SocialTradeEndpoint.responseUpdateFee,
        params: id,
      ),
      data: formData,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<DetailFilterEntity>>> getDetailFilter() async {
    final res = await client.requestList<DetailFilterEntity>(
      route: SocialTradeRoute(
        SocialTradeEndpoint.getDetailFilter,
      ),
      decodeData: (data) => DetailFilterEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
