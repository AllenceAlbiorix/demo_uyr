class TimeSlotResponseModel {
  List<dynamic>? bookslot;
  List<String>? availableDates;
  List<String>? allAvailableDatesFromSelected;

  TimeSlotResponseModel({
    this.bookslot,
    this.availableDates,
    this.allAvailableDatesFromSelected,
  });

  TimeSlotResponseModel.fromJson(Map<String, dynamic> json) {
    bookslot = json['bookslot'] as List?;
    availableDates = (json['available_dates'] as List?)?.map((dynamic e) => e as String).toList();
    allAvailableDatesFromSelected = (json['all_available_dates_from_selected'] as List?)?.map((dynamic e) => e as String).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};
    json['bookslot'] = bookslot;
    json['available_dates'] = availableDates;
    json['all_available_dates_from_selected'] = allAvailableDatesFromSelected;
    return json;
  }
}