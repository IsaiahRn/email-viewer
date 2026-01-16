//
//  Generated code. Do not modify.
//  Source: protos/email_message.proto
//
//  Minimal hand-included output compatible with `package:protobuf`.
//  Committed to keep the project self-contained.
//

// ignore_for_file: annotate_overrides, camel_case_types, constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields, unnecessary_const

import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

class EmailMessage extends $pb.GeneratedMessage {
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
    'EmailMessage',
    package: const $pb.PackageName('emailviewer'),
    createEmptyInstance: create,
  )
    ..aOS(1, 'senderName')
    ..aOS(2, 'senderEmailAddress')
    ..aOS(3, 'subject')
    ..aOS(4, 'body')
    ..a<$core.List<$core.int>>(5, 'attachedImage', $pb.PbFieldType.OY)
    ..aOS(6, 'bodyHash')
    ..aOS(7, 'imageHash')
    ..hasRequiredFields = false;

  EmailMessage._() : super();
  factory EmailMessage() => create();
  factory EmailMessage.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory EmailMessage.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  @$core.override
  EmailMessage clone() => EmailMessage()..mergeFromMessage(this);

  @$core.override
  EmailMessage copyWith(void Function(EmailMessage) updates) =>
      ((message) => updates(message as EmailMessage)) as EmailMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  static EmailMessage create() => EmailMessage._();
  EmailMessage createEmptyInstance() => create();
  static $pb.PbList<EmailMessage> createRepeated() =>
      $pb.PbList<EmailMessage>();
  static EmailMessage? _defaultInstance;
  static EmailMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EmailMessage>(create);

  @$pb.TagNumber(1)
  $core.String get senderName => $_getSZ(0);
  @$pb.TagNumber(1)
  set senderName($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasSenderName() => $_has(0);
  @$pb.TagNumber(1)
  void clearSenderName() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get senderEmailAddress => $_getSZ(1);
  @$pb.TagNumber(2)
  set senderEmailAddress($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasSenderEmailAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearSenderEmailAddress() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get subject => $_getSZ(2);
  @$pb.TagNumber(3)
  set subject($core.String v) {
    $_setString(2, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasSubject() => $_has(2);
  @$pb.TagNumber(3)
  void clearSubject() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(3);
  @$pb.TagNumber(4)
  set body($core.String v) {
    $_setString(3, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(3);
  @$pb.TagNumber(4)
  void clearBody() => clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get attachedImage => $_getN(4);
  @$pb.TagNumber(5)
  set attachedImage($core.List<$core.int> v) {
    $_setBytes(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasAttachedImage() => $_has(4);
  @$pb.TagNumber(5)
  void clearAttachedImage() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get bodyHash => $_getSZ(5);
  @$pb.TagNumber(6)
  set bodyHash($core.String v) {
    $_setString(5, v);
  }

  @$pb.TagNumber(6)
  $core.bool hasBodyHash() => $_has(5);
  @$pb.TagNumber(6)
  void clearBodyHash() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get imageHash => $_getSZ(6);
  @$pb.TagNumber(7)
  set imageHash($core.String v) {
    $_setString(6, v);
  }

  @$pb.TagNumber(7)
  $core.bool hasImageHash() => $_has(6);
  @$pb.TagNumber(7)
  void clearImageHash() => clearField(7);
}
