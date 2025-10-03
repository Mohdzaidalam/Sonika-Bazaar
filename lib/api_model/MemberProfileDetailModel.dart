class MemberProfileDetailsModel {
  bool? status;
  String? message;
  MemberProfileDetailsModelData? data;

  MemberProfileDetailsModel({this.status, this.message, this.data});

  MemberProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new MemberProfileDetailsModelData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class MemberProfileDetailsModelData {
  User? user;
  Address? address;

  MemberProfileDetailsModelData({this.user, this.address});

  MemberProfileDetailsModelData.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    return data;
  }
}

class User {
  String? id;
  String? roleId;
  String? forView;
  String? userCode;
  String? userCodeNo;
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
  String? cmPoints;
  String? incomeStatus;
  String? paidStatus;
  String? currentPackageId;
  String? currentLevelId;
  String? currentRank;
  String? firmName;
  String? address;
  String? zipCode;
  String? gstNo;
  String? countryId;
  String? stateId;
  String? photo;
  String? isApiUser;
  String? dmrCustomerId;
  String? createdBy;
  String? created;
  String? updated;
  String? otp;
  String? fcmId;
  String? deviceId;
  String? isOtpExpired;
  String? aepsStatus;
  String? iciciAepsStatus;
  String? newAepsStatus;
  String? superMerchantId;
  String? isUpiActive;
  String? isRoiActive;
  String? vpaId;
  String? isLevelIncomeActive;
  String? qrUniqueId;
  String? isWalletQrActive;
  String? postData;
  String? isCyrusQrActive;
  String? cyrusQrOutletId;
  String? cyrusUpiId;
  String? franchiseType;
  String? franchiseStateId;
  String? franchiseDistrictId;
  String? franchiseBlockId;
  String? franchiseUserId;
  String? franchisePaidFees;
  String? memberLimit;
  String? totalOpenLevel;
  String? isMainWalletBlock;
  String? isFundRequest;
  String? isRoyalty;
  String? isHold;

  User(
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

  User.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['role_id'] = this.roleId;
    data['for_view'] = this.forView;
    data['user_code'] = this.userCode;
    data['user_code_no'] = this.userCodeNo;
    data['name'] = this.name;
    data['username'] = this.username;
    data['password'] = this.password;
    data['decode_password'] = this.decodePassword;
    data['transaction_password'] = this.transactionPassword;
    data['decoded_transaction_password'] = this.decodedTransactionPassword;
    data['email'] = this.email;
    data['mobile'] = this.mobile;
    data['is_active'] = this.isActive;
    data['is_verified'] = this.isVerified;
    data['kyc_status'] = this.kycStatus;
    data['wallet_balance'] = this.walletBalance;
    data['reserve_wallet_balance'] = this.reserveWalletBalance;
    data['recharge_balance'] = this.rechargeBalance;
    data['tds_balance'] = this.tdsBalance;
    data['service_balance'] = this.serviceBalance;
    data['loan_balance'] = this.loanBalance;
    data['aeps_wallet_balance'] = this.aepsWalletBalance;
    data['commision_wallet_balance'] = this.commisionWalletBalance;
    data['point_wallet_balance'] = this.pointWalletBalance;
    data['last_total_left_business'] = this.lastTotalLeftBusiness;
    data['last_total_right_business'] = this.lastTotalRightBusiness;
    data['binary_left_forward'] = this.binaryLeftForward;
    data['binary_right_forward'] = this.binaryRightForward;
    data['cm_points'] = this.cmPoints;
    data['income_status'] = this.incomeStatus;
    data['paid_status'] = this.paidStatus;
    data['current_package_id'] = this.currentPackageId;
    data['current_level_id'] = this.currentLevelId;
    data['current_rank'] = this.currentRank;
    data['firm_name'] = this.firmName;
    data['address'] = this.address;
    data['zip_code'] = this.zipCode;
    data['gst_no'] = this.gstNo;
    data['country_id'] = this.countryId;
    data['state_id'] = this.stateId;
    data['photo'] = this.photo;
    data['is_api_user'] = this.isApiUser;
    data['dmr_customer_id'] = this.dmrCustomerId;
    data['created_by'] = this.createdBy;
    data['created'] = this.created;
    data['updated'] = this.updated;
    data['otp'] = this.otp;
    data['fcm_id'] = this.fcmId;
    data['device_id'] = this.deviceId;
    data['is_otp_expired'] = this.isOtpExpired;
    data['aeps_status'] = this.aepsStatus;
    data['icici_aeps_status'] = this.iciciAepsStatus;
    data['new_aeps_status'] = this.newAepsStatus;
    data['super_merchant_id'] = this.superMerchantId;
    data['is_upi_active'] = this.isUpiActive;
    data['is_roi_active'] = this.isRoiActive;
    data['vpa_id'] = this.vpaId;
    data['is_level_income_active'] = this.isLevelIncomeActive;
    data['qr_unique_id'] = this.qrUniqueId;
    data['is_wallet_qr_active'] = this.isWalletQrActive;
    data['post_data'] = this.postData;
    data['is_cyrus_qr_active'] = this.isCyrusQrActive;
    data['cyrus_qr_outlet_id'] = this.cyrusQrOutletId;
    data['cyrus_upi_id'] = this.cyrusUpiId;
    data['franchise_type'] = this.franchiseType;
    data['franchise_state_id'] = this.franchiseStateId;
    data['franchise_district_id'] = this.franchiseDistrictId;
    data['franchise_block_id'] = this.franchiseBlockId;
    data['franchise_user_id'] = this.franchiseUserId;
    data['franchise_paid_fees'] = this.franchisePaidFees;
    data['member_limit'] = this.memberLimit;
    data['total_open_level'] = this.totalOpenLevel;
    data['is_main_wallet_block'] = this.isMainWalletBlock;
    data['is_fund_request'] = this.isFundRequest;
    data['is_royalty'] = this.isRoyalty;
    data['is_hold'] = this.isHold;
    return data;
  }
}

class Address {
  String? id;
  String? userId;
  String? address;
  String? pincode;
  String? cityId;
  String? stateId;
  String? blockId;

  Address(
      {this.id,
        this.userId,
        this.address,
        this.pincode,
        this.cityId,
        this.stateId,
        this.blockId});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    address = json['address'];
    pincode = json['pincode'];
    cityId = json['city_id'];
    stateId = json['state_id'];
    blockId = json['block_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['address'] = this.address;
    data['pincode'] = this.pincode;
    data['city_id'] = this.cityId;
    data['state_id'] = this.stateId;
    data['block_id'] = this.blockId;
    return data;
  }
}
