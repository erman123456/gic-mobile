import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/pages/common/provider/faq_provider.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/common/provider/public_file_provider.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_provider.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/get_accounts_list_entity.dart';
import 'package:gic_mobile/pages/signal/data/provider/post_provider.dart';
import 'package:gic_mobile/pages/signal/data/provider/signal_provider.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_notification_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_provider_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/followed_provider_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_comment_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_signal_filter_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/signal_pair_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/subscribe_fee_entity.dart';

import 'package:gic_mobile/pages/social_trade/data/social_trade_provider.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/create_master_trade_account_entity.dart';

abstract class ISignalRepository {
  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getFollowTradeAccount();

  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  });

  Future<Either<String?, List<GetAccountsListEntity>>> getAccounts();

  Future<Either<String?, List<ProviderDetailEntity>>> getProviderList({
    int? page,
    int? limit,
    String? providerName,
    int? accType,
    int? accuracy,
  });

  Future<Either<String?, List<ProviderDetailEntity>>> getMyProviderList({
    int? page,
    int? limit,
  });

  Future<Either<String?, ProviderDetailEntity>> getProviderDetail({
    required String idProvider,
  });

  Future<Either<String?, PostEntityItem>> getPost({
    required int id,
  });

  Future<Either<String?, List<PostCommentEntity>>> getComment({
    required int id,
    required int page,
    int? limit,
  });

  Future<Either<String?, List<PostEntityItem>>> getAllPost({
    int? page,
    int? limit,
  });

  Future<Either<String?, List<PostEntityItem>>> getPostByProvider({
    required String idProvider,
    int? page,
    int? limit,
  });

  Future<Either<String?, SubscribeFeeEntity>> getSubscribeFee({
    required String idProvider,
  });

  Future<Either<String?, void>> subscribeProvider({
    required String idProvider,
  });

  Future<Either<String?, void>> unsubscribeProvider({
    required String idProvider,
  });

  Future<Either<String?, void>> signalPostCreate({
    required int signalProviderId,
    required String signalTitle,
    required String signalBody,
    required int signalTypeId,
    required int signalPairId,
    required num signalOpenPosition,
    required num signalTakeProfit,
    required num signalStopLoss,
    required String signalImageThumbnail,
  });

  Future<Either<String?, void>> signalPostUpdate({
    required String id,
    required int signalProviderId,
    required String signalTitle,
    required String signalBody,
    required int signalTypeId,
    required int signalPairId,
    required num signalOpenPosition,
    required num signalTakeProfit,
    required num signalStopLoss,
    required String signalImageThumbnail,
  });

  Future<Either<String?, List<ItemEntity>>> getSignalProviderType();

  Future<Either<String?, List<ItemEntity>>> getSignalType();

  Future<Either<String?, List<SignalPairEntity>>> getSignalPair();

  Future<Either<String?, ProviderDetailEntity>> sendProviderRegister({
    required String name,
    required String description,
    required String displayImage,
    required String subscriberCharge,
    required int signalProviderTypeId,
  });

  Future<Either<String?, void>> sendProviderUpdateFee({
    required String providerId,
    required String? subscriberCharge,
    required int signalProviderTypeId,
  });

  Future<Either<String?, void>> sendProviderUpdateProfile({
    required String providerId,
    required String name,
    required String description,
    required String displayImage,
  });

  Future<Either<String?, void>> sendProviderDelete({
    required String providerId,
    required String reason,
  });

  Future<Either<String?, List<FollowedProviderEntity>>> getFollowedProvider({
    int? page,
    int? limit,
    String? providerName,
  });

  Future<Either<String?, List<FollowedProviderEntity>>> getSubscriberListById({
    required String idProvider,
    int? page,
    int? limit,
    String? subscriberName,
  });

  Future<Either<String?, InfoGuideEntity>> getInfoGuide(
      {required String slugName});

  Future<Either<String?, PublicFileEntity>> getPublicFile();

  Future<Either<String?, void>> sendExecuteSignal({
    required String signalPostId,
    required int signalTypeId,
    required int signalPairId,
    required int accountNumber,
    required double openPosition,
    required double closePrice,
    required double stopLoss,
    required double volume,
  });

  Future<Either<String?, void>> likeToggle({
    required String postId,
  });

  Future<Either<String?, void>> commentPost({
    required String postId,
    required String comment,
  });

  Future<Either<String?, void>> commentDelete({
    required String commentId,
  });

  Future<Either<String?, void>> sharedPost({
    required String postId,
    required String shareTo,
  });

  Future<Either<String?, ChangeFeeNotificationEntity>>
      getChangeFeeNotification({
    required String postId,
  });

  Future<Either<String?, ChangeFeeProviderEntity>> getChangeFeeProvider({
    required String providerId,
  });

  Future<Either<String?, void>> approveUpdateFee({required String providerId});

  Future<Either<String?, void>> rejectUpdateFee({required String providerId});

  Future<Either<String?, ProviderSignalFilterEntity>> getProviderSignalFilter();

  Future<Either<String?, List<ProviderDetailEntity>>>
      getProviderListWithFilter({
    int? page,
    int? limit,
    String? providerName,
    int? accType,
    int? priceFilter,
    String? orderFilter,
  });
}

class SignalRepository implements ISignalRepository {
  final ISignalProvider provider;
  final IGicTradeProvider gicTradeProvider;
  final IFAQProvider faq;
  final IPostProvider postProvider;
  final IInfoGuideProvider infoGuideProvider;
  final IPublicFileProvider publicFileProvider;
  final ISocialTradeProvider signalProvider;

  SignalRepository(
    this.provider,
    this.gicTradeProvider,
    this.faq,
    this.postProvider,
    this.infoGuideProvider,
    this.publicFileProvider,
    this.signalProvider,
  );

  @override
  Future<Either<String?, List<GetAccountsListEntity>>> getAccounts() {
    return gicTradeProvider.getAccounts();
  }

  @override
  Future<Either<String?, List<ProviderDetailEntity>>> getProviderList({
    int? page = 1,
    int? limit = 10,
    String? providerName,
    int? accType,
    int? accuracy,
  }) async {
    return provider.getProviderList(
      page: page,
      limit: limit,
      providerName: providerName,
      accType: accType,
      accuracy: accuracy,
    );
  }

  @override
  Future<Either<String?, List<ProviderDetailEntity>>> getMyProviderList({
    int? page = 1,
    int? limit = 10,
  }) async {
    return provider.getMyProviderList(page: page, limit: limit);
  }

  @override
  Future<Either<String?, ProviderDetailEntity>> getProviderDetail({
    required String idProvider,
  }) {
    return provider.getProviderDetail(idProvider: idProvider);
  }

  @override
  Future<Either<String?, List<PostEntityItem>>> getAllPost({
    int? page,
    int? limit,
  }) {
    return postProvider.getAllPost(page: page, limit: limit);
  }

  @override
  Future<Either<String?, List<PostEntityItem>>> getPostByProvider({
    required String idProvider,
    int? page,
    int? limit,
  }) {
    return postProvider.getPostByProvider(
      idProvider: idProvider,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, PostEntityItem>> getPost({
    required int id,
  }) {
    return postProvider.getPost(id: id);
  }

  @override
  Future<Either<String?, List<PostCommentEntity>>> getComment({
    required int id,
    required int page,
    int? limit,
  }) {
    return postProvider.getComment(
      id: id,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Either<String?, SubscribeFeeEntity>> getSubscribeFee({
    required String idProvider,
  }) {
    return provider.getSubscribeFee(idProvider: idProvider);
  }

  @override
  Future<Either<String?, void>> subscribeProvider({
    required String idProvider,
  }) {
    return provider.sendSubscribeProvider(idProvider: idProvider);
  }

  @override
  Future<Either<String?, void>> unsubscribeProvider({
    required String idProvider,
  }) {
    return provider.sendUnsubscribeProvider(idProvider: idProvider);
  }

  @override
  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  }) {
    return faq.getFaq(slugName: slugName);
  }

  @override
  Future<Either<String?, void>> signalPostCreate({
    required int signalProviderId,
    required String signalTitle,
    required String signalBody,
    required int signalTypeId,
    required int signalPairId,
    required num signalOpenPosition,
    required num signalTakeProfit,
    required num signalStopLoss,
    required String signalImageThumbnail,
  }) {
    return postProvider.signalPostCreate(
        signalProviderId: signalProviderId,
        signalTitle: signalTitle,
        signalBody: signalBody,
        signalTypeId: signalTypeId,
        signalPairId: signalPairId,
        signalOpenPosition: signalOpenPosition,
        signalTakeProfit: signalTakeProfit,
        signalStopLoss: signalStopLoss,
        signalImageThumbnail: signalImageThumbnail);
  }

  @override
  Future<Either<String?, void>> signalPostUpdate({
    required String id,
    required int signalProviderId,
    required String signalTitle,
    required String signalBody,
    required int signalTypeId,
    required int signalPairId,
    required num signalOpenPosition,
    required num signalTakeProfit,
    required num signalStopLoss,
    required String signalImageThumbnail,
  }) {
    return postProvider.signalPostUpdate(
        id: id,
        signalProviderId: signalProviderId,
        signalTitle: signalTitle,
        signalBody: signalBody,
        signalTypeId: signalTypeId,
        signalPairId: signalPairId,
        signalOpenPosition: signalOpenPosition,
        signalTakeProfit: signalTakeProfit,
        signalStopLoss: signalStopLoss,
        signalImageThumbnail: signalImageThumbnail);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getSignalProviderType() {
    return provider.getSignalProviderType();
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getSignalType() {
    return provider.getSignalType();
  }

  @override
  Future<Either<String?, List<SignalPairEntity>>> getSignalPair() {
    return provider.getSignalPair();
  }

  @override
  Future<Either<String?, ProviderDetailEntity>> sendProviderRegister({
    required String name,
    required String description,
    required String displayImage,
    required String subscriberCharge,
    required int signalProviderTypeId,
  }) {
    return provider.sendProviderRegister(
        name: name,
        description: description,
        displayImage: displayImage,
        subscriberCharge: subscriberCharge,
        signalProviderTypeId: signalProviderTypeId);
  }

  @override
  Future<Either<String?, void>> sendProviderUpdateFee({
    required String providerId,
    required String? subscriberCharge,
    required int signalProviderTypeId,
  }) {
    return provider.sendProviderUpdateFee(
        providerId: providerId,
        subscriberCharge: subscriberCharge,
        signalProviderTypeId: signalProviderTypeId);
  }

  @override
  Future<Either<String?, void>> sendProviderUpdateProfile({
    required String providerId,
    required String name,
    required String description,
    required String displayImage,
  }) {
    return provider.sendProviderUpdateProfile(
        providerId: providerId,
        name: name,
        description: description,
        displayImage: displayImage);
  }

  @override
  Future<Either<String?, void>> sendProviderDelete({
    required String providerId,
    required String reason,
  }) {
    return provider.sendProviderDelete(providerId: providerId, reason: reason);
  }

  @override
  Future<Either<String?, List<FollowedProviderEntity>>> getFollowedProvider({
    int? page,
    int? limit,
    String? providerName,
  }) {
    return provider.getFollowedProvider(
      page: page,
      limit: limit,
      providerName: providerName,
    );
  }

  @override
  Future<Either<String?, List<FollowedProviderEntity>>> getSubscriberListById({
    required String idProvider,
    int? page,
    int? limit,
    String? subscriberName,
  }) {
    return provider.getSubscriberListById(
      page: page,
      limit: limit,
      subscriberName: subscriberName,
      idProvider: idProvider,
    );
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoGuide(
      {required String slugName}) {
    return infoGuideProvider.getGuideInfo(
      slugName: slugName,
    );
  }

  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() async {
    return publicFileProvider.getPublicFile();
  }

  @override
  Future<Either<String?, void>> sendExecuteSignal({
    required String signalPostId,
    required int signalTypeId,
    required int signalPairId,
    required int accountNumber,
    required double openPosition,
    required double closePrice,
    required double stopLoss,
    required double volume,
  }) {
    return provider.sendExecuteSignal(
      signalPostId: signalPostId,
      signalTypeId: signalTypeId,
      signalPairId: signalPairId,
      accountNumber: accountNumber,
      openPosition: openPosition,
      closePrice: closePrice,
      stopLoss: stopLoss,
      volume: volume,
    );
  }

  @override
  Future<Either<String?, void>> likeToggle({
    required String postId,
  }) {
    return postProvider.likeToggle(postId: postId);
  }

  @override
  Future<Either<String?, void>> commentPost({
    required String postId,
    required String comment,
  }) {
    return postProvider.commentPost(postId: postId, comment: comment);
  }

  @override
  Future<Either<String?, void>> commentDelete({
    required String commentId,
  }) {
    return postProvider.commentDelete(commentId: commentId);
  }

  @override
  Future<Either<String?, void>> sharedPost({
    required String postId,
    required String shareTo,
  }) {
    return postProvider.sharedPost(postId: postId, shareTo: shareTo);
  }

  @override
  Future<Either<String?, List<CreateMasterTradeAccountEntity>>>
      getFollowTradeAccount() async {
    return signalProvider.getFollowTradeAccount();
  }

  @override
  Future<Either<String?, ChangeFeeNotificationEntity>>
      getChangeFeeNotification({
    required String postId,
  }) {
    return provider.getChangeFeeNotification(postId: postId);
  }

  @override
  Future<Either<String?, ChangeFeeProviderEntity>> getChangeFeeProvider({
    required String providerId,
  }) {
    return provider.getChangeFeeProvider(providerId: providerId);
  }

  @override
  Future<Either<String?, void>> approveUpdateFee({required String providerId}) {
    return provider.sendChangeFeeNotification(
        providerId: providerId, typeId: 2);
  }

  @override
  Future<Either<String?, void>> rejectUpdateFee({required String providerId}) {
    return provider.sendChangeFeeNotification(
        providerId: providerId, typeId: 3);
  }

  @override
  Future<Either<String?, ProviderSignalFilterEntity>>
      getProviderSignalFilter() {
    return provider.getProviderSignalFilter();
  }

  @override
  Future<Either<String?, List<ProviderDetailEntity>>>
      getProviderListWithFilter({
    int? page = 1,
    int? limit = 10,
    String? providerName,
    int? accType,
    int? priceFilter,
    String? orderFilter,
  }) {
    return provider.getProviderListWithFilter(
      page: page,
      limit: limit,
      providerName: providerName,
      accType: accType,
      priceFilter: priceFilter,
      orderFilter: orderFilter,
    );
  }
}
