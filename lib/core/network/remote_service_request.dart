import '../typedefs/json.dart';

/// the basic form factor for the request
class RemoteServiceRequest {
  final String endpoint;
  final JSON body;

  const RemoteServiceRequest({
    required this.endpoint,
    JSON? body,
  }) : body = body ?? const {};
}

class MultiPartRequest extends RemoteServiceRequest {
  final String filePath;

  const MultiPartRequest(
      {required super.endpoint, required this.filePath, super.body});
}
