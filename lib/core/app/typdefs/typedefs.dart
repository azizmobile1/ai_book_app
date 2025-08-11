import 'package:ai_book_app/core/app/errors/server_exception.dart';
import 'package:dartz/dartz.dart';

typedef ResultFuture<T> = Future<Either<ServerException, T>>;
typedef DataMap = Map<String, dynamic>;
typedef ListDataMAp = List<DataMap>;