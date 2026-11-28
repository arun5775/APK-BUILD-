import 'package:flutter/services.dart';

class CustomShaders {
  static const String inkSparkleAsset = 'assets/shaders/ink_sparkle.frag';
  static const String stretchEffectAsset = 'assets/shaders/stretch_effect.frag';

  static Future<FragmentProgram> loadInkSparkle() async {
    return await FragmentProgram.fromAsset(inkSparkleAsset);
  }

  static Future<FragmentProgram> loadStretchEffect() async {
    return await FragmentProgram.fromAsset(stretchEffectAsset);
  }
}

class ShaderUniforms {
  static const String resolution = 'u_resolution';
  static const String time = 'u_time';
  static const String progress = 'u_progress';
  static const String color = 'u_color';
}