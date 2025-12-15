"D:\DevEcoStudio\DevEcoStudioData\DevEco Studio\tools\node\node.exe" "D:\DevEcoStudio\DevEcoStudioData\DevEco Studio\tools\hvigor\bin\hvigorw.js" --mode module -p module=entry@default -p product=default -p requiredDeviceType=phone assembleHap --analyze=normal --parallel --incremental --daemon
> hvigor WARN: The project has not explicitly set the 'targetSdkVersion' version at build-profile.json5. It is recommended to configure it. Reference: https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/ide-hvigor-build-profile-app#section45865492619
> hvigor UP-TO-DATE :entry:default@PreBuild...  
> hvigor Finished :entry:default@CreateModuleInfo... after 1 ms 
> hvigor UP-TO-DATE :entry:default@GenerateMetadata...  
> hvigor Finished :entry:default@ConfigureCmake... after 1 ms 
> hvigor UP-TO-DATE :entry:default@MergeProfile...  
> hvigor UP-TO-DATE :entry:default@CreateBuildProfile...  
> hvigor Finished :entry:default@PreCheckSyscap... after 1 ms 
> hvigor Finished :entry:default@GeneratePkgContextInfo... after 3 ms 
> hvigor Finished :entry:default@ProcessIntegratedHsp... after 1 ms 
> hvigor Finished :entry:default@BuildNativeWithCmake... after 1 ms 
> hvigor UP-TO-DATE :entry:default@MakePackInfo...  
> hvigor Finished :entry:default@SyscapTransform... after 3 ms 
> hvigor UP-TO-DATE :entry:default@ProcessProfile...  
> hvigor UP-TO-DATE :entry:default@ProcessRouterMap...  
> hvigor UP-TO-DATE :entry:default@ProcessShareConfig...  
> hvigor Finished :entry:default@ProcessStartupConfig... after 2 ms 
> hvigor Finished :entry:default@BuildNativeWithNinja... after 1 ms 
> hvigor UP-TO-DATE :entry:default@ProcessResource...  
> hvigor UP-TO-DATE :entry:default@GenerateLoaderJson...  
> hvigor UP-TO-DATE :entry:default@ProcessLibs...  
> hvigor Finished :entry:default@CompileResource... after 274 ms 
> hvigor UP-TO-DATE :entry:default@DoNativeStrip...  
> hvigor Finished :entry:default@BuildJS... after 4 ms 
> hvigor UP-TO-DATE :entry:default@CacheNativeLibs...  
> hvigor ERROR: Failed :entry:default@CompileArkTS... 
> hvigor WARN: 
1 WARN: ArkTS:WARN: For details about ArkTS syntax errors, see FAQs
2 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/classify/ClassifyList.ets:113:26
 'pushUrl' has been deprecated.

3 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/Classify.ets:26:22
 'pushUrl' has been deprecated.

4 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeClassify.ets:101:24
 'pushUrl' has been deprecated.

5 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeRecommend.ets:127:22
 'pushUrl' has been deprecated.

6 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeSubarea.ets:58:20
 'pushUrl' has been deprecated.

7 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeSubarea.ets:113:22
 'pushUrl' has been deprecated.

8 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeHeader.ets:224:16
 'pushUrl' has been deprecated.

9 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeHeader.ets:238:18
 'pushUrl' has been deprecated.

10 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeHeader.ets:250:20
 'pushUrl' has been deprecated.

11 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeHeader.ets:274:20
 'pushUrl' has been deprecated.

12 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/components/common/GoodPick.ets:152:20
 'pushUrl' has been deprecated.

13 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/components/common/Navigate.ets:87:18
 'back' has been deprecated.

14 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageBottomNavBox.ets:28:16
 'pushUrl' has been deprecated.

15 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageBottomNavBox.ets:45:16
 'pushUrl' has been deprecated.

16 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageBottomNavBox.ets:58:16
 'pushUrl' has been deprecated.

17 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageTopNavBox.ets:43:20
 'pushUrl' has been deprecated.

18 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageTopNavBox.ets:76:78
 'back' has been deprecated.

19 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageTopNavBox.ets:91:39
 'back' has been deprecated.

20 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/PageTopNavBox.ets:95:41
 'pushUrl' has been deprecated.

21 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:66:27
 'getParams' has been deprecated.

22 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:87:19
 'show' has been deprecated.

23 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:97:20
 'pushUrl' has been deprecated.

24 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:108:19
 'show' has been deprecated.

25 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:124:19
 'show' has been deprecated.

26 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:146:19
 'show' has been deprecated.

27 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:156:20
 'pushUrl' has been deprecated.

28 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:172:19
 'show' has been deprecated.

29 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:182:20
 'pushUrl' has been deprecated.

30 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:193:19
 'show' has been deprecated.

31 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:202:5
 Function may throw exceptions. Special handling is required.

32 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:202:12
 'pushUrl' has been deprecated.

33 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:116:21
 'show' has been deprecated.

34 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:150:19
 'show' has been deprecated.

35 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:162:5
 Function may throw exceptions. Special handling is required.

36 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:162:12
 'pushUrl' has been deprecated.

37 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:191:22
 'pushUrl' has been deprecated.

38 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:215:26
 'pushUrl' has been deprecated.

39 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/shoppingCart/ShoppingCart.ets:237:26
 'pushUrl' has been deprecated.

40 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:51:27
 'getParams' has been deprecated.

41 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:88:5
 Function may throw exceptions. Special handling is required.

42 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:88:12
 'pushUrl' has been deprecated.

43 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:98:5
 Function may throw exceptions. Special handling is required.

44 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:98:12
 'pushUrl' has been deprecated.

45 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:109:19
 'show' has been deprecated.

46 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:138:12
 'pushUrl' has been deprecated.

47 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:147:19
 'show' has been deprecated.

48 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderConfirm.ets:166:20
 'back' has been deprecated.

49 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:50:17
 'show' has been deprecated.

50 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:81:7
 Function may throw exceptions. Special handling is required.

51 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:81:14
 'pushUrl' has been deprecated.

52 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:89:7
 Function may throw exceptions. Special handling is required.

53 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:89:14
 'pushUrl' has been deprecated.

54 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:97:7
 Function may throw exceptions. Special handling is required.

55 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:97:14
 'pushUrl' has been deprecated.

56 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:104:5
 Function may throw exceptions. Special handling is required.

57 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:104:12
 'pushUrl' has been deprecated.

58 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:119:20
 'pushUrl' has been deprecated.

59 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:124:20
 'pushUrl' has been deprecated.

60 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:159:22
 'pushUrl' has been deprecated.

61 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:189:20
 'pushUrl' has been deprecated.

62 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:208:20
 'pushUrl' has been deprecated.

63 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:227:20
 'pushUrl' has been deprecated.

64 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:393:22
 'pushUrl' has been deprecated.

65 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:411:22
 'pushUrl' has been deprecated.

66 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:429:22
 'pushUrl' has been deprecated.

67 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:447:22
 'pushUrl' has been deprecated.

68 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/userCenter/UserCenter.ets:465:22
 'pushUrl' has been deprecated.

69 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/Index.ets:96:10
 'registerFont' has been deprecated.

70 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/Index.ets:114:33
 'getParams' has been deprecated.

71 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/CountryRegion.ets:83:24
 'back' has been deprecated.

72 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:128:17
 'show' has been deprecated.

73 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:135:18
 'replaceUrl' has been deprecated.

74 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:146:16
 'getParams' has been deprecated.

75 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:148:35
 'getParams' has been deprecated.

76 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:184:20
 'pushUrl' has been deprecated.

77 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:320:24
 'pushUrl' has been deprecated.

78 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Login.ets:344:20
 'pushUrl' has been deprecated.

79 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Register.ets:130:17
 'show' has been deprecated.

80 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Register.ets:136:18
 'back' has been deprecated.

81 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/Register.ets:266:20
 'back' has been deprecated.

82 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/ForgotPassword.ets:117:19
 'show' has been deprecated.

83 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/ForgotPassword.ets:127:20
 'pushUrl' has been deprecated.

84 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/ForgotPassword.ets:157:19
 'show' has been deprecated.

85 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/ForgotPassword.ets:163:20
 'back' has been deprecated.

86 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/login/ForgotPassword.ets:307:20
 'back' has been deprecated.

87 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/search/SearchPage.ets:37:27
 'getParams' has been deprecated.

88 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/search/SearchPage.ets:47:5
 Function may throw exceptions. Special handling is required.

89 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/search/SearchPage.ets:47:12
 'pushUrl' has been deprecated.

90 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/components/common/Drawer.ets:110:7
 'animateTo' has been deprecated.

91 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/search/SearchShowPage.ets:31:27
 'getParams' has been deprecated.

92 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/search/SearchShowPage.ets:45:37
 'back' has been deprecated.

93 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/search/SearchShowPage.ets:46:39
 'back' has been deprecated.

94 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:120:19
 'show' has been deprecated.

95 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:124:19
 'show' has been deprecated.

96 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:128:19
 'show' has been deprecated.

97 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:132:19
 'show' has been deprecated.

98 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:161:17
 'show' has been deprecated.

99 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:166:18
 'back' has been deprecated.

100 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressEdit.ets:180:20
 'back' has been deprecated.

101 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressList.ets:19:27
 'getParams' has been deprecated.

102 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressList.ets:38:14
 'back' has been deprecated.

103 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressList.ets:46:17
 'show' has been deprecated.

104 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressList.ets:73:20
 'back' has been deprecated.

105 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/AddressList.ets:182:20
 'pushUrl' has been deprecated.

106 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/Payment.ets:33:27
 'getParams' has been deprecated.

107 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/Payment.ets:97:17
 'show' has been deprecated.

108 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/Payment.ets:104:18
 'replaceUrl' has been deprecated.

109 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/Payment.ets:120:20
 'back' has been deprecated.

110 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderList.ets:30:27
 'getParams' has been deprecated.

111 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderList.ets:87:5
 Function may throw exceptions. Special handling is required.

112 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderList.ets:87:12
 'pushUrl' has been deprecated.

113 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/OrderList.ets:101:20
 'back' has been deprecated.

114 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingPayment.ets:62:19
 'show' has been deprecated.

115 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingPayment.ets:73:17
 'show' has been deprecated.

116 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingPayment.ets:98:19
 'show' has been deprecated.

117 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingPayment.ets:121:5
 Function may throw exceptions. Special handling is required.

118 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingPayment.ets:121:12
 'pushUrl' has been deprecated.

119 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingPayment.ets:160:20
 'back' has been deprecated.

120 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingDelivery.ets:64:17
 'show' has been deprecated.

121 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingDelivery.ets:92:25
 'show' has been deprecated.

122 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingDelivery.ets:110:17
 'show' has been deprecated.

123 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingDelivery.ets:135:20
 'back' has been deprecated.

124 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingReview.ets:58:19
 'show' has been deprecated.

125 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingReview.ets:92:19
 'show' has been deprecated.

126 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/order/PendingReview.ets:111:20
 'back' has been deprecated.

127 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/service/ServicePage.ets:27:27
 'getParams' has been deprecated.

128 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/service/ServicePage.ets:63:17
 'show' has been deprecated.

129 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/service/ServicePage.ets:87:20
 'back' has been deprecated.

130 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/service/ServicePage.ets:260:17
 'show' has been deprecated.

131 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/PointsPage.ets:72:20
 'back' has been deprecated.

132 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/CouponPage.ets:79:20
 'back' has been deprecated.

133 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/ShoppingCodePage.ets:63:19
 'show' has been deprecated.

134 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/ShoppingCodePage.ets:72:17
 'show' has been deprecated.

135 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/ShoppingCodePage.ets:88:17
 'show' has been deprecated.

136 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/ShoppingCodePage.ets:111:25
 'show' has been deprecated.

137 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/ShoppingCodePage.ets:130:20
 'back' has been deprecated.

138 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:30:5
 Function may throw exceptions. Special handling is required.

139 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:30:12
 'pushUrl' has been deprecated.

140 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:39:17
 'show' has been deprecated.

141 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:61:17
 'show' has been deprecated.

142 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:75:17
 'show' has been deprecated.

143 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:86:18
 'back' has been deprecated.

144 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:96:17
 'show' has been deprecated.

145 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:106:23
 'show' has been deprecated.

146 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:124:20
 'back' has been deprecated.

147 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:147:22
 'pushUrl' has been deprecated.

148 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:156:27
 'show' has been deprecated.

149 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:169:27
 'show' has been deprecated.

150 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:179:27
 'show' has been deprecated.

151 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:192:27
 'show' has been deprecated.

152 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:215:27
 'show' has been deprecated.

153 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/SettingsPage.ets:225:27
 'show' has been deprecated.

154 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/user/CustomerServicePage.ets:108:20
 'back' has been deprecated.

155 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/BrandCategory.ets:29:27
 'getParams' has been deprecated.

156 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/BrandCategory.ets:101:20
 'back' has been deprecated.

157 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/BrandCategory.ets:114:20
 'pushUrl' has been deprecated.

158 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/CategoryProductList.ets:28:27
 'getParams' has been deprecated.

159 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/CategoryProductList.ets:44:20
 'back' has been deprecated.

160 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/CategoryProductList.ets:57:20
 'pushUrl' has been deprecated.

161 WARN: ArkTS:WARN File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/CategoryProductList.ets:124:24
 'pushUrl' has been deprecated.

> hvigor ERROR: Unexpected token (Note that you need plugins to import files that are not JavaScript)
E:\HarmonyProject\harmonyProject-master\harmonyProject-master\entry\src\main\ets\pages\product\ProductDetail.ets:228
1 ERROR: 10605043 ArkTS Compiler Error
Error Message: Array literals must contain elements of only inferrable types (arkts-no-noninferrable-arr-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:63:44


2 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:3


3 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:66:3


4 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:3


5 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:73:3


6 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:3


7 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:3


8 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:76:3


9 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:3


10 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:78:3


11 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:3


12 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:82:3


13 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:3


14 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:3


15 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:86:3


16 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:3


17 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:3


18 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:3


19 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:90:3


20 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:3


21 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:3


22 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:96:3


23 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:3


24 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:3


25 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:3


26 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:3


27 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:3


28 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:114:3


29 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:3


30 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:3


31 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:3


32 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:3


33 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:125:3


34 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:3


35 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:3


36 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:129:3


37 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:3


38 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:3


39 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:3


40 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:136:3


41 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:3


42 ERROR: 10605038 ArkTS Compiler Error
Error Message: Object literal must correspond to some explicitly declared class or interface (arkts-no-untyped-obj-literals) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:3


43 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:9


44 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:9


45 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:23


46 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:50


47 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:79


48 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:95


49 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:128


50 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:149


51 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:9


52 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:23


53 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:49


54 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:76


55 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:92


56 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:123


57 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:144


58 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:9


59 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:23


60 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:47


61 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:80


62 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:96


63 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:134


64 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:155


65 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:9


66 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:23


67 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:47


68 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:73


69 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:89


70 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:127


71 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:148


72 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:9


73 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:9


74 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:9


75 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:23


76 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:9


77 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:71


78 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:85


79 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:121


80 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:142


81 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:9


82 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:23


83 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:45


84 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:69


85 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:84


86 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:121


87 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:142


88 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:9


89 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:23


90 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:45


91 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:68


92 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:83


93 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:116


94 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:137


95 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:9


96 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:23


97 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:45


98 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:68


99 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:83


100 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:113


101 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:134


102 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:9


103 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:23


104 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:45


105 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:68


106 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:84


107 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:122


108 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:143


109 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:9


110 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:23


111 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:45


112 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:74


113 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:89


114 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:126


115 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:147


116 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:9


117 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:9


118 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:9


119 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:9


120 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:23


121 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:9


122 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:23


123 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:49


124 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:75


125 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:90


126 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:119


127 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:136


128 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:9


129 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:23


130 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:46


131 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:71


132 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:86


133 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:121


134 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:138


135 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:150


136 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:9


137 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:23


138 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:46


139 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:71


140 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:86


141 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:118


142 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:135


143 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:9


144 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:23


145 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:44


146 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:70


147 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:86


148 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:118


149 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:135


150 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:9


151 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:23


152 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:46


153 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:72


154 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:87


155 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:117


156 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:134


157 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:9


158 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:9


159 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:23


160 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:46


161 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:71


162 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:87


163 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:118


164 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:140


165 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:151


166 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:9


167 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:9


168 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:23


169 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:46


170 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:67


171 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:82


172 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:117


173 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:139


174 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:9


175 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:23


176 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:44


177 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:72


178 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:87


179 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:125


180 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:147


181 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:9


182 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:23


183 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:9


184 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:23


185 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:44


186 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:71


187 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:86


188 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:121


189 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:143


190 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:155


191 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:9


192 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:9


193 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:9


194 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:67


195 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:83


196 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:117


197 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:139


198 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:9


199 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:23


200 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:46


201 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:72


202 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:88


203 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:127


204 ERROR: 10605071 ArkTS Compiler Error
Error Message: The comma operator "," is supported only in "for" loops (arkts-no-comma-outside-loops) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:149


205 ERROR: 10605092 ArkTS Compiler Error
Error Message: Nested functions are not supported (arkts-no-nested-funcs) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:186:1


206 ERROR: 10605092 ArkTS Compiler Error
Error Message: Nested functions are not supported (arkts-no-nested-funcs) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:198:1


207 ERROR: 10605092 ArkTS Compiler Error
Error Message: Nested functions are not supported (arkts-no-nested-funcs) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:208:1


208 ERROR: 10605092 ArkTS Compiler Error
Error Message: Nested functions are not supported (arkts-no-nested-funcs) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:221:1


209 ERROR: 10605092 ArkTS Compiler Error
Error Message: Nested functions are not supported (arkts-no-nested-funcs) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:231:1


210 ERROR: 10605008 ArkTS Compiler Error
Error Message: Use explicit types instead of "any", "unknown" (arkts-no-any-unknown) At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/components/common/GoodPick.ets:31:13


211 ERROR: 10605999 ArkTS Compiler Error
Error Message: Not all code paths return a value. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:220:3


212 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:47:19


213 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:48:3


214 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:95


215 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:118


216 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:132


217 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:137


218 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:160


219 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:162


220 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:179


221 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:66:3


222 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:67:3


223 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:93


224 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:116


225 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:130


226 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:135


227 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:157


228 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:159


229 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:176


230 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:73:3


231 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:3


232 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:88


233 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:112


234 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:126


235 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:131


236 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:153


237 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:155


238 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:172


239 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:3


240 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:95


241 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:118


242 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:132


243 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:137


244 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:159


245 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:161


246 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:178


247 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:76:3


248 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:3


249 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:95


250 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:116


251 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:130


252 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:135


253 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:157


254 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:159


255 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:176


256 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:78:3


257 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:3


258 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:88


259 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:108


260 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:122


261 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:127


262 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:149


263 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:151


264 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:168


265 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:82:3


266 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:83:3


267 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:91


268 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:109


269 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:123


270 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:131


271 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:154


272 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:156


273 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:174


274 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:3


275 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:85


276 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:99


277 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:113


278 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:121


279 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:144


280 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:146


281 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:164


282 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:86:3


283 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:3


284 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:89


285 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:104


286 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:118


287 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:126


288 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:149


289 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:151


290 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:168


291 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:3


292 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:94


293 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:114


294 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:128


295 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:136


296 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:159


297 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:161


298 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:178


299 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:3


300 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:88


301 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:102


302 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:116


303 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:124


304 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:147


305 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:149


306 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:167


307 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:90:3


308 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:91:3


309 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:87


310 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:102


311 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:116


312 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:124


313 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:146


314 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:148


315 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:165


316 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:3


317 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:86


318 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:100


319 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:114


320 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:122


321 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:145


322 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:147


323 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:165


324 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:96:3


325 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:97:3


326 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:96


327 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:121


328 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:135


329 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:141


330 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:163


331 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:165


332 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:182


333 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:3


334 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:96


335 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:121


336 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:135


337 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:141


338 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:163


339 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:165


340 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:182


341 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:3


342 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:97


343 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:123


344 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:137


345 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:143


346 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:166


347 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:168


348 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:185


349 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:3


350 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:99


351 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:125


352 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:139


353 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:145


354 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:167


355 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:169


356 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:186


357 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:3


358 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:98


359 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:124


360 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:138


361 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:144


362 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:166


363 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:168


364 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:185


365 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:114:3


366 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:115:3


367 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:96


368 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:122


369 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:136


370 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:142


371 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:165


372 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:167


373 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:184


374 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:3


375 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:98


376 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:125


377 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:139


378 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:145


379 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:167


380 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:169


381 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:185


382 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:3


383 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:101


384 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:127


385 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:141


386 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:146


387 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:169


388 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:171


389 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:188


390 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:3


391 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:91


392 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:114


393 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:128


394 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:133


395 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:156


396 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:158


397 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:176


398 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:125:3


399 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:126:3


400 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:89


401 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:112


402 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:126


403 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:131


404 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:154


405 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:156


406 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:173


407 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:3


408 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:97


409 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:127


410 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:141


411 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:146


412 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:169


413 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:171


414 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:188


415 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:129:3


416 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:130:3


417 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:101


418 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:129


419 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:143


420 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:148


421 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:171


422 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:173


423 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:190


424 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:3


425 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:89


426 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:111


427 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:125


428 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:130


429 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:153


430 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:155


431 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:172


432 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:3


433 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:85


434 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:104


435 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:118


436 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:123


437 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:146


438 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:148


439 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:165


440 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:136:3


441 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:3


442 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:87


443 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:110


444 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:124


445 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:129


446 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:152


447 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:154


448 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:171


449 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:3


450 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:50


451 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:54


452 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:64


453 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:91


454 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:118


455 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:132


456 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:142


457 ERROR: 10505001 ArkTS Compiler Error
Error Message: ':' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:165


458 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:168


459 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:169


460 ERROR: 10505001 ArkTS Compiler Error
Error Message: Property assignment expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:170


461 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:177


462 ERROR: 10505001 ArkTS Compiler Error
Error Message: ',' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:184


463 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:185


464 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:21


465 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:51


466 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:54


467 ERROR: 10505001 ArkTS Compiler Error
Error Message: An identifier or keyword cannot immediately follow a numeric literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:54


468 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:68


469 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:95


470 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:134


471 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:166


472 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:169


473 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:170


474 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:171


475 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:186


476 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:21


477 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:48


478 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:77


479 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:93


480 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:126


481 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:147


482 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:158


483 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:182


484 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:21


485 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:47


486 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:74


487 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:90


488 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:121


489 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:142


490 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:153


491 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:177


492 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:21


493 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:45


494 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:78


495 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:94


496 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:132


497 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:153


498 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:164


499 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:188


500 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:21


501 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:45


502 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:71


503 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:87


504 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:125


505 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:146


506 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:158


507 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:182


508 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:21


509 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:45


510 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:58


511 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:84


512 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:119


513 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:152


514 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:155


515 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:156


516 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:157


517 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:172


518 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:21


519 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:47


520 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:48


521 ERROR: 10505001 ArkTS Compiler Error
Error Message: An identifier or keyword cannot immediately follow a numeric literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:48


522 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:63


523 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:90


524 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:126


525 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:158


526 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:161


527 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:162


528 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:163


529 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:178


530 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:21


531 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:43


532 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:90


533 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:123


534 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:156


535 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:159


536 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:160


537 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:161


538 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:176


539 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:21


540 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:47


541 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:60


542 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:61


543 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:62


544 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:83


545 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:119


546 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:140


547 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:152


548 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:177


549 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:21


550 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:43


551 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:67


552 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:82


553 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:119


554 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:140


555 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:152


556 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:176


557 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:21


558 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:43


559 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:66


560 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:81


561 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:114


562 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:135


563 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:147


564 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:171


565 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:21


566 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:43


567 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:66


568 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:81


569 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:111


570 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:132


571 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:144


572 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:168


573 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:21


574 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:43


575 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:66


576 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:82


577 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:120


578 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:141


579 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:152


580 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:176


581 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:21


582 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:43


583 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:72


584 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:87


585 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:124


586 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:145


587 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:157


588 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:181


589 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:21


590 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:48


591 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:50


592 ERROR: 10505001 ArkTS Compiler Error
Error Message: An identifier or keyword cannot immediately follow a numeric literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:50


593 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:63


594 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:89


595 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:130


596 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:159


597 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unexpected keyword or identifier. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:159


598 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:178


599 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:21


600 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:46


601 ERROR: 10505001 ArkTS Compiler Error
Error Message: An identifier or keyword cannot immediately follow a numeric literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:53


602 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:63


603 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:88


604 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:121


605 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:150


606 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unexpected keyword or identifier. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:150


607 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:170


608 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:21


609 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:46


610 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:47


611 ERROR: 10505001 ArkTS Compiler Error
Error Message: An identifier or keyword cannot immediately follow a numeric literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:47


612 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:60


613 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:86


614 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:119


615 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:148


616 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:151


617 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:152


618 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:153


619 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:168


620 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:21


621 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:45


622 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:88


623 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:125


624 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:154


625 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:157


626 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:158


627 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:159


628 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:174


629 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:21


630 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:47


631 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:73


632 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:88


633 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:117


634 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:134


635 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:145


636 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:169


637 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:21


638 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:44


639 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:69


640 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:84


641 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:119


642 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:136


643 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:148


644 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:161


645 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:169


646 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:21


647 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:44


648 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:69


649 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:84


650 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:116


651 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:133


652 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:145


653 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:169


654 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:21


655 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:42


656 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:68


657 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:84


658 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:116


659 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:133


660 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:144


661 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:168


662 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:21


663 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:44


664 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:70


665 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:85


666 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:115


667 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:132


668 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:144


669 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:168


670 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:21


671 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:46


672 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:57


673 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:83


674 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:115


675 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:144


676 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:147


677 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:148


678 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:149


679 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:164


680 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:21


681 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:44


682 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:69


683 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:85


684 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:116


685 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:138


686 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:149


687 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:162


688 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:170


689 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:21


690 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:47


691 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:59


692 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:85


693 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:119


694 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:153


695 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:156


696 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:157


697 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:158


698 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:173


699 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:21


700 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:44


701 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:65


702 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:80


703 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:115


704 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:137


705 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:149


706 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:173


707 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:21


708 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:42


709 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:70


710 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:85


711 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:123


712 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:145


713 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:157


714 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:181


715 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:21


716 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:42


717 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:84


718 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:120


719 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:154


720 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:157


721 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:158


722 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:159


723 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:174


724 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:21


725 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:42


726 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:69


727 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:84


728 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:119


729 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:141


730 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:153


731 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:166


732 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:174


733 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:21


734 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:48


735 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:60


736 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:86


737 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:121


738 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:155


739 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:158


740 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:159


741 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:160


742 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:175


743 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:21


744 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:46


745 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:59


746 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:86


747 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:119


748 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:152


749 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:155


750 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:156


751 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:157


752 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:172


753 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:21


754 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:46


755 ERROR: 10505001 ArkTS Compiler Error
Error Message: Invalid character. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:56


756 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:57


757 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:58


758 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:81


759 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:115


760 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:137


761 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:148


762 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:172


763 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:21


764 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:44


765 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:70


766 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:86


767 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:125


768 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:147


769 ERROR: 10505001 ArkTS Compiler Error
Error Message: ';' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:158


770 ERROR: 10505001 ArkTS Compiler Error
Error Message: Unterminated string literal. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:180


771 ERROR: 10505001 ArkTS Compiler Error
Error Message: Declaration or statement expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:179:1


772 ERROR: 10505001 ArkTS Compiler Error
Error Message: '}' expected. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:236:1


773 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_phone_mate60pro'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:95


774 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'phone'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:132


775 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:65:160


776 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_phone_mate40pro'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:93


777 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'phone'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:130


778 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:72:157


779 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_phone_p40proplus'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:88


780 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'phone'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:126


781 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:74:153


782 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_phone_mate30pro'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:95


783 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'phone'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:132


784 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:75:159


785 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_phone_mate20x'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:95


786 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'phone'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:130


787 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:77:157


788 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_phone_p30pro'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:88


789 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'phone'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:122


790 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:79:149


791 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_watch_fit3'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:91


792 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:123


793 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:84:154


794 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_band_8'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:85


795 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:113


796 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:85:144


797 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_watch_3'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:89


798 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:118


799 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:87:149


800 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_watch_gt3pro'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:94


801 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:128


802 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:88:159


803 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_band_7'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:88


804 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:116


805 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:89:147


806 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_watch_d'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:87


807 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:116


808 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:92:146


809 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_band_6'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:86


810 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'wearable'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:114


811 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:93:145


812 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matebook14'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:96


813 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:135


814 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:109:163


815 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matebook16'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:96


816 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:135


817 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:110:163


818 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matebookd14'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:97


819 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:137


820 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:111:166


821 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matebookd16'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:99


822 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:139


823 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:112:167


824 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matebook13s'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:98


825 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:138


826 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:113:166


827 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matebookd15'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:96


828 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:136


829 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:119:165


830 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_laptop_matestationx'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:98


831 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'laptop'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:139


832 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:120:167


833 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freebudspro3'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:101


834 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:141


835 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:123:169


836 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freebuds5'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:91


837 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:128


838 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:124:156


839 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freebuds4'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:89


840 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:126


841 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:127:154


842 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freebudslipstick'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:97


843 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:141


844 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:128:169


845 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freebudsstudio'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:101


846 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:143


847 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:133:171


848 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freelace'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:89


849 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:125


850 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:134:153


851 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_sound'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:85


852 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:118


853 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:135:146


854 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property 'product_audio_freebuds3'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:87


855 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'audio'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:124


856 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:137:152


857 ERROR: 10505001 ArkTS Compiler Error
Error Message: The left-hand side of an arithmetic operation must be of type 'any', 'number', 'bigint' or an enum type. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:3


858 ERROR: 10505001 ArkTS Compiler Error
Error Message: No value exists in scope for the shorthand property '变频节能'. Either declare one or provide an initializer. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:50


859 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'AI控温'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:55


860 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '鸿蒙智联'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:60


861 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_home_airconditioner'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:91


862 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'smart_home'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:132


863 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:165


864 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'sales'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:140:172


865 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:9


866 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:17


867 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'L大容量'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:54


868 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '变频节能'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:59


869 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '智慧保鲜'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:64


870 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_home_refrigerator'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:95


871 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'smart_home'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:134


872 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:141:166


873 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:9


874 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:17


875 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:23


876 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:37


877 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:50


878 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:72


879 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:79


880 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:85


881 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:95


882 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:118


883 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:128


884 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:142


885 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:149


886 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:142:153


887 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:9


888 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:17


889 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:23


890 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:36


891 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:49


892 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:69


893 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:76


894 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:82


895 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:92


896 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:113


897 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:123


898 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:137


899 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:144


900 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:143:148


901 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:9


902 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:17


903 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:23


904 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:34


905 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:47


906 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:73


907 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:80


908 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:86


909 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:96


910 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:124


911 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:134


912 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:148


913 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:155


914 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:144:159


915 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:9


916 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:17


917 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:23


918 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:34


919 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:47


920 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:66


921 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:73


922 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:79


923 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:89


924 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:117


925 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:127


926 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:141


927 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:148


928 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:145:153


929 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:9


930 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:17


931 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '护眼'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:45


932 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '色温可调'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:48


933 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'App控制'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:53


934 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_home_desklamp'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:84


935 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'smart_home'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:119


936 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:146:152


937 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:9


938 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:17


939 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'D人脸识别'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:48


940 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '指纹解锁'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:54


941 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '远程管理'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:59


942 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_home_smartlock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:90


943 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'smart_home'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:126


944 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:147:158


945 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:9


946 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:17


947 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:23


948 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:32


949 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_home_camera'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:90


950 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'smart_home'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:123


951 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:148:156


952 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:9


953 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:17


954 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '远程控制'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:47


955 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '定时开关'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:52


956 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '能耗统'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:57


957 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:71


958 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:75


959 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:85


960 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:111


961 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:121


962 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:135


963 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:142


964 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:149:147


965 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:9


966 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:17


967 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:23


968 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:32


969 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:45


970 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:62


971 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:69


972 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:74


973 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:84


974 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:111


975 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:121


976 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:135


977 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:142


978 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:150:147


979 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:9


980 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:17


981 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:23


982 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:32


983 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:45


984 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:61


985 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:68


986 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:73


987 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:83


988 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:106


989 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:116


990 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:130


991 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:137


992 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:151:142


993 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:9


994 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:17


995 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:23


996 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:32


997 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:45


998 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:61


999 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:68


1000 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:73


1001 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:83


1002 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:103


1003 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:113


1004 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:127


1005 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:134


1006 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:152:139


1007 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:9


1008 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:17


1009 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:23


1010 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:32


1011 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:45


1012 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:61


1013 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:68


1014 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:74


1015 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:84


1016 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:112


1017 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:122


1018 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:136


1019 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:143


1020 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:153:147


1021 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:9


1022 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:17


1023 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:23


1024 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:32


1025 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:45


1026 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:67


1027 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:74


1028 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:79


1029 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:89


1030 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:116


1031 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:126


1032 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:140


1033 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:147


1034 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:154:152


1035 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:9


1036 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:17


1037 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'W快充'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:50


1038 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '自动感应'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:54


1039 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '稳固夹持'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:59


1040 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_car_wirelesscharger'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:89


1041 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'travel'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:130


1042 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:157:159


1043 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:9


1044 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:17


1045 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '双口快充'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:46


1046 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'W超级快充'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:53


1047 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '智能分配'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:59


1048 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_car_charger'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:88


1049 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'travel'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:121


1050 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:158:150


1051 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:9


1052 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:17


1053 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'K高清'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:47


1054 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '前后双录'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:51


1055 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '停车监控'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:56


1056 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_car_dashcam'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:86


1057 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'travel'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:119


1058 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:159:148


1059 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:9


1060 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:17


1061 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:23


1062 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:34


1063 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_car_airpurifier'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:88


1064 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'travel'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:125


1065 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:160:154


1066 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:9


1067 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:17


1068 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:23


1069 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:36


1070 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:49


1071 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:68


1072 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:75


1073 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:80


1074 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:90


1075 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:109


1076 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:119


1077 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:129


1078 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:136


1079 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:161:140


1080 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:9


1081 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:17


1082 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:23


1083 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:33


1084 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:46


1085 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:64


1086 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:71


1087 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:76


1088 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:86


1089 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:111


1090 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:121


1091 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:131


1092 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:138


1093 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:143


1094 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:150


1095 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'sales'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:162:156


1096 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:9


1097 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:17


1098 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:23


1099 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:33


1100 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:46


1101 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:64


1102 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:71


1103 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:76


1104 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:86


1105 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:108


1106 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:118


1107 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:128


1108 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:135


1109 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:163:140


1110 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:9


1111 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:17


1112 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:23


1113 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:31


1114 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:44


1115 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:63


1116 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:70


1117 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:76


1118 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:86


1119 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:108


1120 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:118


1121 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:128


1122 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:135


1123 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:164:139


1124 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:9


1125 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:17


1126 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:23


1127 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:33


1128 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:46


1129 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:65


1130 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:72


1131 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:77


1132 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:87


1133 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:107


1134 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:117


1135 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:127


1136 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:134


1137 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:165:139


1138 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:9


1139 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:17


1140 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '无线'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:46


1141 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '大吸力'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:49


1142 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '干湿两用'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:53


1143 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_car_vacuum'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:83


1144 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'travel'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:115


1145 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:166:144


1146 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:9


1147 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:17


1148 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:23


1149 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:33


1150 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:46


1151 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:64


1152 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:71


1153 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:77


1154 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:87


1155 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:108


1156 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:118


1157 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:133


1158 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:140


1159 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:144


1160 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:151


1161 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'sales'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:169:157


1162 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:9


1163 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:17


1164 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '触控'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:47


1165 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '语音控制'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:50


1166 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '场景按键'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:55


1167 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_smart_switch'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:85


1168 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'whole_house'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:119


1169 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:170:153


1170 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:9


1171 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:17


1172 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:23


1173 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:33


1174 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:46


1175 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:60


1176 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:67


1177 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:72


1178 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:82


1179 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:107


1180 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:117


1181 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:132


1182 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:139


1183 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:171:144


1184 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:9


1185 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:17


1186 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:23


1187 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:31


1188 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:44


1189 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:65


1190 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:72


1191 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:77


1192 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:87


1193 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:115


1194 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:125


1195 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:140


1196 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:147


1197 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:172:152


1198 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:9


1199 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:17


1200 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:23


1201 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:31


1202 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_smart_doorbell'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:84


1203 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'whole_house'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:120


1204 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:173:154


1205 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:9


1206 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:17


1207 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:23


1208 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:31


1209 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:44


1210 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:64


1211 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:71


1212 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:76


1213 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:86


1214 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:111


1215 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:121


1216 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:136


1217 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:143


1218 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:148


1219 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:155


1220 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'sales'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:174:161


1221 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:9


1222 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:17


1223 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '门窗'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:48


1224 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '人体'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:51


1225 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '温湿度'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:54


1226 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '烟雾'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:58


1227 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_smart_sensors'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:86


1228 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'whole_house'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:121


1229 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:175:155


1230 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:9


1231 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:17


1232 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '电动升降'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:46


1233 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '烘干'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:51


1234 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '消毒'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:54


1235 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '照明'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:57


1236 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'product_smart_dryer'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:86


1237 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'whole_house'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:119


1238 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '华为智'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:176:152


1239 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:9


1240 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:17


1241 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '即热式'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:46


1242 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '抗菌'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:50


1243 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name '自动开'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:53


1244 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:67


1245 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:73


1246 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:83


1247 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:107


1248 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:117


1249 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:132


1250 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:139


1251 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:177:143


1252 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:9


1253 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'name'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:17


1254 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:23


1255 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'description'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:33


1256 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:46


1257 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'price'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:65


1258 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:72


1259 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'imageUrl'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:78


1260 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:88


1261 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'category'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:117


1262 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:127


1263 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'stock'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:142


1264 ERROR: 10505001 ArkTS Compiler Error
Error Message: Left side of comma operator is unused and has no side effects. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:149


1265 ERROR: 10505001 ArkTS Compiler Error
Error Message: Cannot find name 'brand'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/utils/productData.ets:178:153


1266 ERROR: 10505001 ArkTS Compiler Error
Error Message: '"../../../utils/productData"' has no exported member named 'getProductsByCategory'. Did you mean 'ProductCategory'? At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/home/main/HomeSubarea.ets:12:23


1267 ERROR: 10505001 ArkTS Compiler Error
Error Message: Module '"../../utils/productData"' has no exported member 'getRandomProducts'. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/components/common/GoodPick.ets:13:23


1268 ERROR: 10505001 ArkTS Compiler Error
Error Message: '"../../utils/productData"' has no exported member named 'getProductsByCategory'. Did you mean 'ProductCategory'? At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/components/common/GoodPick.ets:13:42


1269 ERROR: 10505001 ArkTS Compiler Error
Error Message: '"../../utils/productData"' has no exported member named 'getProductsByCategory'. Did you mean 'ProductCategory'? At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/category/CategoryProductList.ets:10:23


1270 ERROR: 10905210 ArkTS Compiler Error
Error Message: In an '@Entry' decorated component, the 'build' method can have only one root node, which must be a container component. At File: E:/HarmonyProject/harmonyProject-master/harmonyProject-master/entry/src/main/ets/pages/product/ProductDetail.ets:220:12


COMPILE RESULT:FAIL {ERROR:1271 WARN:161}

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --debug option to get more log output.

> hvigor ERROR: BUILD FAILED in 2 s 992 ms 

Process finished with exit code -1
