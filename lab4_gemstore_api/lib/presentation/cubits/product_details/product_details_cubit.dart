import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/product_repository.dart';
import '../../../domain/usecases/get_product_details.dart';

sealed class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object?> get props => [];
}

class DetailsLoading extends ProductDetailsState {
  const DetailsLoading();
}

class DetailsLoaded extends ProductDetailsState {
  final ProductDetails details;
  const DetailsLoaded(this.details);

  @override
  List<Object?> get props => [details];
}

/// Serverul nu are detalii pentru acest produs.
class DetailsUnavailable extends ProductDetailsState {
  const DetailsUnavailable();
}

class DetailsError extends ProductDetailsState {
  final String message;
  const DetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Încarcă de pe server detaliile unui produs (un cubit per ecran de detalii).
class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetails _getDetails;
  final String productId;

  ProductDetailsCubit(this._getDetails, this.productId)
      : super(const DetailsLoading());

  Future<void> load() async {
    emit(const DetailsLoading());
    final result = await _getDetails(productId);
    switch (result) {
      case Success(:final value):
        emit(value == null ? const DetailsUnavailable() : DetailsLoaded(value));
      case Err(:final failure):
        emit(DetailsError(failure.message));
    }
  }
}
