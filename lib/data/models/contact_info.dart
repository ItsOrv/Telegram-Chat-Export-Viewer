import 'package:equatable/equatable.dart';

class ContactInfo extends Equatable {
  final String firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? vcard;

  const ContactInfo({
    required this.firstName,
    this.lastName,
    this.phoneNumber,
    this.vcard,
  });

  String get fullName {
    final last = lastName?.trim();
    if (last == null || last.isEmpty) return firstName;
    return '$firstName $last';
  }

  @override
  List<Object?> get props => [firstName, lastName, phoneNumber, vcard];
}

class LocationInfo extends Equatable {
  final double latitude;
  final double longitude;
  final String? title;
  final String? address;
  final int? livePeriodSeconds;

  const LocationInfo({
    required this.latitude,
    required this.longitude,
    this.title,
    this.address,
    this.livePeriodSeconds,
  });

  @override
  List<Object?> get props => [latitude, longitude, title, address, livePeriodSeconds];
}

class PollAnswer extends Equatable {
  final String text;
  final int voters;
  final bool chosen;

  const PollAnswer({
    required this.text,
    required this.voters,
    this.chosen = false,
  });

  @override
  List<Object?> get props => [text, voters, chosen];
}

class PollInfo extends Equatable {
  final String question;
  final List<PollAnswer> answers;
  final int totalVoters;
  final bool closed;

  const PollInfo({
    required this.question,
    required this.answers,
    required this.totalVoters,
    this.closed = false,
  });

  @override
  List<Object?> get props => [question, answers, totalVoters, closed];
}
