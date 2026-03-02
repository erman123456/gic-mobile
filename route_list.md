### Legend
(🙏) : enggak bisa langsung ke route gara-gara dependent dengan route sebelumnya

## Auth & Register Flow
- `/login`
- `/login/reset` : reset password
- `/register`
- `/emailVerification`
- `/otpVerification`

## Profile
- `/profile` : buka tab yang di home, bukan buka halaman
- `/profile/profilePersonal`
- `/profile/profileSetting`
- `/profile/profileSetting/listSetting-Account` : (🙏). ini akun bank.
- `/profile/profileSetting/listSetting-Account/formAddAccount` : (🙏)
- `/profile/profileSetting/listSetting-Account/formEditAccount` : (🙏)
- `/profile/profileSetting/sosMedLink` : ANDROID ONLY
- `/profile/profileSetting/pushNotification` : (🙏)
- `/profile/profileSetting/language` : (🙏)
- `/profile/profileSetting/currency` : (🙏)
- `/profile/profileSecurity`
- `/profile/profileSecurity/statusPin` : (🙏)
- `/profile/profileSecurity/statusPin/setPin` : (🙏)
- `/profile/profileSecurity/device` : (🙏)
- `/profile/profileSecurity/changePassword` : (🙏)
- `/profile/profileSecurity/deleteAccount`
- `/profile/profileSupport`
- `/profile/profileCommunity`

## Notification
- `/notification` : buka tab yang di home, bukan buka halaman
- `/notification/detail/:id`

## Wallet
- `/wallet` : buka tab yang di home, bukan buka halaman

## Onboard
- `/onboard`

## Forex Calendar
- `/forex-calendar`

## Kyc
- `/kyc`
- `/kyc/success`
- `/kyc/preview`

## Pin
- `/pin` : buat show pin pas baru buka aplikasi

## Deposit & Withdraw IDR
- `/deposit`
- `/deposit/ovo-phone` : (🙏)
- `/deposit/ovo-status` : (🙏)
- `/withdraw`

## Crypto Transfer
- `/crypto-transfer` : arg = (String iso, String setPage=('send'|'receive'))

## Fund Transfer
- `/fundTransfer`

## Exchange
- `/exchange`

## Bridge
- `/bridge`

## Voucher P2P
- `/voucherP2p`

## Voucher
- `/voucher`
- `/voucher/otp`
- `/voucher/otp/success`

## GIC Trade
- `/gicTrade`
- `/gicTrade/request`
- `/gicTrade/requestAccountVerification` : ini tampil halaman success create
- `/gicTrade/requestMarketMakerAccount`
- `/gicTrade/requestEcn`
- `/gicTrade/requestEcn/ecnSpreadList`
- `/gicTrade/requestEcn/ecnForm`
- `/gicTrade/requestEcn/ecnFundTransfer`

## GIC Social Trade
- `/social-trade`
- `/social-trade/manage-master`
- `/social-trade/manage-master/create-master`
- `/social-trade/manage-master/delete-master` : arg = (String id)
- `/social-trade/follower-list`
- `/social-trade/detail/:id`
- `/social-trade/update-info` :(🙏)
- `/social-trade/update-fee` : (🙏)
- `/social-trade/follow/:id`
- `/social-trade/following-list`
- `/social-trade/following-list/update` : arg = (String id, String masterId)
- `/social-trade/following-list/follower-detail` : (🙏)
- `/social-trade/history-following-list/`
- `/social-trade/follower-list/`
- `/social-trade/response-update-fee` : arg = (String id)

## GIC Signal
- `/signal`
- `/signal/provider-detail` : arg = (String idProvider)
- `/signal/provider-delete` : arg = (String idProvider, String accountName)
- `/signal/subscribe` : arg = (String idProvider)
- `/signal/subscriber` : arg = (String idProvider)
- `/signal/provider-master`
- `/signal/provider-master-detail`  : arg = (String idProvider)
- `/signal/manage-signal` : arg = (String idProvider)
- `/signal/create-signal` : arg = (String idProvider)
- `/signal/edit-signal` : arg = (String idProvider)
- `/signal/post-signal` : arg = (String idPost)
- `/signal/execute-signal` : arg = (String idPost)
- `/signal/comment-signal` : arg = (String idPost)
- `/signal/update-provider-fee` : arg = (String id, String provider_id). ini provider_id karena dikasi dari API
- `/signal/subscribe-provider-update` : arg = (String idProvider, String idPost)

## Competition
- `/competition`
- `/competition/history`
- `/competition/detail` : arg = (String idCompetition)
- `/competition/join` : arg = (String idCompetition)
- `/competition/my-account` : arg = (String idCompetition)
- `/competition/my-account/reset` : arg = (String idCompetition)

## Affiliate
- `/affiliate`
- `/affiliate/bonusDetailView` : (🙏)
- `/affiliate/bonusDetailTraderCallback` : (🙏)
- `/affiliate/detail` : arg = (String level)
- `/affiliate/detail/detailHistory` : arg = (String level, String email, String bonus)
- `/affiliate/registerIb`

## GIC Verse
- `/gic-verse`
- `/gic-verse/detail` : arg = (String mmId, String idBatch)
- `/gic-verse/payment` : arg = (String mmId)
- `/gic-verse/detail-my-nft` : arg = (String idMyNft)
- `/gic-verse/detail-my-nft/claim-reward` : arg = (String idMyNft, int year, int month, bool isSpecialClaim)
- `/gic-verse/detail-my-nft/transfer` : arg = (String idMyNft, int type)
- `/gic-verse/claim-free`
- `/gic-verse/my-free-nft`
- `/gic-verse/my-free-nft/detail` : arg = (String idMyNft)
- `/gic-verse/claim-all-reward`

## Academy
- `/academy`
- `/academy/detail` : arg = (String clasId, String classTitle)
- `/academy/webAcademy` : arg = (String title, String initialUrl)
- `/academy/activityList`
- `/academy/historiesView`
- `/academy/showMorePostView` : arg = (String slug, String title)
- `/academy/showMoreClassView` : arg = (String title)
- `/academy/registerView` : arg = (String classId, String scheduleId, String classTitle)
- `/academy/scheduleVerification`
- `/academy/webinarActivities`
- `/academy/webinarActivitiesDetail`: arg = (String webinarId)
- `/academy/webinarActivitiesDetail/register`: arg = (String webinarId) 

