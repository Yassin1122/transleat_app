// To parse this JSON data, do
//
//     final transleatModel = transleatModelFromJson(jsonString);

import 'dart:convert';

// هذه الدالة لا نستخدمها مباشرة مع dio، ولكن من الجيد إبقاؤها
TransleatModel transleatModelFromJson(String str) => TransleatModel.fromJson(json.decode(str));

String transleatModelToJson(TransleatModel data) => json.encode(data.toJson());

class TransleatModel {
    final ResponseData responseData;
    final bool quotaFinished;
    final dynamic mtLangSupported;
    final String responseDetails;
    final int responseStatus;
    final dynamic responderId;
    final dynamic exceptionCode;
    final List<Match> matches;

    TransleatModel({
        required this.responseData,
        required this.quotaFinished,
        required this.mtLangSupported,
        required this.responseDetails,
        required this.responseStatus,
        required this.responderId,
        required this.exceptionCode,
        required this.matches,
    });

    factory TransleatModel.fromJson(Map<String, dynamic> json) => TransleatModel(
        responseData: ResponseData.fromJson(json["responseData"]),
        quotaFinished: json["quotaFinished"],
        mtLangSupported: json["mtLangSupported"],
        responseDetails: json["responseDetails"],
        responseStatus: int.parse(json["responseStatus"].toString()), // تعديل احتياطي
        responderId: json["responderId"],
        exceptionCode: json["exception_code"],
        matches: List<Match>.from(json["matches"].map((x) => Match.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "responseData": responseData.toJson(),
        "quotaFinished": quotaFinished,
        "mtLangSupported": mtLangSupported,
        "responseDetails": responseDetails,
        "responseStatus": responseStatus,
        "responderId": responderId,
        "exception_code": exceptionCode,
        "matches": List<dynamic>.from(matches.map((x) => x.toJson())),
    };
}

class Match {
    final String id;
    final String segment;
    final String translation;
    final String source;
    final String target;
    final int quality;
    final dynamic reference;
    final int usageCount;
    final String subject;
    final String createdBy;
    final String lastUpdatedBy;
    final DateTime createDate;
    final DateTime lastUpdateDate;
    final double match;
    final int penalty;

    Match({
        required this.id,
        required this.segment,
        required this.translation,
        required this.source,
        required this.target,
        required this.quality,
        required this.reference,
        required this.usageCount,
        required this.subject,
        required this.createdBy,
        required this.lastUpdatedBy,
        required this.createDate,
        required this.lastUpdateDate,
        required this.match,
        required this.penalty,
    });

    factory Match.fromJson(Map<String, dynamic> json) => Match(
        id: json["id"].toString(),
        segment: json["segment"],
        translation: json["translation"],
        source: json["source"],
        target: json["target"],
        // --- تعديل مهم: تحويل آمن للأعداد الصحيحة ---
        quality: int.parse(json["quality"].toString()),
        reference: json["reference"],
        usageCount: int.parse(json["usage-count"].toString()),
        subject: json["subject"],
        createdBy: json["created-by"],
        lastUpdatedBy: json["last-updated-by"],
        createDate: DateTime.parse(json["create-date"]),
        lastUpdateDate: DateTime.parse(json["last-update-date"]),
        // --- تعديل مهم: تحويل آمن للأعداد العشرية ---
        match: (json["match"] as num).toDouble(),
        penalty: int.parse(json["penalty"].toString()),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "segment": segment,
        "translation": translation,
        "source": source,
        "target": target,
        "quality": quality,
        "reference": reference,
        "usage-count": usageCount,
        "subject": subject,
        "created-by": createdBy,
        "last-updated-by": lastUpdatedBy,
        "create-date": createDate.toIso8601String(),
        "last-update-date": lastUpdateDate.toIso8601String(),
        "match": match,
        "penalty": penalty,
    };
}

class ResponseData {
    final String translatedText;
    final double match;

    ResponseData({
        required this.translatedText,
        required this.match,
    });

    factory ResponseData.fromJson(Map<String, dynamic> json) => ResponseData(
        translatedText: json["translatedText"],
        // --- تعديل مهم: تحويل آمن للأعداد العشرية ---
        match: (json["match"] as num).toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "translatedText": translatedText,
        "match": match,
    };
}