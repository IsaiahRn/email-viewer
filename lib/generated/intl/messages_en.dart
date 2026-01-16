// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("View Email"),
    "attachment": MessageLookupByLibrary.simpleMessage("Attachment"),
    "attachmentHidden": MessageLookupByLibrary.simpleMessage(
      "Attachment failed verification and was not displayed.",
    ),
    "body": MessageLookupByLibrary.simpleMessage("Body"),
    "display_mode_dark": MessageLookupByLibrary.simpleMessage("Dark mode"),
    "display_mode_light": MessageLookupByLibrary.simpleMessage("Light mode"),
    "display_mode_system": MessageLookupByLibrary.simpleMessage(
      "System settings mode",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "errorBody": MessageLookupByLibrary.simpleMessage(
      "Unable to load or decode the email. Please try again.",
    ),
    "errorTitle": MessageLookupByLibrary.simpleMessage("Something went wrong"),
    "french": MessageLookupByLibrary.simpleMessage("Français"),
    "imageDecodeError": MessageLookupByLibrary.simpleMessage(
      "Image decode error",
    ),
    "inbox": MessageLookupByLibrary.simpleMessage("Inbox"),
    "kinyarwanda": MessageLookupByLibrary.simpleMessage("Kinyarwanda"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading email…"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "sender": MessageLookupByLibrary.simpleMessage("Sender"),
    "subject": MessageLookupByLibrary.simpleMessage("Subject"),
    "verificationFailed": MessageLookupByLibrary.simpleMessage(
      "Verification Failed",
    ),
    "verified": MessageLookupByLibrary.simpleMessage("Verified"),
  };
}
