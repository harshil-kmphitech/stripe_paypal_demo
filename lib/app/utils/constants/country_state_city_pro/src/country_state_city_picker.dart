import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:stripe_demo/app/ui/widgets/custom_textfields.dart';
import 'package:stripe_demo/app/utils/constants/country_state_city_pro/src/model/city_model.dart';
import 'package:stripe_demo/app/utils/constants/country_state_city_pro/src/model/country_model.dart';
import 'package:stripe_demo/app/utils/constants/country_state_city_pro/src/model/state_model.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class CountryStateCityPicker extends StatefulWidget {
  const CountryStateCityPicker({
    super.key,
    required this.country,
    required this.state,
    required this.city,
    this.dialogColor,
    this.isDisableField = false,
    this.isDisplayOnlyState = false,
    this.isDisplayOnlyStateCity = false,
  });
  final TextEditingController country;
  final TextEditingController state;
  final TextEditingController city;
  final Color? dialogColor;
  final bool isDisableField;
  final bool isDisplayOnlyState;
  final bool isDisplayOnlyStateCity;

  @override
  State<CountryStateCityPicker> createState() => _CountryStateCityPickerState();
}

class _CountryStateCityPickerState extends State<CountryStateCityPicker> {
  List<CountryModel> _countryList = [];
  final List<StateModel> _stateList = [];
  final List<CityModel> _cityList = [];

  List<CountryModel> _countrySubList = [];
  List<StateModel> _stateSubList = [];
  List<CityModel> _citySubList = [];
  String _title = '';

  @override
  void initState() {
    if (widget.isDisplayOnlyState || widget.isDisplayOnlyStateCity) {
      if (widget.isDisplayOnlyStateCity) {
        widget.country.text = 'United States';
      }
      _getState('231');
    } else {
      _getCountry();
    }
    super.initState();
  }

  Future<void> _getCountry() async {
    _countryList.clear();
    final jsonString = await rootBundle.loadString('assets/json/country.json');
    final body = json.decode(jsonString) as List<dynamic>;
    setState(() {
      _countryList = body
          .map((dynamic item) =>
              CountryModel.fromJson(item as Map<String, dynamic>))
          .toList();
      _countrySubList = _countryList;
    });
  }

  Future<void> _getState(String countryId) async {
    _stateList.clear();
    _cityList.clear();
    var subStateList = <StateModel>[];
    final jsonString = await rootBundle.loadString('assets/json/state.json');
    final body = json.decode(jsonString) as List<dynamic>;

    subStateList = body
        .map(
            (dynamic item) => StateModel.fromJson(item as Map<String, dynamic>))
        .toList();
    for (final element in subStateList) {
      if (element.countryId == countryId) {
        setState(() {
          _stateList.add(element);
        });
      }
    }
    _stateSubList = _stateList;
  }

  Future<void> _getCity(String stateId) async {
    _cityList.clear();
    var subCityList = <CityModel>[];
    final jsonString = await rootBundle.loadString('assets/json/city.json');
    final body = json.decode(jsonString) as List<dynamic>;

    subCityList = body
        .map((dynamic item) => CityModel.fromJson(item as Map<String, dynamic>))
        .toList();
    for (final element in subCityList) {
      if (element.stateId == stateId) {
        setState(() {
          _cityList.add(element);
        });
      }
    }
    _citySubList = _cityList;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!widget.isDisplayOnlyState && !widget.isDisplayOnlyStateCity)
          GestureDetector(
            onTap: () {
              if (!widget.isDisableField) {
                setState(() => _title = 'Country');
                _showDialog(context);
              }
            },
            child: AbsorbPointer(
              child: IgnorePointer(
                child: TextInputField(
                  hintLabel: 'Select Country',
                  controller: widget.country,
                  keyboardType: TextInputType.text,
                  enabled: false,
                  onTap: () {
                    if (!widget.isDisableField) {
                      setState(() => _title = 'Country');
                      _showDialog(context);
                    }
                  },
                  // prefixIcon: TextfieldIconWidget(
                  //   imagePath: Assets.svg.country,
                  // ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select country";
                    }
                    return null;
                  },
                  // suffixIcon: ImageView(
                  //   imagePath: Assets.svg.arrowDown,
                  //   color: appColors.darkGrey,
                  // ),
                  type: InputType.text,
                  context: context,
                ),
              ),
            ),
          ),
        SizedBox(height: 14),
        GestureDetector(
          onTap: () {
            if (!widget.isDisableField) {
              setState(() => _title = 'State');
              if (widget.country.text.isNotEmpty || widget.isDisplayOnlyState) {
                _showDialog(context);
              } else {
                // Utils().showSnackBar(message: AppString.pleaseSelectCountry);
              }
            }
          },
          child: AbsorbPointer(
            child: IgnorePointer(
              child: TextInputField(
                controller: widget.state,
                enabled: false,
                keyboardType: TextInputType.text,
                onTap: () {
                  if (!widget.isDisableField) {
                    setState(() => _title = 'State');
                    if (widget.country.text.isNotEmpty ||
                        widget.isDisplayOnlyState) {
                      _showDialog(context);
                    } else {
                      // Utils().showSnackBar(message: AppString.pleaseSelectCountry);
                    }
                  }
                },
                validator: (value) {
                  if (value == null || widget.country.text.isEmpty) {
                    return "Select a country first to enable the state selection";
                  }
                  if (value.isEmpty) {
                    return "Please select state";
                  }

                  return null;
                },
                // prefixIcon: TextfieldIconWidget(
                //   imagePath: Assets.svg.state,
                // ),
                hintLabel: 'Select State',
                // suffixIcon: ImageView(
                //   imagePath: Assets.svg.arrowDown,
                //   color: appColors.darkGrey,
                // ),
                type: InputType.text,
                context: context,
              ),
            ),
          ),
        ),
        SizedBox(height: 14),
        if (!widget.isDisplayOnlyState)
          GestureDetector(
            onTap: () {
              if (!widget.isDisableField) {
                setState(() => _title = 'City');
                if (widget.state.text.isNotEmpty) {
                  _showDialog(context);
                } else {
                  // Utils()
                  //     .showSnackBar(message: AppString.pleaseSelectStateProvince);
                }
              }
            },
            child: AbsorbPointer(
              child: IgnorePointer(
                child: TextInputField(
                  controller: widget.city,
                  enabled: false,
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    // if (widget.state.text.isEmpty) {
                    //   return AppStrings
                    //       .T.selectAStateFirstToEnableTheCitySelection;
                    // }
                    // if (value == null || value.isEmpty) return AppStrings.selectCity;

                    return null;
                  },
                  onTap: () {
                    if (!widget.isDisableField) {
                      setState(() => _title = 'City');
                      if (widget.state.text.isNotEmpty) {
                        _showDialog(context);
                      } else {
                        // Utils()
                        //     .showSnackBar(message: AppString.pleaseSelectStateProvince);
                      }
                    }
                  },
                  // prefixIcon: TextfieldIconWidget(
                  //   imagePath: Assets.svg.city,
                  // ),
                  hintLabel: 'Select City',
                  // suffixIcon: ImageView(
                  //   imagePath: Assets.svg.arrowDown,
                  //   color: appColors.darkGrey,
                  // ),
                  type: InputType.text,
                  context: context,
                ),
              ),
            ),
          ),
      ],
    );
  }

  void _showDialog(BuildContext context) {
    final controller = TextEditingController();
    final controller2 = TextEditingController();
    final controller3 = TextEditingController();

    showGeneralDialog(
      barrierLabel: _title,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 350),
      context: context,
      pageBuilder: (context, __, ___) {
        return Material(
          color: Colors.transparent,
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Align(
                alignment: Alignment.topCenter,
                child: Container(
                  height: MediaQuery.of(context).size.height * .85,
                  margin: const EdgeInsets.only(top: 60, left: 12, right: 12),
                  decoration: BoxDecoration(
                    color: widget.dialogColor ?? Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // const SizedBox(height: 10),
                      Stack(
                        fit: StackFit.passthrough,
                        children: [
                          Align(
                            child: Text(
                              _title,
                              style: TextStyle(
                                  color: Colors.grey.shade800,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500),
                            ).paddingOnly(top: 10),
                          ),
                          Positioned(
                              right: 0,
                              top: 0,
                              child: IconButton(
                                  onPressed: () {
                                    if (_title == 'City' &&
                                        _citySubList.isEmpty) {
                                      widget.city.text = controller3.text;
                                    }
                                    _countrySubList = _countryList;
                                    _stateSubList = _stateList;
                                    _citySubList = _cityList;

                                    controller.clear();
                                    controller2.clear();
                                    controller3.clear();
                                    Navigator.pop(context);
                                  },
                                  icon:
                                      const Icon(CupertinoIcons.xmark_octagon)))
                        ],
                      ),
                      const SizedBox(height: 10),

                      ///Text Field
                      Padding(
                        padding: EdgeInsets.all(12),
                        child: TextInputField(
                          type: InputType.text,
                          context: context,
                          hintLabel: 'Search Here',
                          controller: _title == 'Country'
                              ? controller
                              : _title == 'State'
                                  ? controller2
                                  : controller3,
                          onChanged: (val) {
                            setState(() {
                              if (_title == 'Country') {
                                _countrySubList = _countryList
                                    .where((element) => element.name
                                        .toLowerCase()
                                        .contains(
                                            controller.text.toLowerCase()))
                                    .toList();
                              } else if (_title == 'State') {
                                _stateSubList = _stateList
                                    .where((element) => element.name
                                        .toLowerCase()
                                        .contains(
                                            controller2.text.toLowerCase()))
                                    .toList();
                              } else if (_title == 'City') {
                                _citySubList = _cityList
                                    .where((element) => element.name
                                        .toLowerCase()
                                        .contains(
                                            controller3.text.toLowerCase()))
                                    .toList();
                              }
                            });
                          },
                          // prefixIcon: TextfieldIconWidget(
                          //   imagePath: Assets.svg.search,
                          // ),
                        ),
                      ),

                      ///Dropdown Items
                      Expanded(
                        child: (_title == 'Country'
                                    ? _countrySubList
                                    : _title == 'State'
                                        ? _stateSubList
                                        : _citySubList)
                                .isEmpty
                            ? Text('No data found')
                            : ListView.builder(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 12),
                                itemCount: _title == 'Country'
                                    ? _countrySubList.length
                                    : _title == 'State'
                                        ? _stateSubList.length
                                        : _citySubList.length,
                                physics: const ClampingScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () async {
                                      setState(() {
                                        if (_title == 'Country') {
                                          widget.country.text =
                                              _countrySubList[index].name;
                                          _getState(_countrySubList[index].id);
                                          _countrySubList = _countryList;
                                          widget.state.clear();
                                          widget.city.clear();
                                        } else if (_title == 'State') {
                                          widget.state.text =
                                              _stateSubList[index].name;
                                          _getCity(_stateSubList[index].id);
                                          _stateSubList = _stateList;
                                          widget.city.clear();
                                        } else if (_title == 'City') {
                                          widget.city.text =
                                              _citySubList[index].name;
                                          _citySubList = _cityList;
                                        }
                                      });
                                      controller.clear();
                                      controller2.clear();
                                      controller3.clear();
                                      Navigator.pop(context);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 20, left: 10, right: 10),
                                      child: Text(
                                        _title == 'Country'
                                            ? _countrySubList[index].name
                                            : _title == 'State'
                                                ? _stateSubList[index].name
                                                : _citySubList[index].name,
                                        style: TextStyle(
                                            color: Colors.grey.shade800,
                                            fontSize: 16),
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                      // OutlinedButton(
                      //   style: OutlinedButton.styleFrom(
                      //       shape: RoundedRectangleBorder(
                      //           borderRadius: BorderRadius.circular(50))),
                      //   onPressed: () {
                      //     if (_title == 'City' && _citySubList.isEmpty) {
                      //       widget.city.text = controller3.text;
                      //     }
                      //     _countrySubList = _countryList;
                      //     _stateSubList = _stateList;
                      //     _citySubList = _cityList;

                      //     controller.clear();
                      //     controller2.clear();
                      //     controller3.clear();
                      //     Navigator.pop(context);
                      //   },
                      //   child: const Text('Close'),
                      // ),
                      // 10.vertical,
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
      transitionBuilder: (_, anim, __, child) {
        return SlideTransition(
          position: Tween(begin: const Offset(0, -1), end: const Offset(0, 0))
              .animate(anim),
          child: child,
        );
      },
    );
  }

  InputDecoration defaultDecoration = const InputDecoration(
      isDense: true,
      hintText: 'Select',
      suffixIcon: Icon(Icons.arrow_drop_down),
      border: OutlineInputBorder());
}
