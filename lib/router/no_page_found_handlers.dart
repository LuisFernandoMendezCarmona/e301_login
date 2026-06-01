import 'package:e301_login/views/no_page_found_view.dart';
import 'package:fluro/fluro.dart';

class NoPageFoundHandlers {
  static Handler noPageFoundHandler = Handler(
    handlerFunc: (context, parameters){
      return NoPageFoundView();
    },
  );
}