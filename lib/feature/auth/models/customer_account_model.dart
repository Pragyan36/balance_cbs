class CustomerAccountModel {
  final String id;
  final int clientId;
  final bool commonAc;
  final int brId;
  final dynamic brAlias;
  final int centerId;
  final dynamic centerName;
  final int mfGrpId;
  final dynamic mfGrpName;
  final int idenId;
  final dynamic idNo;
  final int accountId;
  final String acNo;
  final String acName;
  final dynamic pAddress;
  final dynamic tAddress;
  final String addLocation;
  final dynamic contact;
  final int accountTypeId;
  final String accountTypeName;
  final int fieldOfficerId;
  final String fieldOfficerName;
  final DateTime acOpenDate;
  final int returnTypeId;
  final dynamic returnType;
  final int rateOfReturn;
  final int postFreq;
  final int colAmt;
  final int balance;
  final int instAmt;
  final String balDate;
  final int dueAmt;
  final DateTime maturityDate;
  final DateTime pbCheckDate;
  final bool closedStatus;
  final bool status;
  final dynamic remarks;
  final int insertUser;
  final DateTime insertDate;
  final int editUser;
  final DateTime editDate;

  CustomerAccountModel({
    required this.id,
    required this.clientId,
    required this.commonAc,
    required this.brId,
    required this.brAlias,
    required this.centerId,
    required this.centerName,
    required this.mfGrpId,
    required this.mfGrpName,
    required this.idenId,
    required this.idNo,
    required this.accountId,
    required this.acNo,
    required this.acName,
    required this.pAddress,
    required this.tAddress,
    required this.addLocation,
    required this.contact,
    required this.accountTypeId,
    required this.accountTypeName,
    required this.fieldOfficerId,
    required this.fieldOfficerName,
    required this.acOpenDate,
    required this.returnTypeId,
    required this.returnType,
    required this.rateOfReturn,
    required this.postFreq,
    required this.colAmt,
    required this.balance,
    required this.instAmt,
    required this.balDate,
    required this.dueAmt,
    required this.maturityDate,
    required this.pbCheckDate,
    required this.closedStatus,
    required this.status,
    required this.remarks,
    required this.insertUser,
    required this.insertDate,
    required this.editUser,
    required this.editDate,
  });

  factory CustomerAccountModel.fromJson(Map<String, dynamic> json) =>
      CustomerAccountModel(
        id: json["id"],
        clientId: json["client_id"],
        commonAc: json["common_ac"],
        brId: json["br_id"],
        brAlias: json["br_alias"],
        centerId: json["center_id"],
        centerName: json["center_name"],
        mfGrpId: json["mf_grp_id"],
        mfGrpName: json["mf_grp_name"],
        idenId: json["iden_id"],
        idNo: json["id_no"],
        accountId: json["account_id"],
        acNo: json["ac_no"],
        acName: json["ac_name"],
        pAddress: json["p_address"],
        tAddress: json["t_address"],
        addLocation: json["add_location"],
        contact: json["contact"],
        accountTypeId: json["account_type_id"],
        accountTypeName: json["account_type_name"],
        fieldOfficerId: json["field_officer_id"],
        fieldOfficerName: json["field_officer_name"] ?? "",
        acOpenDate: DateTime.parse(json["ac_open_date"]),
        returnTypeId: json["return_type_id"],
        returnType: json["return_type"],
        rateOfReturn: json["rate_of_return"],
        postFreq: json["post_freq"],
        colAmt: json["col_amt"],
        balance: json["balance"],
        instAmt: json["inst_amt"],
        balDate: json["bal_date"],
        dueAmt: json["due_amt"],
        maturityDate: DateTime.parse(json["maturity_date"]),
        pbCheckDate: DateTime.parse(json["pb_check_date"]),
        closedStatus: json["closed_status"],
        status: json["status"],
        remarks: json["remarks"],
        insertUser: json["insert_user"],
        insertDate: DateTime.parse(json["insert_date"]),
        editUser: json["edit_user"],
        editDate: DateTime.parse(json["edit_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "client_id": clientId,
        "common_ac": commonAc,
        "br_id": brId,
        "br_alias": brAlias,
        "center_id": centerId,
        "center_name": centerName,
        "mf_grp_id": mfGrpId,
        "mf_grp_name": mfGrpName,
        "iden_id": idenId,
        "id_no": idNo,
        "account_id": accountId,
        "ac_no": acNo,
        "ac_name": acName,
        "p_address": pAddress,
        "t_address": tAddress,
        "add_location": addLocation,
        "contact": contact,
        "account_type_id": accountTypeId,
        "account_type_name": accountTypeName,
        "field_officer_id": fieldOfficerId,
        "field_officer_name": fieldOfficerName,
        "ac_open_date":
            "${acOpenDate.year.toString().padLeft(4, '0')}-${acOpenDate.month.toString().padLeft(2, '0')}-${acOpenDate.day.toString().padLeft(2, '0')}",
        "return_type_id": returnTypeId,
        "return_type": returnType,
        "rate_of_return": rateOfReturn,
        "post_freq": postFreq,
        "col_amt": colAmt,
        "balance": balance,
        "inst_amt": instAmt,
        "bal_date": balDate,
        "due_amt": dueAmt,
        "maturity_date":
            "${maturityDate.year.toString().padLeft(4, '0')}-${maturityDate.month.toString().padLeft(2, '0')}-${maturityDate.day.toString().padLeft(2, '0')}",
        "pb_check_date":
            "${pbCheckDate.year.toString().padLeft(4, '0')}-${pbCheckDate.month.toString().padLeft(2, '0')}-${pbCheckDate.day.toString().padLeft(2, '0')}",
        "closed_status": closedStatus,
        "status": status,
        "remarks": remarks,
        "insert_user": insertUser,
        "insert_date": insertDate.toIso8601String(),
        "edit_user": editUser,
        "edit_date": editDate.toIso8601String(),
      };
}
