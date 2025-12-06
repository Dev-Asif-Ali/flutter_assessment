import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/cart_item_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState([])) {
    on<AddItem>((e, emit) {
      final list = List<CartItemModel>.from(state.items);
      final found = list.where((x) => x.id == e.id).toList();


      if (found.isNotEmpty) {
        found.first.qty++;
      } else {
        list.add(CartItemModel(id: e.id, name: e.name, price: e.price));
      }
      emit(CartState(list));
    });


    on<RemoveOne>((e, emit) {
      final list = List<CartItemModel>.from(state.items);
      final found = list.where((x) => x.id == e.id).toList();
      if (found.isNotEmpty) {
        if (found.first.qty > 1) found.first.qty--; else list.remove(found.first);
      }
      emit(CartState(list));
    });


    on<ClearCart>((e, emit)=> emit(CartState([])));
  }
}