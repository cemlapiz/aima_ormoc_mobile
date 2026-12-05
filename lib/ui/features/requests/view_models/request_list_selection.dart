import '../../../../domain/models/request_feed.dart';

/// Urgency choices supported by the donor's aggregate request cards.
enum RequestUrgency { all, emergency, regular }

/// Local ordering choices; default retains the backend's recommended order.
enum RequestSortOrder { recommended, mostNeeded, facilityName }

/// An immutable filter shared by the live feed and offline demo.
final class RequestListFilter {
  const RequestListFilter({
    this.urgency = RequestUrgency.all,
    this.facilityName,
  });

  final RequestUrgency urgency;
  final String? facilityName;

  bool get isActive => urgency != RequestUrgency.all || facilityName != null;

  @override
  bool operator ==(Object other) =>
      other is RequestListFilter &&
      other.urgency == urgency &&
      other.facilityName == facilityName;

  @override
  int get hashCode => Object.hash(urgency, facilityName);
}

/// Ephemeral list choices, replaced together whenever an intent changes them.
final class RequestListSelection {
  const RequestListSelection({
    this.query = '',
    this.filter = const RequestListFilter(),
    this.sortOrder = RequestSortOrder.recommended,
  });

  final String query;
  final RequestListFilter filter;
  final RequestSortOrder sortOrder;

  RequestListSelection copyWith({
    String? query,
    RequestListFilter? filter,
    RequestSortOrder? sortOrder,
  }) => RequestListSelection(
    query: query ?? this.query,
    filter: filter ?? this.filter,
    sortOrder: sortOrder ?? this.sortOrder,
  );

  @override
  bool operator ==(Object other) =>
      other is RequestListSelection &&
      other.query == query &&
      other.filter == filter &&
      other.sortOrder == sortOrder;

  @override
  int get hashCode => Object.hash(query, filter, sortOrder);
}

/// Matches aggregate fields only, without mutating the source feed.
List<RequestSummary> filterRequests(
  Iterable<RequestSummary> requests,
  RequestListSelection selection,
) {
  final query = selection.query.trim().toLowerCase();
  final filter = selection.filter;
  return requests.where((request) {
    final matchesUrgency = switch (filter.urgency) {
      RequestUrgency.all => true,
      RequestUrgency.emergency => request.isEmergency,
      RequestUrgency.regular => !request.isEmergency,
    };
    final matchesFacility =
        filter.facilityName == null ||
        request.facilityName == filter.facilityName;
    final matchesQuery =
        query.isEmpty ||
        request.reference.toLowerCase().contains(query) ||
        request.facilityName.toLowerCase().contains(query) ||
        request.bloodGroup.label.toLowerCase().contains(query);
    return matchesUrgency && matchesFacility && matchesQuery;
  }).toList();
}

/// Sorts a copy, preserving original feed order for ties and default ordering.
List<RequestSummary> sortRequests(
  Iterable<RequestSummary> requests,
  RequestSortOrder order,
) {
  final indexed = requests.indexed.toList();
  if (order != RequestSortOrder.recommended) {
    indexed.sort((a, b) {
      final comparison = switch (order) {
        RequestSortOrder.recommended => 0,
        RequestSortOrder.mostNeeded => b.$2.donationsNeeded.compareTo(
          a.$2.donationsNeeded,
        ),
        RequestSortOrder.facilityName =>
          a.$2.facilityName.toLowerCase().compareTo(
            b.$2.facilityName.toLowerCase(),
          ),
      };
      return comparison == 0 ? a.$1.compareTo(b.$1) : comparison;
    });
  }
  return List.unmodifiable(indexed.map((entry) => entry.$2));
}
