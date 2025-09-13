import 'dart:convert';

import 'package:stripe_demo/app/ui/widgets/custom_textfields.dart';
import 'package:stripe_demo/app/utils/helpers/exporter.dart';

class CountryPickerSheet extends StatefulWidget {
  final Function(CountryCodeData data) onChange;
  final bool readOnly;
  final String? selectedCode;
  final String? selectedFlag;
  final bool isVendor;
  const CountryPickerSheet({
    super.key,
    required this.onChange,
    this.readOnly = false,
    this.selectedCode,
    this.selectedFlag,
    this.isVendor = false,
  });

  @override
  State<CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<CountryPickerSheet> {
  String selectedFlag = "assets/flags/ic_us.png";
  String selectedCode = "1";

  List<CountryCodeData> countryList = [];
  getData() async {
    try {
      String data = await rootBundle.loadString("assets/CountryCodes.json");
      Map<String, dynamic> jsonData = jsonDecode(data);
      setState(() {
        countryList = List.from(
          jsonData['data'].map((x) {
            if (x['dialCode'] == selectedCode) {
              selectedFlag = "${x['flag']}ic_${(x['code']).toLowerCase()}.png";
            }
            return CountryCodeData.fromJson(x);
          }),
        );
      });
    } catch (e) {
      'error $e'.log;
    }
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      selectedFlag = widget.selectedFlag ?? "assets/flags/ic_us.png";
      selectedCode = widget.selectedCode ?? "1";
      getData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 82,
      child: Center(
        child: GestureDetector(
          onTap: () {
            if (!widget.readOnly && !widget.isVendor) {
              bottomSheet(context);
            }
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ColoredBox(
                color: Colors.transparent,
                child: Image.asset(
                  selectedFlag,
                  width: 28,
                  fit: BoxFit.contain,
                  // height: 28,
                ),
              ),
              SizedBox(width: 4),
              // ImageView(
              //   imagePath: Assets.svg.dropArrow,
              // ),
              SizedBox(width: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: SizedBox(
                  height: 26,
                  child: VerticalDivider(
                    width: 1,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SheetContainer(
          countryList: countryList,
          onChange: (data) {
            widget.onChange(data);
            setState(() {
              selectedCode = data.dialCode;
              selectedFlag = "${data.flag}ic_${data.code.toLowerCase()}.png";
            });
            Get.back();
          },
        );
      },
    );
  }
}

class SheetContainer extends StatefulWidget {
  final List<CountryCodeData> countryList;
  final Function(CountryCodeData data) onChange;
  const SheetContainer(
      {super.key, required this.countryList, required this.onChange});

  @override
  State<SheetContainer> createState() => _SheetContainerState();
}

class _SheetContainerState extends State<SheetContainer> {
  TextEditingController search = TextEditingController();
  late List<CountryCodeData> filteredList;
  @override
  void initState() {
    filteredList = widget.countryList;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // TextField(
          //   controller: search,
          //   onChanged: (value) => setState(() {
          //     filteredList = widget.countryList.where((data) {
          //       return data.dialCode.contains(search.text.toLowerCase()) ||
          //           data.name.toLowerCase().contains(search.text.toLowerCase());
          //     }).toList();
          //   }),
          //   decoration: const InputDecoration(
          //     hintText: "Search country...",
          //     prefixIcon: Icon(Icons.search),
          //   ),
          // ),
          TextInputField(
            type: InputType.name,
            controller: search,
            onChanged: (value) => setState(() {
              filteredList = widget.countryList.where((data) {
                return data.dialCode.contains(search.text.toLowerCase()) ||
                    data.name.toLowerCase().contains(search.text.toLowerCase());
              }).toList();
            }),
            hintLabel: "Search country...",
            // prefixIcon: TextfieldIconWidget(
            //   imagePath: Assets.svg.search,
            // ),
            context: context,
            textInputAction: TextInputAction.done,
          ),
          Expanded(
            child: filteredList.isEmpty
                ? CommonNoDataWidget(title: "No country found")
                : ListView.builder(
                    itemCount: widget.countryList.length,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      CountryCodeData data = widget.countryList[index];
                      'data.dialCode ${data.code} search.text ${search.text}'
                          .log;
                      return (data.dialCode
                                  .contains(search.text.toLowerCase()) ||
                              data.name
                                  .toLowerCase()
                                  .contains(search.text.toLowerCase()))
                          ? GestureDetector(
                              onTap: () => widget.onChange(data),
                              child: Container(
                                color: Colors.transparent,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "${data.flag}ic_${data.code.toLowerCase()}.png",
                                      width: 26,
                                      fit: BoxFit.contain,
                                      height: 26,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      "+${data.dialCode}",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        data.name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox();
                    },
                  ),
          )
        ],
      ),
    );
  }
}

class CountryCodeData {
  final String name;
  final String flag;
  final String code;
  final String dialCode;
  final int phoneLength;

  CountryCodeData({
    required this.name,
    required this.flag,
    required this.code,
    required this.dialCode,
    required this.phoneLength,
  });

  CountryCodeData.fromJson(Map<String, dynamic> json)
      : name = json['name'],
        flag = json['flag'],
        code = json['code'],
        phoneLength = json['example'].length,
        dialCode = json['dialCode'];
}

class CommonNoDataWidget extends StatelessWidget {
  const CommonNoDataWidget({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      textAlign: TextAlign.center,
    ));
  }
}
