import 'package:flutter_bloc/flutter_bloc.dart';

// ignore_for_file: avoid_print
// Simple BlocObserver that prints all bloc events and state changes to the console
// This is useful for debugging and understanding how the Bloc works
class SimpleObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    print('${bloc.runtimeType} $change');
  }
}
