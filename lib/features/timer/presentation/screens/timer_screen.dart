import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fabconta/core/services/audio_service.dart';
import 'package:fabconta/features/timer/application/timer_bloc.dart';
import 'package:fabconta/features/timer/data/repositories/timer_repository_impl.dart';
import 'package:fabconta/features/timer/domain/entities/ticker.dart';
import 'package:fabconta/features/timer/presentation/widgets/timer_view.dart';

/// The TimerScreen class is a StatelessWidget that provides a TimerBloc to its child TimerView.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(
        timerRepository: TimerRepositoryImpl(Ticker()),
        audioService: AudioService(),
      ),
      child: const TimerView(),
    );
  }
}
