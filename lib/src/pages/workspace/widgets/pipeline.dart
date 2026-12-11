import 'package:freshline/src/utils/icons.dart';
import 'package:freshline/src/utils/theme.dart';
import 'package:freshline/src/widgets/action_pill.dart';
import 'package:freshline/src/widgets/user_avatar.dart';
import 'package:natively/natively.dart';

import 'widgets.dart';

final hasPipeline = true;
final active = true;
final booked = true;
final delivered = false;

class Pipeline extends StatelessWidget {
  const Pipeline({super.key, this.onBrowse});

  final void Function()? onBrowse;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);

    return Column(
      crossAxisAlignment: .stretch,

      children: [
        Row(
          spacing: 12,

          children: [
            const Expanded(
              child: Text(
                'This week’s pipeline',
                style: TextStyle(fontSize: 19, fontWeight: .w700),
              ),
            ),

            if (hasPipeline)
              Text(
                '${active ? (booked ? '3,180' : '2,860') : '320'} kg committed',
                style: TextStyle(fontSize: 13, color: palette.muted),
              ),
          ],
        ),

        const SizedBox(height: 12),

        if (!hasPipeline)
          Panel(
            padding: const .symmetric(vertical: 38, horizontal: 20),

            child: Column(
              children: [
                UserAvatar(
                  child: Glyph.basket.icon(size: 30, color: palette.teal),
                  fill: palette.frost,
                  size: 70,
                ),

                const SizedBox(height: 16),

                const Text(
                  'No lots sourced yet',
                  style: TextStyle(fontSize: 20, fontWeight: .w700),
                ),

                const SizedBox(height: 8),

                Text(
                  'Once you source your first lot, you’ll track it moving from farm to buyer right here.',
                  style: TextStyle(fontSize: 14, color: palette.muted),
                  textAlign: .center,
                ),

                const SizedBox(height: 18),

                ActionPill(
                  'Browse nearby lots',
                  onPressed: onBrowse,
                  fill: FreshPalette.actionGreen,
                  glyph: Glyph.northeast,
                  stretch: false,
                  height: 48,
                ),
              ],
            ),
          )
        else
          Stack(
            children: [
              const Positioned(
                right: 41,
                left: 41,
                top: 27,

                child: Divider(),
              ),

              Row(
                mainAxisAlignment: .spaceBetween,

                children: [
                  _PipelineStop('Sourced', active ? '480' : '0', Glyph.basket),

                  _PipelineStop(
                    'In transit',
                    active
                        ? (booked && !delivered ? '1,500' : '1,180')
                        : delivered
                        ? '0'
                        : '320',
                    Glyph.truck,
                  ),

                  _PipelineStop('In store', active ? '340' : '0', Glyph.store),

                  _PipelineStop(
                    'Delivered',
                    active
                        ? (delivered ? '1,180' : '860')
                        : delivered
                        ? '320'
                        : '0',
                    Glyph.check,
                    complete: true,
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}

class _PipelineStop extends StatelessWidget {
  const _PipelineStop(
    this.label,
    this.kilograms,
    this.glyph, {
    this.complete = false,
  });

  final String label;
  final String kilograms;
  final Glyph glyph;
  final bool complete;

  @override
  Widget build(BuildContext context) {
    final palette = FreshPalette.of(context);
    return Column(
      children: [
        UserAvatar(
          size: 54,
          fill: complete ? palette.teal : palette.frost,
          outline: palette.teal,

          child: glyph.icon(
            size: 23,
            color: complete ? FreshPalette.onBrand : palette.teal,
          ),
        ),

        const SizedBox(height: 7),

        Text(
          '$kilograms kg',
          style: const TextStyle(fontSize: 16, fontWeight: .w700),
        ),

        const SizedBox(height: 2),

        Text(label, style: TextStyle(fontSize: 12, color: palette.muted)),
      ],
    );
  }
}
