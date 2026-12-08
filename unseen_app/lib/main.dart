import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'objects/widgets/main_widgets.dart';

const _clockFontWidthFactor = 172 / 1280;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;

            return BackgroundImageWidget(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.92,
                    heightFactor: 1,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: screenWidth * 0.4,
                                      child: const Moods(),
                                    ),
                                    Expanded(
                                      child: Transform.translate(
                                        offset: Offset(
                                          0,
                                          -constraints.maxHeight * 0.04,
                                        ),
                                        child: Clock(
                                          style: TextStyle(
                                            fontFamily: 'Larish',
                                            fontSize:
                                                screenWidth *
                                                _clockFontWidthFactor,
                                            height: 0.8,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Transform.translate(
                                      offset: Offset(
                                        0,
                                        -constraints.maxHeight * 0.04,
                                      ),
                                      child: LeafSlider(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: screenWidth * 0.2,
                          child: const Column(children: [Settings()]),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
