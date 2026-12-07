import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:svarog_heart_tracker/core/error_handler/failure_cache.dart';

abstract class UseCase<Result, Params> {
  Future<Either<Failure, Result>> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
