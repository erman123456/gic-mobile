import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_comment_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum PostEndpoint {
  getAllPost,
  getPost,
  getComment,
  getPostByProvider,
  signalPostCreate,
  signalPostUpdate,
  likeToggle,
  commentPost,
  commentDelete,
  sharedPost,
}

class PostRoute implements ApiRouteConfigurable {
  final PostEndpoint endpoint;
  final String params;

  PostRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case PostEndpoint.getAllPost:
        return RequestOptions(
          path: '/signal/posts',
          method: ApiMethod.get,
        );
      case PostEndpoint.getPost:
        return RequestOptions(
          path: '/signal/posts/$params',
          method: ApiMethod.get,
        );
      case PostEndpoint.getComment:
        return RequestOptions(
          path: '/user/signal/post/comment/$params/list',
          method: ApiMethod.get,
        );
      case PostEndpoint.getPostByProvider:
        return RequestOptions(
          path: "/signal/providers/$params/posts",
          method: ApiMethod.get,
        );
      case PostEndpoint.signalPostCreate:
        return RequestOptions(
          path: "/user/signal/post",
          method: ApiMethod.post,
        );
      case PostEndpoint.signalPostUpdate:
        return RequestOptions(
          path: "/user/signal/post-update/$params",
          method: ApiMethod.post,
        );
      case PostEndpoint.likeToggle:
        return RequestOptions(
          path: "/user/signal/post/like/$params",
          method: ApiMethod.post,
        );
      case PostEndpoint.commentPost:
        return RequestOptions(
          path: "/user/signal/post/comment/$params",
          method: ApiMethod.post,
        );
      case PostEndpoint.commentDelete:
        return RequestOptions(
          path: "/user/signal/post/comment/$params/delete",
          method: ApiMethod.post,
        );
      case PostEndpoint.sharedPost:
        return RequestOptions(
          path: "/user/signal/post/share/$params",
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IPostProvider {
  Future<Either<String?, List<PostEntityItem>>> getAllPost({
    int? page,
    int? limit,
  });

  Future<Either<String?, PostEntityItem>> getPost({
    required int id,
  });

  Future<Either<String?, List<PostCommentEntity>>> getComment({
    required int id,
    required int page,
    int? limit,
  });

  Future<Either<String?, List<PostEntityItem>>> getPostByProvider({
    required String idProvider,
    int? page,
    int? limit,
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
}

class PostProvider implements IPostProvider {
  final ApiClientService client;

  PostProvider(this.client);

  @override
  Future<Either<String?, List<PostEntityItem>>> getAllPost({
    int? page,
    int? limit,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<PostEntityItem>(
      route: PostRoute(PostEndpoint.getAllPost),
      decodeData: (data) => PostEntityItem.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, PostEntityItem>> getPost({
    required int id,
  }) async {
    final res = await client.request<PostEntityItem>(
      route: PostRoute(PostEndpoint.getPost, params: id.toString()),
      decodeData: (data) => PostEntityItem.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<PostCommentEntity>>> getComment({
    required int id,
    required int page,
    int? limit,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<PostCommentEntity>(
      route: PostRoute(PostEndpoint.getComment, params: id.toString()),
      decodeData: (data) => PostCommentEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<PostEntityItem>>> getPostByProvider({
    required String idProvider,
    int? page,
    int? limit,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
    };

    final res = await client.requestRecords<PostEntityItem>(
      route: PostRoute(PostEndpoint.getPostByProvider, params: idProvider),
      decodeData: (data) => PostEntityItem.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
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
  }) async {
    final signalImageThumbnailCompress = signalImageThumbnail.isEmpty
        ? ''
        : await Utils.multipartFileFromFilePath(signalImageThumbnail,
            isCompressed: true);
    final data = FormData.fromMap({
      "signal_provider_id": signalProviderId,
      "signal_title": signalTitle,
      "signal_body": signalBody,
      "signal_type_id": signalTypeId,
      "signal_pair_id": signalPairId,
      "signal_open_position": signalOpenPosition,
      "signal_take_profit": signalTakeProfit,
      "signal_stop_loss": signalStopLoss,
      "signal_image_thumbnail": signalImageThumbnailCompress,
    });

    final res = await client.requestIgnoreData(
      route: PostRoute(PostEndpoint.signalPostCreate),
      data: data,
    );

    return res.leftMap((l) => l?.message);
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
  }) async {
    final signalImageThumbnailCompress = signalImageThumbnail.isEmpty
        ? ''
        : await Utils.multipartFileFromFilePath(signalImageThumbnail,
            isCompressed: true);
    final data = FormData.fromMap({
      "signal_provider_id": signalProviderId,
      "signal_title": signalTitle,
      "signal_body": signalBody,
      "signal_type_id": signalTypeId,
      "signal_pair_id": signalPairId,
      "signal_open_position": signalOpenPosition,
      "signal_take_profit": signalTakeProfit,
      "signal_stop_loss": signalStopLoss,
      "signal_image_thumbnail": signalImageThumbnailCompress,
    });

    final res = await client.requestIgnoreData(
      route: PostRoute(PostEndpoint.signalPostUpdate, params: id),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> likeToggle({
    required String postId,
  }) async {
    final res = await client.requestIgnoreData(
      route: PostRoute(PostEndpoint.likeToggle, params: postId),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> commentPost({
    required String postId,
    required String comment,
  }) async {
    final form = {
      'comment_body': comment,
    };

    final res = await client.requestIgnoreData(
      route: PostRoute(PostEndpoint.commentPost, params: postId),
      data: form,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> commentDelete({
    required String commentId,
  }) async {
    final res = await client.requestIgnoreData(
      route: PostRoute(PostEndpoint.commentDelete, params: commentId),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sharedPost({
    required String postId,
    required String shareTo,
  }) async {
    final data = {
      'share_to': shareTo,
    };
    final res = await client.requestIgnoreData(
      route: PostRoute(PostEndpoint.sharedPost, params: postId),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
