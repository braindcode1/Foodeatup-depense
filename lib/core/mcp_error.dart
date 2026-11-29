/// Erreur rendue par le serveur MCP (ou le réseau), dite en français au restaurateur.
class McpException implements Exception {
  McpException(this.rawMessage, {this.status, this.code});

  final String rawMessage;
  final int? status;
  final int? code;

  bool get unauthorized => status == 401;
  bool get network => status == 0;

  /// Message à afficher : celui du serveur quand il est lisible, sinon un texte clair selon le cas.
  String get message {
    switch (status) {
      case 0:
        return 'Pas de connexion. Vérifiez le réseau puis réessayez.';
      case 401:
        return 'Votre session a expiré. Reconnectez-vous.';
      case 402:
        return _ouDefaut('Cette fonction n\'est pas incluse dans votre offre FoodEatUp.');
      case 403:
        return _ouDefaut('Votre compte n\'a pas le droit de faire cette action.');
      case 404:
        return _ouDefaut('Introuvable : l\'élément a peut-être été supprimé.');
      case 409:
        return _ouDefaut('Action impossible dans l\'état actuel.');
      case 429:
        return 'Trop de demandes d\'un coup. Patientez une minute.';
    }
    if (status != null && status! >= 500) return 'Le serveur FoodEatUp ne répond pas pour le moment. Réessayez plus tard.';
    return _ouDefaut('Une erreur est survenue. Réessayez.');
  }

  String _ouDefaut(String defaut) {
    final m = rawMessage.trim();
    // Messages techniques (Laravel, SQL) : jamais montrés tels quels.
    if (m.isEmpty || m.contains('No query results') || m.contains('SQLSTATE') || m.contains('Exception')) {
      return defaut;
    }
    return m.replaceFirst(RegExp(r'^Resource not found:\s*'), '');
  }

  @override
  String toString() => 'McpException($status, $code): $rawMessage';
}
