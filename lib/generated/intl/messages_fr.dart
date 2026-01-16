// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'fr';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("Afficher l’e-mail"),
    "attachment": MessageLookupByLibrary.simpleMessage("Pièce jointe"),
    "attachmentHidden": MessageLookupByLibrary.simpleMessage(
      "La pièce jointe n’a pas été affichée (échec de vérification).",
    ),
    "body": MessageLookupByLibrary.simpleMessage("Corps"),
    "display_mode_dark": MessageLookupByLibrary.simpleMessage("Mode sombre"),
    "display_mode_light": MessageLookupByLibrary.simpleMessage("Mode lumineux"),
    "display_mode_system": MessageLookupByLibrary.simpleMessage(
      "Mode de configuration du système",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "errorBody": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger ou de décoder l’email. Veuillez réessayer.",
    ),
    "errorTitle": MessageLookupByLibrary.simpleMessage(
      "Une erreur s’est produite",
    ),
    "french": MessageLookupByLibrary.simpleMessage("Français"),
    "imageDecodeError": MessageLookupByLibrary.simpleMessage(
      "Erreur de décodage de l’image",
    ),
    "inbox": MessageLookupByLibrary.simpleMessage("Boîte de réception"),
    "kinyarwanda": MessageLookupByLibrary.simpleMessage("Kinyarwanda"),
    "loading": MessageLookupByLibrary.simpleMessage("Chargement de l’e-mail…"),
    "retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "sender": MessageLookupByLibrary.simpleMessage("Expéditeur"),
    "subject": MessageLookupByLibrary.simpleMessage("Objet"),
    "verificationFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la vérification",
    ),
    "verified": MessageLookupByLibrary.simpleMessage("Vérifié"),
  };
}
