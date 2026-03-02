# No Auth

### routes: 
- main (/)
  subRoutes: 
    - home: MainControllers.goToHome
    - wallet: MainControllers.goToWallet
    - notification: MainControllers.goToNotification
    - profile: MainControllers.goToProfile

- login (/login)
  
- register (/register)
  
- forex Calendar (/forex-calendar)

### routes with auth required:
- email verification (/emailVerification)
- otp verification (/otpVerification)

- notification detail (/notification/detail/$idNotif)
  
- kyc (/kyc)

- deposit (/deposit)
- withdraw (/withdraw)
  
- crypto transfer (/crypto-transfer)
  args: 
    - setPage = 'send' | 'receive'
    - iso = 'GICT' | 'WGICT'
  
- voucher (/voucher)

- gictrade (/gicTrade)
  subroutes:
    - create new (/request)

- social trade ()