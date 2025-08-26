import 'package:meridian/utils/imports.dart';

class UpdateBankDetailsViewModel extends BaseViewModel {
  BuildContext context;

  APIClient apiClient = APIClient();
  final formKey = GlobalKey<FormState>();

  UpdateBankDetailsViewModel(this.context);
  List<String> bankNames = [
    'Askari Bank',
    'Allied Bank Limited',
    'Bank Alfalah',
    'Bank Al Habib',
    'Faysal Bank',
    'Habib Bank Limited',
    'Habib Metropolitan Bank',
    'JS Bank',
    'Samba Bank Limited',
    'Silkbank Limited',
    'Standard Chartered Pakistan',
    'Soneri Bank',
    'Summit Bank',
    'United Bank Limited',
    'MCB Bank Limited',
    'Meezan Bank Limited',
    'Soneri Mustaqeem Islamic Bank',
    'Dubai Islamic Bank',
    'Al Baraka Bank',
    'Bank Alfalah Islamic',
    'BankIslami Pakistan Limited',
    'Askari Bank Ltd',
    'MCB Islamic Banking',
    'UBL Islamic Banking',
    'HBL Islamic Banking',
    'National Bank of Pakistan',
    'Bank Al Habib Islamic Banking',
    'Bank of Punjab Islamic Banking',
    'Allied Islamic Bank',
    'Faysal Bank (Islamic)',
    'HabibMetro (Sirat Islamic Banking)',
    'Silk Bank (Emaan Islamic Banking)',
    'Advans Microfinance Bank',
    'Finca Microfinance Bank',
    'ASA Pakistan Microfinance',
    'First Microfinance Bank',
    'Khushhali Microfinance Bank',
    'NRSP Microfinance Bank',
    'Telenor Microfinance Bank',
    'Apna Microfinance Bank',
    'Mobilink Microfinance Bank',
    'Pak-Oman Microfinance Bank',
    'Sindh Microfinance Bank (SMFB)',
    'U Microfinance Bank',
    'Akhuwat (Microfinance)',
    'Deutsche Bank AG',
    'Citi Bank N.A',
    'Industrial and Commercial Bank of China Limited',
    'Bank of China',
    'Other',
  ];

  List<String> accountOwnerShips = [
    'Self',
    'Father',
    'Mother',
    'Brother',
    'Sister',
    'Son',
    'Husband',
    'Grandfather',
    'Grandson',
    'Uncle',
    'Nephew',
    'Daughter',
    'Wife',
    'Grandmother',
    'Granddaughter',
    'Aunt',
    'Niece',
    'Cousin',
    'Friend',
  ];
  String bankName = '';
  String accountNum = '';
  String accountTitle = '';
  String ibanNum = '';
  String accountOwnerShip = '';

  void onChangeBankName(String? value) => bankName = value!;
  void onChangeOwnerShip(String? value) => accountOwnerShip = value!;
  // notifyListeners();

  void updateBankDetails() async {
    if (formKey.currentState?.validate() ?? false) {
      formKey.currentState?.save();
      setBusy(true);

      final response = await apiClient.patch(
        endPoint: 'user/user-bank-details',
        request: {
          "bank_account_title": accountTitle,
          "bank_account_number": accountNum,
          "bank_iban_number": ibanNum,
          "bank_name": bankName,
          "bank_account_ownership": accountOwnerShip,
        },
      );
      if (response.status == 'Ok') {
        context.showSuccessSnack('Bank Details updated successfully');
        AppRouter.pushAndPopUntilHome(context, const HomeScreen());
      } else {
        context.showErrorSnack('${response.message}');
      }
      setBusy(false);
    }
  }
}
