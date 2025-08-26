import 'remote_service_request.dart';
import 'remote_service_response.dart';

/// The remote service contract
/// Defines essential remote service functionalities
abstract class BaseRemoteService {
  Future<RemoteServiceResponse> get(RemoteServiceRequest request);

  Future<RemoteServiceResponse> post(RemoteServiceRequest request);

  Future<RemoteServiceResponse> patch(RemoteServiceRequest request);

  Future<RemoteServiceResponse> delete(RemoteServiceRequest request);

  /// for uploading files
  Future<RemoteServiceResponse> postMultiPart(MultiPartRequest request);
}
