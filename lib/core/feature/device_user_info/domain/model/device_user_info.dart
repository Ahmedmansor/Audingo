class DeviceUserInfo {
  DeviceUserInfo({
    required this.clientInfo,
    required this.deviceInfo,
  });

  ClientInfo? clientInfo;
  DeviceInfo? deviceInfo;

  DeviceUserInfo.fromJson(Map<String, dynamic> json) {
    clientInfo = ClientInfo.fromJson(json['clientInfo']);
    deviceInfo = DeviceInfo.fromJson(json['deviceInfo']);
  }

  Map<String, dynamic> toJson() {
    return {
      if (clientInfo != null) 'clientInfo': clientInfo!.toJson(),
      if (deviceInfo != null) 'deviceInfo': deviceInfo!.toJson(),
    };
  }
}

class ClientInfo {
  ClientInfo(
      {this.packageName,
      this.platform,
      this.mode,
      this.versionName,
      this.versionCode,
      this.versionUpdate,
      this.version,
      this.platformName});

  String? packageName;
  String? platform;
  String? mode;
  String? versionName;
  String? versionCode;
  bool? versionUpdate;
  Version? version;
  String? platformName;

  ClientInfo.fromJson(Map<String, dynamic> json) {
    packageName = json['packageName'];
    platform = json['platform'];
    mode = json['mode'];
    versionName = json['versionName'];
    versionCode = json['versionCode'];
    versionUpdate = json['versionUpdate'];
    platformName = json['platformName'];
    version = Version.fromJson(json['version']);
  }

  Map<String, dynamic> toJson() {
    return {
      'packageName': packageName,
      'platform': platform,
      'mode': mode,
      'versionName': versionName,
      'versionCode': versionCode,
      'versionUpdate': versionUpdate,
      'platformName': platformName,
      if (version != null) 'version': version!.toJson(),
    };
  }
}

class Version {
  Version({
    this.major,
    this.minor,
    this.build,
  });

  String? major;
  String? minor;
  String? build;

  Version.fromJson(Map<String, dynamic> json) {
    major = json['major'];
    minor = json['minor'];
    build = json['build'];
  }

  Map<String, dynamic> toJson() {
    return {
      'major': major,
      'minor': minor,
      'build': build,
    };
  }
}

class DeviceInfo {
  DeviceInfo({
    this.name,
    this.imei,
    this.networkType,
    this.manufacturer,
    this.model,
    this.platformVersion,
    this.odi,
    this.vdi,
    this.topicsToken,
  });

  String? name;
  String? imei;
  String? manufacturer;
  String? model;
  String? platformVersion;
  String? odi;
  String? vdi;
  int? networkType;
  TopicsToken? topicsToken;

  DeviceInfo.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    imei = json['imei'];
    networkType = json['networkType'];
    manufacturer = json['manufacturer'];
    model = json['model'];
    platformVersion = json['platformVersion'];
    odi = json['odi'];
    vdi = json['vdi'];
    if (json['topicsToken'] != null) {
      topicsToken = TopicsToken.fromJson(json['topicsToken']);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'imei': imei,
      'networkType': networkType,
      'manufacturer': manufacturer,
      'model': model,
      'platformVersion': platformVersion,
      'odi': odi,
      'vdi': vdi,
      if (topicsToken != null) 'topicsToken': topicsToken!.toJson(),
    };
  }
}

class TopicsToken {
  TopicsToken({required this.registrationId});

  late final String registrationId;

  TopicsToken.fromJson(Map<String, dynamic> json) {
    registrationId = json['registrationId'];
  }

  Map<String, dynamic> toJson() {
    return {
      'registrationId': registrationId,
    };
  }
}
