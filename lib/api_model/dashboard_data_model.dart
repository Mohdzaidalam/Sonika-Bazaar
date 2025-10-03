class DashBoardDataModel {
  bool? status;
  String? message;
  DashBoardDataModelData? data;

  DashBoardDataModel({this.status, this.message, this.data});

  DashBoardDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? DashBoardDataModelData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class DashBoardDataModelData {
  String? metaTitle;
  String? metaKeywords;
  String? metaDescription;
  String? siteUrl;
  LoggedUser? loggedUser;
  int? directIncome;
  int? activationIncome;
  int? nonWorkingIncome;
  int? levelIncome;
  String? rank;
  int? totalIncome;
  int? todayTotalIncome;
  int? totalRechargeIncome;
  int? totalBbpsIncome;
  int? totalAepsIncome;
  int? totalPoolIncome;
  String? systemMessage;
  String? systemInfo;
  String? systemWarning;
  List<TestimonialList>? testimonialList;
  SiteData? siteData;
  int? fiveDirectAboveMember;
  int? totalMembers;
  int? totalPaidMembers;
  int? totalPaidMembers2;
  int? totalUnpaidMembers;

  DashBoardDataModelData({
    this.metaTitle,
    this.metaKeywords,
    this.metaDescription,
    this.siteUrl,
    this.loggedUser,
    this.directIncome,
    this.activationIncome,
    this.nonWorkingIncome,
    this.levelIncome,
    this.rank,
    this.totalIncome,
    this.todayTotalIncome,
    this.totalRechargeIncome,
    this.totalBbpsIncome,
    this.totalAepsIncome,
    this.totalPoolIncome,
    this.systemMessage,
    this.systemInfo,
    this.systemWarning,
    this.testimonialList,
    this.siteData,
    this.fiveDirectAboveMember,
    this.totalMembers,
    this.totalPaidMembers,
    this.totalPaidMembers2,
    this.totalUnpaidMembers,
  });

  DashBoardDataModelData.fromJson(Map<String, dynamic> json) {
    metaTitle = json['meta_title'];
    metaKeywords = json['meta_keywords'];
    metaDescription = json['meta_description'];
    siteUrl = json['site_url'];
    loggedUser =
    json['loggedUser'] != null ? LoggedUser.fromJson(json['loggedUser']) : null;
    directIncome = _toInt(json['direct_income']);
    activationIncome = _toInt(json['activation_income']);
    nonWorkingIncome = _toInt(json['non_working_income']);
    levelIncome = _toInt(json['level_income']);
    rank = json['rank'];
    totalIncome = _toInt(json['total_income']);
    todayTotalIncome = _toInt(json['today_total_income']);
    totalRechargeIncome = _toInt(json['total_recharge_income']);
    totalBbpsIncome = _toInt(json['total_bbps_income']);
    totalAepsIncome = _toInt(json['total_aeps_income']);
    totalPoolIncome = _toInt(json['total_pool_income']);
    systemMessage = json['system_message'];
    systemInfo = json['system_info'];
    systemWarning = json['system_warning'];
    testimonialList = (json['testimonialList'] as List?)
        ?.map((v) => TestimonialList.fromJson(v))
        .toList();
    siteData = json['siteData'] != null ? SiteData.fromJson(json['siteData']) : null;
    fiveDirectAboveMember = _toInt(json['five_direct_above_member']);
    totalMembers = _toInt(json['total_members']);
    totalPaidMembers = _toInt(json['total_paid_members']);
    totalPaidMembers2 = _toInt(json['total_paid_members2']);
    totalUnpaidMembers = _toInt(json['total_unpaid_members']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['meta_title'] = metaTitle;
    data['meta_keywords'] = metaKeywords;
    data['meta_description'] = metaDescription;
    data['site_url'] = siteUrl;
    if (loggedUser != null) {
      data['loggedUser'] = loggedUser!.toJson();
    }
    data['direct_income'] = directIncome;
    data['activation_income'] = activationIncome;
    data['non_working_income'] = nonWorkingIncome;
    data['level_income'] = levelIncome;
    data['rank'] = rank;
    data['total_income'] = totalIncome;
    data['today_total_income'] = todayTotalIncome;
    data['total_recharge_income'] = totalRechargeIncome;
    data['total_bbps_income'] = totalBbpsIncome;
    data['total_aeps_income'] = totalAepsIncome;
    data['total_pool_income'] = totalPoolIncome;
    data['system_message'] = systemMessage;
    data['system_info'] = systemInfo;
    data['system_warning'] = systemWarning;
    if (testimonialList != null) {
      data['testimonialList'] = testimonialList!.map((v) => v.toJson()).toList();
    }
    if (siteData != null) {
      data['siteData'] = siteData!.toJson();
    }
    data['five_direct_above_member'] = fiveDirectAboveMember;
    data['total_members'] = totalMembers;
    data['total_paid_members'] = totalPaidMembers;
    data['total_paid_members2'] = totalPaidMembers2;
    data['total_unpaid_members'] = totalUnpaidMembers;
    return data;
  }

  int? _toInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}

class LoggedUser {
  String? id;
  String? roleId;
  dynamic forView;
  String? userCode;
  dynamic userCodeNo;
  String? name;
  String? username;
  String? password;
  String? decodePassword;
  String? transactionPassword;
  String? decodedTransactionPassword;
  String? email;
  String? mobile;
  String? isActive;
  String? isVerified;
  String? kycStatus;
  String? walletBalance;
  String? reserveWalletBalance;
  String? rechargeBalance;
  String? tdsBalance;
  String? serviceBalance;
  String? loanBalance;
  String? aepsWalletBalance;
  String? commisionWalletBalance;
  String? pointWalletBalance;
  String? lastTotalLeftBusiness;
  String? lastTotalRightBusiness;
  String? binaryLeftForward;
  String? binaryRightForward;
  dynamic cmPoints;
  String? incomeStatus;
  String? paidStatus;
  String? currentPackageId;
  String? currentLevelId;
  String? currentRank;
  String? firmName;
  String? address;
  String? zipCode;
  String? gstNo;
  dynamic countryId;
  dynamic stateId;
  dynamic photo;
  String? isApiUser;
  dynamic dmrCustomerId;
  String? createdBy;
  String? created;
  String? updated;
  dynamic otp;
  String? fcmId;
  dynamic deviceId;
  String? isOtpExpired;
  String? aepsStatus;
  String? iciciAepsStatus;
  String? newAepsStatus;
  String? superMerchantId;
  String? isUpiActive;
  String? isRoiActive;
  String? vpaId;
  String? isLevelIncomeActive;
  dynamic qrUniqueId;
  String? isWalletQrActive;
  String? postData;
  String? isCyrusQrActive;
  dynamic cyrusQrOutletId;
  dynamic cyrusUpiId;
  dynamic franchiseType;
  dynamic franchiseStateId;
  dynamic franchiseDistrictId;
  dynamic franchiseBlockId;
  dynamic franchiseUserId;
  dynamic franchisePaidFees;
  dynamic memberLimit;
  String? totalOpenLevel;
  String? isMainWalletBlock;
  String? isFundRequest;
  String? isRoyalty;
  String? isHold;

  LoggedUser(
      {this.id,
        this.roleId,
        this.forView,
        this.userCode,
        this.userCodeNo,
        this.name,
        this.username,
        this.password,
        this.decodePassword,
        this.transactionPassword,
        this.decodedTransactionPassword,
        this.email,
        this.mobile,
        this.isActive,
        this.isVerified,
        this.kycStatus,
        this.walletBalance,
        this.reserveWalletBalance,
        this.rechargeBalance,
        this.tdsBalance,
        this.serviceBalance,
        this.loanBalance,
        this.aepsWalletBalance,
        this.commisionWalletBalance,
        this.pointWalletBalance,
        this.lastTotalLeftBusiness,
        this.lastTotalRightBusiness,
        this.binaryLeftForward,
        this.binaryRightForward,
        this.cmPoints,
        this.incomeStatus,
        this.paidStatus,
        this.currentPackageId,
        this.currentLevelId,
        this.currentRank,
        this.firmName,
        this.address,
        this.zipCode,
        this.gstNo,
        this.countryId,
        this.stateId,
        this.photo,
        this.isApiUser,
        this.dmrCustomerId,
        this.createdBy,
        this.created,
        this.updated,
        this.otp,
        this.fcmId,
        this.deviceId,
        this.isOtpExpired,
        this.aepsStatus,
        this.iciciAepsStatus,
        this.newAepsStatus,
        this.superMerchantId,
        this.isUpiActive,
        this.isRoiActive,
        this.vpaId,
        this.isLevelIncomeActive,
        this.qrUniqueId,
        this.isWalletQrActive,
        this.postData,
        this.isCyrusQrActive,
        this.cyrusQrOutletId,
        this.cyrusUpiId,
        this.franchiseType,
        this.franchiseStateId,
        this.franchiseDistrictId,
        this.franchiseBlockId,
        this.franchiseUserId,
        this.franchisePaidFees,
        this.memberLimit,
        this.totalOpenLevel,
        this.isMainWalletBlock,
        this.isFundRequest,
        this.isRoyalty,
        this.isHold});

  LoggedUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    roleId = json['role_id'];
    forView = json['for_view'];
    userCode = json['user_code'];
    userCodeNo = json['user_code_no'];
    name = json['name'];
    username = json['username'];
    password = json['password'];
    decodePassword = json['decode_password'];
    transactionPassword = json['transaction_password'];
    decodedTransactionPassword = json['decoded_transaction_password'];
    email = json['email'];
    mobile = json['mobile'];
    isActive = json['is_active'];
    isVerified = json['is_verified'];
    kycStatus = json['kyc_status'];
    walletBalance = json['wallet_balance'];
    reserveWalletBalance = json['reserve_wallet_balance'];
    rechargeBalance = json['recharge_balance'];
    tdsBalance = json['tds_balance'];
    serviceBalance = json['service_balance'];
    loanBalance = json['loan_balance'];
    aepsWalletBalance = json['aeps_wallet_balance'];
    commisionWalletBalance = json['commision_wallet_balance'];
    pointWalletBalance = json['point_wallet_balance'];
    lastTotalLeftBusiness = json['last_total_left_business'];
    lastTotalRightBusiness = json['last_total_right_business'];
    binaryLeftForward = json['binary_left_forward'];
    binaryRightForward = json['binary_right_forward'];
    cmPoints = json['cm_points'];
    incomeStatus = json['income_status'];
    paidStatus = json['paid_status'];
    currentPackageId = json['current_package_id'];
    currentLevelId = json['current_level_id'];
    currentRank = json['current_rank'];
    firmName = json['firm_name'];
    address = json['address'];
    zipCode = json['zip_code'];
    gstNo = json['gst_no'];
    countryId = json['country_id'];
    stateId = json['state_id'];
    photo = json['photo'];
    isApiUser = json['is_api_user'];
    dmrCustomerId = json['dmr_customer_id'];
    createdBy = json['created_by'];
    created = json['created'];
    updated = json['updated'];
    otp = json['otp'];
    fcmId = json['fcm_id'];
    deviceId = json['device_id'];
    isOtpExpired = json['is_otp_expired'];
    aepsStatus = json['aeps_status'];
    iciciAepsStatus = json['icici_aeps_status'];
    newAepsStatus = json['new_aeps_status'];
    superMerchantId = json['super_merchant_id'];
    isUpiActive = json['is_upi_active'];
    isRoiActive = json['is_roi_active'];
    vpaId = json['vpa_id'];
    isLevelIncomeActive = json['is_level_income_active'];
    qrUniqueId = json['qr_unique_id'];
    isWalletQrActive = json['is_wallet_qr_active'];
    postData = json['post_data'];
    isCyrusQrActive = json['is_cyrus_qr_active'];
    cyrusQrOutletId = json['cyrus_qr_outlet_id'];
    cyrusUpiId = json['cyrus_upi_id'];
    franchiseType = json['franchise_type'];
    franchiseStateId = json['franchise_state_id'];
    franchiseDistrictId = json['franchise_district_id'];
    franchiseBlockId = json['franchise_block_id'];
    franchiseUserId = json['franchise_user_id'];
    franchisePaidFees = json['franchise_paid_fees'];
    memberLimit = json['member_limit'];
    totalOpenLevel = json['total_open_level'];
    isMainWalletBlock = json['is_main_wallet_block'];
    isFundRequest = json['is_fund_request'];
    isRoyalty = json['is_royalty'];
    isHold = json['is_hold'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['role_id'] = roleId;
    data['for_view'] = forView;
    data['user_code'] = userCode;
    data['user_code_no'] = userCodeNo;
    data['name'] = name;
    data['username'] = username;
    data['password'] = password;
    data['decode_password'] = decodePassword;
    data['transaction_password'] = transactionPassword;
    data['decoded_transaction_password'] = decodedTransactionPassword;
    data['email'] = email;
    data['mobile'] = mobile;
    data['is_active'] = isActive;
    data['is_verified'] = isVerified;
    data['kyc_status'] = kycStatus;
    data['wallet_balance'] = walletBalance;
    data['reserve_wallet_balance'] = reserveWalletBalance;
    data['recharge_balance'] = rechargeBalance;
    data['tds_balance'] = tdsBalance;
    data['service_balance'] = serviceBalance;
    data['loan_balance'] = loanBalance;
    data['aeps_wallet_balance'] = aepsWalletBalance;
    data['commision_wallet_balance'] = commisionWalletBalance;
    data['point_wallet_balance'] = pointWalletBalance;
    data['last_total_left_business'] = lastTotalLeftBusiness;
    data['last_total_right_business'] = lastTotalRightBusiness;
    data['binary_left_forward'] = binaryLeftForward;
    data['binary_right_forward'] = binaryRightForward;
    data['cm_points'] = cmPoints;
    data['income_status'] = incomeStatus;
    data['paid_status'] = paidStatus;
    data['current_package_id'] = currentPackageId;
    data['current_level_id'] = currentLevelId;
    data['current_rank'] = currentRank;
    data['firm_name'] = firmName;
    data['address'] = address;
    data['zip_code'] = zipCode;
    data['gst_no'] = gstNo;
    data['country_id'] = countryId;
    data['state_id'] = stateId;
    data['photo'] = photo;
    data['is_api_user'] = isApiUser;
    data['dmr_customer_id'] = dmrCustomerId;
    data['created_by'] = createdBy;
    data['created'] = created;
    data['updated'] = updated;
    data['otp'] = otp;
    data['fcm_id'] = fcmId;
    data['device_id'] = deviceId;
    data['is_otp_expired'] = isOtpExpired;
    data['aeps_status'] = aepsStatus;
    data['icici_aeps_status'] = iciciAepsStatus;
    data['new_aeps_status'] = newAepsStatus;
    data['super_merchant_id'] = superMerchantId;
    data['is_upi_active'] = isUpiActive;
    data['is_roi_active'] = isRoiActive;
    data['vpa_id'] = vpaId;
    data['is_level_income_active'] = isLevelIncomeActive;
    data['qr_unique_id'] = qrUniqueId;
    data['is_wallet_qr_active'] = isWalletQrActive;
    data['post_data'] = postData;
    data['is_cyrus_qr_active'] = isCyrusQrActive;
    data['cyrus_qr_outlet_id'] = cyrusQrOutletId;
    data['cyrus_upi_id'] = cyrusUpiId;
    data['franchise_type'] = franchiseType;
    data['franchise_state_id'] = franchiseStateId;
    data['franchise_district_id'] = franchiseDistrictId;
    data['franchise_block_id'] = franchiseBlockId;
    data['franchise_user_id'] = franchiseUserId;
    data['franchise_paid_fees'] = franchisePaidFees;
    data['member_limit'] = memberLimit;
    data['total_open_level'] = totalOpenLevel;
    data['is_main_wallet_block'] = isMainWalletBlock;
    data['is_fund_request'] = isFundRequest;
    data['is_royalty'] = isRoyalty;
    data['is_hold'] = isHold;
    return data;
  }
}

class TestimonialList {
  String? id;
  String? profileImage;
  String? name;
  String? city;
  String? country;
  String? message;
  String? createdAt;

  TestimonialList(
      {this.id,
        this.profileImage,
        this.name,
        this.city,
        this.country,
        this.message,
        this.createdAt});

  TestimonialList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    profileImage = json['profile_image'];
    name = json['name'];
    city = json['city'];
    country = json['country'];
    message = json['message'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['profile_image'] = profileImage;
    data['name'] = name;
    data['city'] = city;
    data['country'] = country;
    data['message'] = message;
    data['created_at'] = createdAt;
    return data;
  }
}

class SiteData {
  String? id;
  String? emailId;
  String? consumerNo;
  String? customerNo;
  String? cinNo;
  String? address;
  String? companyName;
  String? panNumber;
  String? gstNumber;
  String? logo;
  String? instagramUrl;
  String? facebookUrl;
  String? twitterUrl;
  String? linkedinUrl;
  String? whatsappUrl;
  String? telegramUrl;
  String? youtubeUrl;
  String? copyrightMsg;
  String? workingHour;
  String? popupBanner;
  String? isPopupActive;

  SiteData({
    this.id,
    this.emailId,
    this.consumerNo,
    this.customerNo,
    this.cinNo,
    this.address,
    this.companyName,
    this.panNumber,
    this.gstNumber,
    this.logo,
    this.instagramUrl,
    this.facebookUrl,
    this.twitterUrl,
    this.linkedinUrl,
    this.whatsappUrl,
    this.telegramUrl,
    this.youtubeUrl,
    this.copyrightMsg,
    this.workingHour,
    this.popupBanner,
    this.isPopupActive,
  });

  SiteData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    emailId = json['email_id'];
    consumerNo = json['consumer_no'];
    customerNo = json['customer_no'];
    cinNo = json['cin_no'];
    address = json['address'];
    companyName = json['company_name'];
    panNumber = json['pan_number'];
    gstNumber = json['gst_number'];
    logo = json['logo'];
    instagramUrl = json['instagram_url'];
    facebookUrl = json['facebook_url'];
    twitterUrl = json['twitter_url'];
    linkedinUrl = json['linkedin_url'];
    whatsappUrl = json['whatsapp_url'];
    telegramUrl = json['telegram_url'];
    youtubeUrl = json['youtube_url'];
    copyrightMsg = json['copyright_msg'];
    workingHour = json['working_hour'];
    popupBanner = json['popup_banner'];
    isPopupActive = json['is_popup_active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['email_id'] = emailId;
    data['consumer_no'] = consumerNo;
    data['customer_no'] = customerNo;
    data['cin_no'] = cinNo;
    data['address'] = address;
    data['company_name'] = companyName;
    data['pan_number'] = panNumber;
    data['gst_number'] = gstNumber;
    data['logo'] = logo;
    data['instagram_url'] = instagramUrl;
    data['facebook_url'] = facebookUrl;
    data['twitter_url'] = twitterUrl;
    data['linkedin_url'] = linkedinUrl;
    data['whatsapp_url'] = whatsappUrl;
    data['telegram_url'] = telegramUrl;
    data['youtube_url'] = youtubeUrl;
    data['copyright_msg'] = copyrightMsg;
    data['working_hour'] = workingHour;
    data['popup_banner'] = popupBanner;
    data['is_popup_active'] = isPopupActive;
    return data;
  }
}
