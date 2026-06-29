import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../config/app_color.dart';
import '../../config/app_font.dart';
import '../../core/enum/country_code.dart';
import '../../helper/responsive.dart';
import 'image_or_svg.dart';

final selectedCountryCodeProvider =
    StateProvider.autoDispose<CountryCode>((ref) {
  return CountryCode.egypt; // Default to Egypt
});

class CountryCodeLanguagePicker extends ConsumerWidget {
  final Function(CountryCode)? onCountryCodeChanged;

  const CountryCodeLanguagePicker({
    super.key,
    this.onCountryCodeChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    responsiveInit(context);
    final selectedCountry = ref.watch(selectedCountryCodeProvider);

    return InkWell(
      onTap: () {
        _showPickerBottomSheet(context, ref);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImageOrSvg(
              selectedCountry.flagAsset,
              isLocal: true,
              width: 24,
              height: 24,
            ),
            Gap(4),
            Text(
              selectedCountry.code,
              style: AppFont.font14W500Black,
            ),
            Gap(4),
            Icon(
              Icons.arrow_drop_down,
              color: AppColor.black,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showPickerBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _CountryCodePicker(
          onCountryCodeChanged: (countryCode) {
            ref.read(selectedCountryCodeProvider.notifier).state = countryCode;
            onCountryCodeChanged?.call(countryCode);
          },
        );
      },
    );
  }
}

class _CountryCodePicker extends ConsumerStatefulWidget {
  final Function(CountryCode)? onCountryCodeChanged;

  const _CountryCodePicker({this.onCountryCodeChanged});

  @override
  ConsumerState<_CountryCodePicker> createState() => _CountryCodePickerState();
}

class _CountryCodePickerState extends ConsumerState<_CountryCodePicker> {
  late CountryCode _tempSelectedCountry;
  late FixedExtentScrollController _scrollController;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    // Initialize with default, will be updated in build
    _tempSelectedCountry = CountryCode.egypt;
    _scrollController = FixedExtentScrollController(
      initialItem: 0,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    responsiveInit(context);
    final countries = CountryCode.values;

    // Initialize scroll controller with current selection on first build
    if (!_initialized) {
      final selectedCountry = ref.read(selectedCountryCodeProvider);
      _tempSelectedCountry = selectedCountry;
      final initialIndex = countries.indexOf(selectedCountry);
      if (initialIndex >= 0 && initialIndex < countries.length) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollController.hasClients) {
            _scrollController.jumpToItem(initialIndex);
          }
        });
      }
      _initialized = true;
    }

    return Container(
      height: 350.0,
      decoration: BoxDecoration(
        color: AppColor.nearlyWhite,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Column(
        children: [
          // Done Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 60), // Spacer for centering
                Text(
                  "Select Country Code".tr,
                  style: AppFont.font16W700Black,
                ),
                InkWell(
                  onTap: () {
                    // Confirm selection and close
                    ref.read(selectedCountryCodeProvider.notifier).state =
                        _tempSelectedCountry;
                    widget.onCountryCodeChanged?.call(_tempSelectedCountry);
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Done".tr,
                      style: AppFont.font12w500Grey2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Picker
          Expanded(
            child: CupertinoPicker(
              scrollController: _scrollController,
              itemExtent: 60,
              onSelectedItemChanged: (value) {
                setState(() {
                  _tempSelectedCountry = countries[value];
                });
              },
              children: countries
                  .map((country) => Container(
                        alignment: Alignment.center,
                        height: 50,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ImageOrSvg(
                              country.flagAsset,
                              isLocal: true,
                              height: 30,
                              width: 40,
                            ),
                            Gap(16),
                            Text(
                              country.code,
                              style: AppFont.font15W700Black,
                            ),
                            Gap(8),
                            Text(
                              country.name,
                              style: AppFont.font14W500Black,
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
