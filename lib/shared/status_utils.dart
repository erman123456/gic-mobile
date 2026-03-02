import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';

/// untuk status user/post
class StatusUtil {
  static const notSubmitted = 0;
  static const pending = 1;
  static const approved = 2;
  static const rejected = 3;
  static const expired = 4;
  static const pendingDelete = 5;

  static const sell = 1;
  static const buy = 2;
  static const buyLimit = 3;
  static const sellLimit = 4;
  static const buyStop = 5;
  static const sellStop = 6;

  static String getStatusInfo(int id) {
    switch (id) {
      case notSubmitted:
        return 'Not Submitted';
      case pending:
        return 'Pending';
      case approved:
        return 'Approved';
      case rejected:
        return 'Rejected';
      case expired:
        return 'Expired';
      case pendingDelete:
        return 'Pending Delete';
      default:
        return 'Not Submitted';
    }
  }

  static Color getStatusColor(int idStatus) {
    switch (idStatus) {
      case 1:
        return GicColors.black3;
      case 2:
        return GicColors.green;
      case 3:
        return GicColors.red;
      default:
        return GicColors.black4;
    }
  }

  static bool statusIsSell(int id) {
    switch (id) {
      case 1:
        return true;
      case 4:
        return true;
      case 6:
        return true;
      default:
        return false;
    }
  }
}
