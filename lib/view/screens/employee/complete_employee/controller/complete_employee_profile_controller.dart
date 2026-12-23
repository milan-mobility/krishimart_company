import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:krishi_mart/data/controllers/common_controller.dart';
import 'package:krishi_mart/data/model/id_name_model.dart';
import 'package:krishi_mart/data/model/user_company_module.dart';
import 'package:krishi_mart/data/network/connection.dart';
import 'package:krishi_mart/data/pref_helper/shared_pref_helper.dart';
import 'package:krishi_mart/data/repository/profile_repo.dart';
import 'package:krishi_mart/data/services/location_service.dart';
import 'package:krishi_mart/routes/route_helper.dart';
import 'package:krishi_mart/utils/app_constants.dart';
import 'package:krishi_mart/utils/message_constant.dart';
import 'package:krishi_mart/utils/utility.dart';
import 'package:krishi_mart/view/base/custom_snack_bar.dart';
import 'package:krishi_mart/view/base/loader.dart';
import 'package:krishi_mart/view/base/privacy_consent_dialog.dart';

class CompleteEmployeeProfileController extends GetxController {
  CompleteEmployeeProfileController(
    this.sharedPref,
    this.profileRepo,
    this.commonController,
    this.locationService,
  );

  static const int _maxPhotoBytes = 5 * 1024 * 1024;
  static const List<String> _allowedPhotoExtensions = <String>[
    'jpg',
    'jpeg',
    'png',
  ];

  final SharedPreferenceHelper sharedPref;
  final ProfileRepo profileRepo;
  final CommonController commonController;
  final LocationService locationService;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController txtEmployeeName = TextEditingController();
  final TextEditingController txtCompanyName = TextEditingController();
  final TextEditingController txtDesignation = TextEditingController();
  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtDetailedAddress = TextEditingController();
  final TextEditingController txtReferralName = TextEditingController();
  final TextEditingController txtReferralMobile = TextEditingController();

  final RxString profilePicture = ''.obs;
  final Rxn<IdName> selectedState = Rxn<IdName>();
  final Rxn<IdName> selectedDistrict = Rxn<IdName>();
  final Rxn<IdName> selectedTaluka = Rxn<IdName>();
  final Rxn<IdName> selectedVillage = Rxn<IdName>();
  final RxBool isAutoFillingLocation = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await commonController.getStates();
  }

  Future<void> pickProfilePhoto() async {
    final List<String> photos = await Utility.getPhotos(isMultiple: false);
    if (photos.isEmpty) {
      return;
    }

    final String path = photos.first;
    final String extension = path.split('.').last.toLowerCase();
    if (!_allowedPhotoExtensions.contains(extension)) {
      showErrorSnackBar(message: 'Only JPG or PNG images are allowed'.tr);
      return;
    }

    final int sizeInBytes = await File(path).length();
    if (sizeInBytes > _maxPhotoBytes) {
      showErrorSnackBar(message: 'Profile photo must be 5 MB or smaller'.tr);
      return;
    }

    profilePicture.value = path;
  }

  Future<void> selectState(final IdName? state) async {
    selectedState.value = state;
    selectedDistrict.value = null;
    selectedTaluka.value = null;
    selectedVillage.value = null;
    await commonController.getDistricts(state?.id);
  }

  Future<void> selectDistrict(final IdName? district) async {
    selectedDistrict.value = district;
    selectedTaluka.value = null;
    selectedVillage.value = null;
    await commonController.getTalukas(district?.id);
  }

  Future<void> selectTaluka(final IdName? taluka) async {
    selectedTaluka.value = taluka;
    selectedVillage.value = null;
    await commonController.getVillages(taluka?.id);
  }

  void selectVillage(final IdName? village) {
    selectedVillage.value = village;
  }

  Future<void> autoFillLocation() async {
    if (isAutoFillingLocation.value) {
      return;
    }
    isAutoFillingLocation.value = true;
    try {
      await commonController.getStates();
      final location = await locationService.getCurrentLocation();
      if (location == null) {
        return;
      }
      if (location.address.isNotEmpty) {
        txtDetailedAddress.text = location.address;
      }

      final IdName? matchedState = _findLocationItem(
        commonController.states,
        location.state,
      );
      if (matchedState != null) {
        selectedState.value = matchedState;
        await commonController.getDistricts(matchedState.id);
        final IdName? matchedDistrict = _findLocationItem(
          commonController.districts,
          location.district,
        );
        if (matchedDistrict != null) {
          selectedDistrict.value = matchedDistrict;
          await commonController.getTalukas(matchedDistrict.id);
        }
      }
    } on LocationServiceException catch (error) {
      showErrorSnackBar(message: error.message.tr);
    } catch (error) {
      debugPrint('Location autofill failed: $error');
      showErrorSnackBar(message: 'Unable to get your current location'.tr);
    } finally {
      isAutoFillingLocation.value = false;
    }
  }

  void submitProfile() {
    final bool hasFormValid = formKey.currentState?.validate() ?? false;
    final bool hasDropdownSelections =
        selectedState.value != null &&
        selectedDistrict.value != null &&
        selectedTaluka.value != null &&
        selectedVillage.value != null;

    if (!hasFormValid || !hasDropdownSelections) {
      showErrorSnackBar(message: 'Please complete all required fields'.tr);
      return;
    }

    _saveEmployeeProfile();
  }

  Future<void> _saveEmployeeProfile() async {
    final bool isInternetAvailable = await ConnectionUtils.isNetworkConnected();
    if (!isInternetAvailable) {
      showErrorSnackBar(
        title: MessageConstant.netWorkTitle,
        message: MessageConstant.networkError,
      );
      return;
    }

    try {
      final String photoPath = profilePicture.value;
      final bool hasLocalPhoto =
          photoPath.isNotEmpty && !Utility.checkIsNetworkUrl(photoPath);
      final String referralName = txtReferralName.text.trim();
      final String referralMobile = txtReferralMobile.text.trim();

      final Map<String, dynamic> params = <String, dynamic>{
        '_method': 'PUT',
        'name': txtEmployeeName.text.trim(),
        'company_name': txtCompanyName.text.trim(),
        'designation': txtDesignation.text.trim(),
        'email': txtEmail.text.trim(),
        'state_id': selectedState.value?.id,
        'district_id': selectedDistrict.value?.id,
        'taluka_id': selectedTaluka.value?.id,
        'village_id': selectedVillage.value?.id,
        'address': txtDetailedAddress.text.trim(),
        if (referralName.isNotEmpty) 'referral_person_name': referralName,
        if (referralMobile.isNotEmpty) 'referral_mobile': referralMobile,
        if (hasLocalPhoto)
          'profile_photo': await dio.MultipartFile.fromFile(
            photoPath,
            filename: photoPath.split(Platform.pathSeparator).last,
          ),
      };

      Loader.load(true);

      final UserProfileModel userProfileModel = await profileRepo
          .completeEmployeeProfile(params);

      if (userProfileModel.data != null) {
        final UserModel userModel = userProfileModel.data!;
        if (userModel.user != null) {
          await sharedPref.saveUserInfo(userModel.user!);
        }
        await sharedPref.saveHasProfileCompleted(
          userModel.profileCompleted ?? true,
        );
        commonController.userProfileModel = userProfileModel;
        commonController.update();

        showPrivacyConsentDialog(
          onAccepted: () {
            Get.offAllNamed(RouteHelper.dealerHome);
          },
        );
      }
    } on dio.DioException catch (error) {
      Utility.showAPIError(error);
    } catch (error) {
      debugPrint('EXCEPTION=>${error.toString()}');
    } finally {
      Loader.load(false);
    }
  }

  Future<void> callHelpline() async {
    try {
      await Utility.makeCall(AppConstants.supportHelpline.replaceAll('-', ''));
    } catch (_) {
      showErrorSnackBar(message: 'Unable to place call'.tr);
    }
  }

  Future<void> emailSupport() async {
    await Utility.sendSupportEmail();
  }

  void handleBack() {
    if (Get.previousRoute.isNotEmpty) {
      Get.back();
    } else {
      Get.offAllNamed(RouteHelper.userRole);
    }
  }

  String? validateEmail(final String? value) {
    final String trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Email cannot be empty'.tr;
    }
    if (!trimmed.isEmail) {
      return 'Please enter valid email'.tr;
    }
    return null;
  }

  String? validateReferralMobile(final String? value) {
    final String trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    if (trimmed.length != 10 || !RegExp(r'^\d{10}$').hasMatch(trimmed)) {
      return 'Please enter a valid 10-digit mobile number'.tr;
    }
    return null;
  }

  IdName? _findLocationItem(final List<IdName> items, final String name) {
    final String normalizedName = name.trim().toLowerCase();
    if (normalizedName.isEmpty) {
      return null;
    }
    for (final IdName item in items) {
      final String itemName = item.name?.trim().toLowerCase() ?? '';
      if (itemName == normalizedName ||
          itemName.contains(normalizedName) ||
          normalizedName.contains(itemName)) {
        return item;
      }
    }
    return null;
  }

  @override
  void onClose() {
    txtEmployeeName.dispose();
    txtCompanyName.dispose();
    txtDesignation.dispose();
    txtEmail.dispose();
    txtDetailedAddress.dispose();
    txtReferralName.dispose();
    txtReferralMobile.dispose();
    super.onClose();
  }
}
