import 'package:connectivity_plus/connectivity_plus.dart';

/// Network connectivity information service
abstract class NetworkInfo {
  /// Check if device is connected to internet
  Future<bool> get isConnected;

  /// Get current connectivity status
  Future<ConnectivityResult> get connectionStatus;

  /// Stream of connectivity changes
  Stream<List<ConnectivityResult>> get onConnectivityChanged;
}

/// Implementation of network info using connectivity_plus
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfoImpl(this._connectivity);

  @override
  Future<bool> get isConnected async {
    final connectivityResults = await _connectivity.checkConnectivity();
    return connectivityResults
        .any((result) => result != ConnectivityResult.none);
  }

  @override
  Future<ConnectivityResult> get connectionStatus async {
    final connectivityResults = await _connectivity.checkConnectivity();

    // Return the first non-none result, or none if all are none
    for (final result in connectivityResults) {
      if (result != ConnectivityResult.none) {
        return result;
      }
    }

    return ConnectivityResult.none;
  }

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged;
  }
}
