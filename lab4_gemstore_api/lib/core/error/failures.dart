import 'package:equatable/equatable.dart';

/// Erori „de domeniu”, expuse către Presentation (fără detalii de http).
sealed class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure()
      : super('Nu există conexiune la internet. Verifică rețeaua și reîncearcă.');
}

class TimeoutFailure extends Failure {
  const TimeoutFailure()
      : super('Serverul nu a răspuns la timp. Reîncearcă în câteva secunde.');
}

class ServerFailure extends Failure {
  final int statusCode;
  const ServerFailure(this.statusCode)
      : super('Serverul a răspuns cu eroare ($statusCode).');

  @override
  List<Object?> get props => [message, statusCode];
}

class ParseFailure extends Failure {
  const ParseFailure() : super('Răspunsul serverului nu a putut fi citit.');
}
