// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Establishment {

 int get id; String get name; String? get city;
/// Create a copy of Establishment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EstablishmentCopyWith<Establishment> get copyWith => _$EstablishmentCopyWithImpl<Establishment>(this as Establishment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Establishment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Establishment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.city, _this.city) || other.city == _this.city));
}


@override
int get hashCode {
  final _this = this as Establishment;
  return Object.hash(runtimeType,_this.id,_this.name,_this.city);
}

@override
String toString() {
  final _this = this as Establishment;
  return 'Establishment(id: ${_this.id}, name: ${_this.name}, city: ${_this.city})';
}


}

/// @nodoc
abstract mixin class $EstablishmentCopyWith<$Res>  {
  factory $EstablishmentCopyWith(Establishment value, $Res Function(Establishment) _then) = _$EstablishmentCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? city
});




}
/// @nodoc
class _$EstablishmentCopyWithImpl<$Res>
    implements $EstablishmentCopyWith<$Res> {
  _$EstablishmentCopyWithImpl(this._self, this._then);

  final Establishment _self;
  final $Res Function(Establishment) _then;

/// Create a copy of Establishment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? city = freezed,}) {
  return _then(Establishment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Establishment].
extension EstablishmentPatterns on Establishment {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Establishment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Establishment() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Establishment value)  $default,){
final _that = this;
switch (_that) {
case _Establishment():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Establishment value)?  $default,){
final _that = this;
switch (_that) {
case _Establishment() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? city)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Establishment() when $default != null:
return $default(_that.id,_that.name,_that.city);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? city)  $default,) {final _that = this;
switch (_that) {
case _Establishment():
return $default(_that.id,_that.name,_that.city);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? city)?  $default,) {final _that = this;
switch (_that) {
case _Establishment() when $default != null:
return $default(_that.id,_that.name,_that.city);case _:
  return null;

}
}

}

/// @nodoc


class _Establishment implements Establishment {
  const _Establishment({required this.id, required this.name, this.city});
  

@override final  int id;
@override final  String name;
@override final  String? city;

/// Create a copy of Establishment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EstablishmentCopyWith<_Establishment> get copyWith => __$EstablishmentCopyWithImpl<_Establishment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Establishment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.city, city) || other.city == city));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,city);
}

@override
String toString() {
    return 'Establishment(id: $id, name: $name, city: $city)';
}


}

/// @nodoc
abstract mixin class _$EstablishmentCopyWith<$Res> implements $EstablishmentCopyWith<$Res> {
  factory _$EstablishmentCopyWith(_Establishment value, $Res Function(_Establishment) _then) = __$EstablishmentCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? city
});




}
/// @nodoc
class __$EstablishmentCopyWithImpl<$Res>
    implements _$EstablishmentCopyWith<$Res> {
  __$EstablishmentCopyWithImpl(this._self, this._then);

  final _Establishment _self;
  final $Res Function(_Establishment) _then;

/// Create a copy of Establishment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? city = freezed,}) {
  return _then(_Establishment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ExpenseRow {

 int get id; String get number; String? get supplierName; int? get supplierId; String? get invoiceReference; ExpenseStatus get status; String? get category; String? get purchaseDate; String? get dueDate; String? get paidAt; PaymentMethod? get paymentMethod; double get totalHt; double get totalTva; double get total; bool get hasReceipt;
/// Create a copy of ExpenseRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseRowCopyWith<ExpenseRow> get copyWith => _$ExpenseRowCopyWithImpl<ExpenseRow>(this as ExpenseRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.supplierName, _this.supplierName) || other.supplierName == _this.supplierName)&&(identical(other.supplierId, _this.supplierId) || other.supplierId == _this.supplierId)&&(identical(other.invoiceReference, _this.invoiceReference) || other.invoiceReference == _this.invoiceReference)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.totalHt, _this.totalHt) || other.totalHt == _this.totalHt)&&(identical(other.totalTva, _this.totalTva) || other.totalTva == _this.totalTva)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.hasReceipt, _this.hasReceipt) || other.hasReceipt == _this.hasReceipt));
}


@override
int get hashCode {
  final _this = this as ExpenseRow;
  return Object.hash(runtimeType,_this.id,_this.number,_this.supplierName,_this.supplierId,_this.invoiceReference,_this.status,_this.category,_this.purchaseDate,_this.dueDate,_this.paidAt,_this.paymentMethod,_this.totalHt,_this.totalTva,_this.total,_this.hasReceipt);
}

@override
String toString() {
  final _this = this as ExpenseRow;
  return 'ExpenseRow(id: ${_this.id}, number: ${_this.number}, supplierName: ${_this.supplierName}, supplierId: ${_this.supplierId}, invoiceReference: ${_this.invoiceReference}, status: ${_this.status}, category: ${_this.category}, purchaseDate: ${_this.purchaseDate}, dueDate: ${_this.dueDate}, paidAt: ${_this.paidAt}, paymentMethod: ${_this.paymentMethod}, totalHt: ${_this.totalHt}, totalTva: ${_this.totalTva}, total: ${_this.total}, hasReceipt: ${_this.hasReceipt})';
}


}

/// @nodoc
abstract mixin class $ExpenseRowCopyWith<$Res>  {
  factory $ExpenseRowCopyWith(ExpenseRow value, $Res Function(ExpenseRow) _then) = _$ExpenseRowCopyWithImpl;
@useResult
$Res call({
 int id, String number, String? supplierName, int? supplierId, String? invoiceReference, ExpenseStatus status, String? category, String? purchaseDate, String? dueDate, String? paidAt, PaymentMethod? paymentMethod, double totalHt, double totalTva, double total, bool hasReceipt
});




}
/// @nodoc
class _$ExpenseRowCopyWithImpl<$Res>
    implements $ExpenseRowCopyWith<$Res> {
  _$ExpenseRowCopyWithImpl(this._self, this._then);

  final ExpenseRow _self;
  final $Res Function(ExpenseRow) _then;

/// Create a copy of ExpenseRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? supplierName = freezed,Object? supplierId = freezed,Object? invoiceReference = freezed,Object? status = null,Object? category = freezed,Object? purchaseDate = freezed,Object? dueDate = freezed,Object? paidAt = freezed,Object? paymentMethod = freezed,Object? totalHt = null,Object? totalTva = null,Object? total = null,Object? hasReceipt = null,}) {
  return _then(ExpenseRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,supplierName: freezed == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String?,supplierId: freezed == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as int?,invoiceReference: freezed == invoiceReference ? _self.invoiceReference : invoiceReference // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpenseStatus,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,totalHt: null == totalHt ? _self.totalHt : totalHt // ignore: cast_nullable_to_non_nullable
as double,totalTva: null == totalTva ? _self.totalTva : totalTva // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,hasReceipt: null == hasReceipt ? _self.hasReceipt : hasReceipt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseRow].
extension ExpenseRowPatterns on ExpenseRow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseRow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseRow value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseRow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseRow value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseRow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String number,  String? supplierName,  int? supplierId,  String? invoiceReference,  ExpenseStatus status,  String? category,  String? purchaseDate,  String? dueDate,  String? paidAt,  PaymentMethod? paymentMethod,  double totalHt,  double totalTva,  double total,  bool hasReceipt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseRow() when $default != null:
return $default(_that.id,_that.number,_that.supplierName,_that.supplierId,_that.invoiceReference,_that.status,_that.category,_that.purchaseDate,_that.dueDate,_that.paidAt,_that.paymentMethod,_that.totalHt,_that.totalTva,_that.total,_that.hasReceipt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String number,  String? supplierName,  int? supplierId,  String? invoiceReference,  ExpenseStatus status,  String? category,  String? purchaseDate,  String? dueDate,  String? paidAt,  PaymentMethod? paymentMethod,  double totalHt,  double totalTva,  double total,  bool hasReceipt)  $default,) {final _that = this;
switch (_that) {
case _ExpenseRow():
return $default(_that.id,_that.number,_that.supplierName,_that.supplierId,_that.invoiceReference,_that.status,_that.category,_that.purchaseDate,_that.dueDate,_that.paidAt,_that.paymentMethod,_that.totalHt,_that.totalTva,_that.total,_that.hasReceipt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String number,  String? supplierName,  int? supplierId,  String? invoiceReference,  ExpenseStatus status,  String? category,  String? purchaseDate,  String? dueDate,  String? paidAt,  PaymentMethod? paymentMethod,  double totalHt,  double totalTva,  double total,  bool hasReceipt)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseRow() when $default != null:
return $default(_that.id,_that.number,_that.supplierName,_that.supplierId,_that.invoiceReference,_that.status,_that.category,_that.purchaseDate,_that.dueDate,_that.paidAt,_that.paymentMethod,_that.totalHt,_that.totalTva,_that.total,_that.hasReceipt);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseRow implements ExpenseRow {
  const _ExpenseRow({required this.id, required this.number, this.supplierName, this.supplierId, this.invoiceReference, required this.status, this.category, this.purchaseDate, this.dueDate, this.paidAt, this.paymentMethod, required this.totalHt, required this.totalTva, required this.total, required this.hasReceipt});
  

@override final  int id;
@override final  String number;
@override final  String? supplierName;
@override final  int? supplierId;
@override final  String? invoiceReference;
@override final  ExpenseStatus status;
@override final  String? category;
@override final  String? purchaseDate;
@override final  String? dueDate;
@override final  String? paidAt;
@override final  PaymentMethod? paymentMethod;
@override final  double totalHt;
@override final  double totalTva;
@override final  double total;
@override final  bool hasReceipt;

/// Create a copy of ExpenseRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseRowCopyWith<_ExpenseRow> get copyWith => __$ExpenseRowCopyWithImpl<_ExpenseRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseRow&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.supplierName, supplierName) || other.supplierName == supplierName)&&(identical(other.supplierId, supplierId) || other.supplierId == supplierId)&&(identical(other.invoiceReference, invoiceReference) || other.invoiceReference == invoiceReference)&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.totalHt, totalHt) || other.totalHt == totalHt)&&(identical(other.totalTva, totalTva) || other.totalTva == totalTva)&&(identical(other.total, total) || other.total == total)&&(identical(other.hasReceipt, hasReceipt) || other.hasReceipt == hasReceipt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,number,supplierName,supplierId,invoiceReference,status,category,purchaseDate,dueDate,paidAt,paymentMethod,totalHt,totalTva,total,hasReceipt);
}

@override
String toString() {
    return 'ExpenseRow(id: $id, number: $number, supplierName: $supplierName, supplierId: $supplierId, invoiceReference: $invoiceReference, status: $status, category: $category, purchaseDate: $purchaseDate, dueDate: $dueDate, paidAt: $paidAt, paymentMethod: $paymentMethod, totalHt: $totalHt, totalTva: $totalTva, total: $total, hasReceipt: $hasReceipt)';
}


}

/// @nodoc
abstract mixin class _$ExpenseRowCopyWith<$Res> implements $ExpenseRowCopyWith<$Res> {
  factory _$ExpenseRowCopyWith(_ExpenseRow value, $Res Function(_ExpenseRow) _then) = __$ExpenseRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String number, String? supplierName, int? supplierId, String? invoiceReference, ExpenseStatus status, String? category, String? purchaseDate, String? dueDate, String? paidAt, PaymentMethod? paymentMethod, double totalHt, double totalTva, double total, bool hasReceipt
});




}
/// @nodoc
class __$ExpenseRowCopyWithImpl<$Res>
    implements _$ExpenseRowCopyWith<$Res> {
  __$ExpenseRowCopyWithImpl(this._self, this._then);

  final _ExpenseRow _self;
  final $Res Function(_ExpenseRow) _then;

/// Create a copy of ExpenseRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? supplierName = freezed,Object? supplierId = freezed,Object? invoiceReference = freezed,Object? status = null,Object? category = freezed,Object? purchaseDate = freezed,Object? dueDate = freezed,Object? paidAt = freezed,Object? paymentMethod = freezed,Object? totalHt = null,Object? totalTva = null,Object? total = null,Object? hasReceipt = null,}) {
  return _then(_ExpenseRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,supplierName: freezed == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String?,supplierId: freezed == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as int?,invoiceReference: freezed == invoiceReference ? _self.invoiceReference : invoiceReference // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpenseStatus,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,totalHt: null == totalHt ? _self.totalHt : totalHt // ignore: cast_nullable_to_non_nullable
as double,totalTva: null == totalTva ? _self.totalTva : totalTva // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,hasReceipt: null == hasReceipt ? _self.hasReceipt : hasReceipt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ExpensePage {

 List<ExpenseRow> get items; String? get nextCursor;
/// Create a copy of ExpensePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpensePageCopyWith<ExpensePage> get copyWith => _$ExpensePageCopyWithImpl<ExpensePage>(this as ExpensePage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpensePage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpensePage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}


@override
int get hashCode {
  final _this = this as ExpensePage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextCursor);
}

@override
String toString() {
  final _this = this as ExpensePage;
  return 'ExpensePage(items: ${_this.items}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $ExpensePageCopyWith<$Res>  {
  factory $ExpensePageCopyWith(ExpensePage value, $Res Function(ExpensePage) _then) = _$ExpensePageCopyWithImpl;
@useResult
$Res call({
 List<ExpenseRow> items, String? nextCursor
});




}
/// @nodoc
class _$ExpensePageCopyWithImpl<$Res>
    implements $ExpensePageCopyWith<$Res> {
  _$ExpensePageCopyWithImpl(this._self, this._then);

  final ExpensePage _self;
  final $Res Function(ExpensePage) _then;

/// Create a copy of ExpensePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextCursor = freezed,}) {
  return _then(ExpensePage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ExpenseRow>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpensePage].
extension ExpensePagePatterns on ExpensePage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpensePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpensePage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpensePage value)  $default,){
final _that = this;
switch (_that) {
case _ExpensePage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpensePage value)?  $default,){
final _that = this;
switch (_that) {
case _ExpensePage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ExpenseRow> items,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpensePage() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ExpenseRow> items,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _ExpensePage():
return $default(_that.items,_that.nextCursor);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ExpenseRow> items,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _ExpensePage() when $default != null:
return $default(_that.items,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc


class _ExpensePage implements ExpensePage {
  const _ExpensePage({required  List<ExpenseRow> items, this.nextCursor}): _items = items;
  

 final  List<ExpenseRow> _items;
@override List<ExpenseRow> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? nextCursor;

/// Create a copy of ExpensePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpensePageCopyWith<_ExpensePage> get copyWith => __$ExpensePageCopyWithImpl<_ExpensePage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpensePage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextCursor);
}

@override
String toString() {
    return 'ExpensePage(items: $items, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$ExpensePageCopyWith<$Res> implements $ExpensePageCopyWith<$Res> {
  factory _$ExpensePageCopyWith(_ExpensePage value, $Res Function(_ExpensePage) _then) = __$ExpensePageCopyWithImpl;
@override @useResult
$Res call({
 List<ExpenseRow> items, String? nextCursor
});




}
/// @nodoc
class __$ExpensePageCopyWithImpl<$Res>
    implements _$ExpensePageCopyWith<$Res> {
  __$ExpensePageCopyWithImpl(this._self, this._then);

  final _ExpensePage _self;
  final $Res Function(_ExpensePage) _then;

/// Create a copy of ExpensePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextCursor = freezed,}) {
  return _then(_ExpensePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ExpenseRow>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ExpenseItem {

 int? get id; String get name; double get quantity; String? get unit; double get unitPrice; double get taxRate; double get totalHt; String? get category; int? get ingredientId; double? get ingredientQuantity;
/// Create a copy of ExpenseItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseItemCopyWith<ExpenseItem> get copyWith => _$ExpenseItemCopyWithImpl<ExpenseItem>(this as ExpenseItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.taxRate, _this.taxRate) || other.taxRate == _this.taxRate)&&(identical(other.totalHt, _this.totalHt) || other.totalHt == _this.totalHt)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.ingredientId, _this.ingredientId) || other.ingredientId == _this.ingredientId)&&(identical(other.ingredientQuantity, _this.ingredientQuantity) || other.ingredientQuantity == _this.ingredientQuantity));
}


@override
int get hashCode {
  final _this = this as ExpenseItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.unitPrice,_this.taxRate,_this.totalHt,_this.category,_this.ingredientId,_this.ingredientQuantity);
}

@override
String toString() {
  final _this = this as ExpenseItem;
  return 'ExpenseItem(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, unitPrice: ${_this.unitPrice}, taxRate: ${_this.taxRate}, totalHt: ${_this.totalHt}, category: ${_this.category}, ingredientId: ${_this.ingredientId}, ingredientQuantity: ${_this.ingredientQuantity})';
}


}

/// @nodoc
abstract mixin class $ExpenseItemCopyWith<$Res>  {
  factory $ExpenseItemCopyWith(ExpenseItem value, $Res Function(ExpenseItem) _then) = _$ExpenseItemCopyWithImpl;
@useResult
$Res call({
 int? id, String name, double quantity, String? unit, double unitPrice, double taxRate, double totalHt, String? category, int? ingredientId, double? ingredientQuantity
});




}
/// @nodoc
class _$ExpenseItemCopyWithImpl<$Res>
    implements $ExpenseItemCopyWith<$Res> {
  _$ExpenseItemCopyWithImpl(this._self, this._then);

  final ExpenseItem _self;
  final $Res Function(ExpenseItem) _then;

/// Create a copy of ExpenseItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? quantity = null,Object? unit = freezed,Object? unitPrice = null,Object? taxRate = null,Object? totalHt = null,Object? category = freezed,Object? ingredientId = freezed,Object? ingredientQuantity = freezed,}) {
  return _then(ExpenseItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as double,totalHt: null == totalHt ? _self.totalHt : totalHt // ignore: cast_nullable_to_non_nullable
as double,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,ingredientId: freezed == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as int?,ingredientQuantity: freezed == ingredientQuantity ? _self.ingredientQuantity : ingredientQuantity // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseItem].
extension ExpenseItemPatterns on ExpenseItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseItem value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseItem value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  double quantity,  String? unit,  double unitPrice,  double taxRate,  double totalHt,  String? category,  int? ingredientId,  double? ingredientQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseItem() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.unitPrice,_that.taxRate,_that.totalHt,_that.category,_that.ingredientId,_that.ingredientQuantity);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  double quantity,  String? unit,  double unitPrice,  double taxRate,  double totalHt,  String? category,  int? ingredientId,  double? ingredientQuantity)  $default,) {final _that = this;
switch (_that) {
case _ExpenseItem():
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.unitPrice,_that.taxRate,_that.totalHt,_that.category,_that.ingredientId,_that.ingredientQuantity);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  double quantity,  String? unit,  double unitPrice,  double taxRate,  double totalHt,  String? category,  int? ingredientId,  double? ingredientQuantity)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseItem() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.unitPrice,_that.taxRate,_that.totalHt,_that.category,_that.ingredientId,_that.ingredientQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseItem extends ExpenseItem {
  const _ExpenseItem({this.id, required this.name, required this.quantity, this.unit, required this.unitPrice, required this.taxRate, required this.totalHt, this.category, this.ingredientId, this.ingredientQuantity}): super._();
  

@override final  int? id;
@override final  String name;
@override final  double quantity;
@override final  String? unit;
@override final  double unitPrice;
@override final  double taxRate;
@override final  double totalHt;
@override final  String? category;
@override final  int? ingredientId;
@override final  double? ingredientQuantity;

/// Create a copy of ExpenseItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseItemCopyWith<_ExpenseItem> get copyWith => __$ExpenseItemCopyWithImpl<_ExpenseItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.totalHt, totalHt) || other.totalHt == totalHt)&&(identical(other.category, category) || other.category == category)&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.ingredientQuantity, ingredientQuantity) || other.ingredientQuantity == ingredientQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,unitPrice,taxRate,totalHt,category,ingredientId,ingredientQuantity);
}

@override
String toString() {
    return 'ExpenseItem(id: $id, name: $name, quantity: $quantity, unit: $unit, unitPrice: $unitPrice, taxRate: $taxRate, totalHt: $totalHt, category: $category, ingredientId: $ingredientId, ingredientQuantity: $ingredientQuantity)';
}


}

/// @nodoc
abstract mixin class _$ExpenseItemCopyWith<$Res> implements $ExpenseItemCopyWith<$Res> {
  factory _$ExpenseItemCopyWith(_ExpenseItem value, $Res Function(_ExpenseItem) _then) = __$ExpenseItemCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, double quantity, String? unit, double unitPrice, double taxRate, double totalHt, String? category, int? ingredientId, double? ingredientQuantity
});




}
/// @nodoc
class __$ExpenseItemCopyWithImpl<$Res>
    implements _$ExpenseItemCopyWith<$Res> {
  __$ExpenseItemCopyWithImpl(this._self, this._then);

  final _ExpenseItem _self;
  final $Res Function(_ExpenseItem) _then;

/// Create a copy of ExpenseItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? quantity = null,Object? unit = freezed,Object? unitPrice = null,Object? taxRate = null,Object? totalHt = null,Object? category = freezed,Object? ingredientId = freezed,Object? ingredientQuantity = freezed,}) {
  return _then(_ExpenseItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as double,totalHt: null == totalHt ? _self.totalHt : totalHt // ignore: cast_nullable_to_non_nullable
as double,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,ingredientId: freezed == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as int?,ingredientQuantity: freezed == ingredientQuantity ? _self.ingredientQuantity : ingredientQuantity // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$ExpenseDetail {

 int get id; String get number; ExpenseStatus get status; String? get supplierName; int? get supplierId; String? get category; String? get purchaseDate; String? get dueDate; String? get paidAt; String? get invoiceReference; bool get hasReceipt; double get subtotal; double get tax; double get total; PaymentMethod? get paymentMethod; String? get notes; List<ExpenseItem> get items;
/// Create a copy of ExpenseDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseDetailCopyWith<ExpenseDetail> get copyWith => _$ExpenseDetailCopyWithImpl<ExpenseDetail>(this as ExpenseDetail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.supplierName, _this.supplierName) || other.supplierName == _this.supplierName)&&(identical(other.supplierId, _this.supplierId) || other.supplierId == _this.supplierId)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt)&&(identical(other.invoiceReference, _this.invoiceReference) || other.invoiceReference == _this.invoiceReference)&&(identical(other.hasReceipt, _this.hasReceipt) || other.hasReceipt == _this.hasReceipt)&&(identical(other.subtotal, _this.subtotal) || other.subtotal == _this.subtotal)&&(identical(other.tax, _this.tax) || other.tax == _this.tax)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as ExpenseDetail;
  return Object.hash(runtimeType,_this.id,_this.number,_this.status,_this.supplierName,_this.supplierId,_this.category,_this.purchaseDate,_this.dueDate,_this.paidAt,_this.invoiceReference,_this.hasReceipt,_this.subtotal,_this.tax,_this.total,_this.paymentMethod,_this.notes,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ExpenseDetail;
  return 'ExpenseDetail(id: ${_this.id}, number: ${_this.number}, status: ${_this.status}, supplierName: ${_this.supplierName}, supplierId: ${_this.supplierId}, category: ${_this.category}, purchaseDate: ${_this.purchaseDate}, dueDate: ${_this.dueDate}, paidAt: ${_this.paidAt}, invoiceReference: ${_this.invoiceReference}, hasReceipt: ${_this.hasReceipt}, subtotal: ${_this.subtotal}, tax: ${_this.tax}, total: ${_this.total}, paymentMethod: ${_this.paymentMethod}, notes: ${_this.notes}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ExpenseDetailCopyWith<$Res>  {
  factory $ExpenseDetailCopyWith(ExpenseDetail value, $Res Function(ExpenseDetail) _then) = _$ExpenseDetailCopyWithImpl;
@useResult
$Res call({
 int id, String number, ExpenseStatus status, String? supplierName, int? supplierId, String? category, String? purchaseDate, String? dueDate, String? paidAt, String? invoiceReference, bool hasReceipt, double subtotal, double tax, double total, PaymentMethod? paymentMethod, String? notes, List<ExpenseItem> items
});




}
/// @nodoc
class _$ExpenseDetailCopyWithImpl<$Res>
    implements $ExpenseDetailCopyWith<$Res> {
  _$ExpenseDetailCopyWithImpl(this._self, this._then);

  final ExpenseDetail _self;
  final $Res Function(ExpenseDetail) _then;

/// Create a copy of ExpenseDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? status = null,Object? supplierName = freezed,Object? supplierId = freezed,Object? category = freezed,Object? purchaseDate = freezed,Object? dueDate = freezed,Object? paidAt = freezed,Object? invoiceReference = freezed,Object? hasReceipt = null,Object? subtotal = null,Object? tax = null,Object? total = null,Object? paymentMethod = freezed,Object? notes = freezed,Object? items = null,}) {
  return _then(ExpenseDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpenseStatus,supplierName: freezed == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String?,supplierId: freezed == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String?,invoiceReference: freezed == invoiceReference ? _self.invoiceReference : invoiceReference // ignore: cast_nullable_to_non_nullable
as String?,hasReceipt: null == hasReceipt ? _self.hasReceipt : hasReceipt // ignore: cast_nullable_to_non_nullable
as bool,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,tax: null == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ExpenseItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseDetail].
extension ExpenseDetailPatterns on ExpenseDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseDetail value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String number,  ExpenseStatus status,  String? supplierName,  int? supplierId,  String? category,  String? purchaseDate,  String? dueDate,  String? paidAt,  String? invoiceReference,  bool hasReceipt,  double subtotal,  double tax,  double total,  PaymentMethod? paymentMethod,  String? notes,  List<ExpenseItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseDetail() when $default != null:
return $default(_that.id,_that.number,_that.status,_that.supplierName,_that.supplierId,_that.category,_that.purchaseDate,_that.dueDate,_that.paidAt,_that.invoiceReference,_that.hasReceipt,_that.subtotal,_that.tax,_that.total,_that.paymentMethod,_that.notes,_that.items);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String number,  ExpenseStatus status,  String? supplierName,  int? supplierId,  String? category,  String? purchaseDate,  String? dueDate,  String? paidAt,  String? invoiceReference,  bool hasReceipt,  double subtotal,  double tax,  double total,  PaymentMethod? paymentMethod,  String? notes,  List<ExpenseItem> items)  $default,) {final _that = this;
switch (_that) {
case _ExpenseDetail():
return $default(_that.id,_that.number,_that.status,_that.supplierName,_that.supplierId,_that.category,_that.purchaseDate,_that.dueDate,_that.paidAt,_that.invoiceReference,_that.hasReceipt,_that.subtotal,_that.tax,_that.total,_that.paymentMethod,_that.notes,_that.items);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String number,  ExpenseStatus status,  String? supplierName,  int? supplierId,  String? category,  String? purchaseDate,  String? dueDate,  String? paidAt,  String? invoiceReference,  bool hasReceipt,  double subtotal,  double tax,  double total,  PaymentMethod? paymentMethod,  String? notes,  List<ExpenseItem> items)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseDetail() when $default != null:
return $default(_that.id,_that.number,_that.status,_that.supplierName,_that.supplierId,_that.category,_that.purchaseDate,_that.dueDate,_that.paidAt,_that.invoiceReference,_that.hasReceipt,_that.subtotal,_that.tax,_that.total,_that.paymentMethod,_that.notes,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseDetail implements ExpenseDetail {
  const _ExpenseDetail({required this.id, required this.number, required this.status, this.supplierName, this.supplierId, this.category, this.purchaseDate, this.dueDate, this.paidAt, this.invoiceReference, required this.hasReceipt, required this.subtotal, required this.tax, required this.total, this.paymentMethod, this.notes, required  List<ExpenseItem> items}): _items = items;
  

@override final  int id;
@override final  String number;
@override final  ExpenseStatus status;
@override final  String? supplierName;
@override final  int? supplierId;
@override final  String? category;
@override final  String? purchaseDate;
@override final  String? dueDate;
@override final  String? paidAt;
@override final  String? invoiceReference;
@override final  bool hasReceipt;
@override final  double subtotal;
@override final  double tax;
@override final  double total;
@override final  PaymentMethod? paymentMethod;
@override final  String? notes;
 final  List<ExpenseItem> _items;
@override List<ExpenseItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ExpenseDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseDetailCopyWith<_ExpenseDetail> get copyWith => __$ExpenseDetailCopyWithImpl<_ExpenseDetail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.status, status) || other.status == status)&&(identical(other.supplierName, supplierName) || other.supplierName == supplierName)&&(identical(other.supplierId, supplierId) || other.supplierId == supplierId)&&(identical(other.category, category) || other.category == category)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt)&&(identical(other.invoiceReference, invoiceReference) || other.invoiceReference == invoiceReference)&&(identical(other.hasReceipt, hasReceipt) || other.hasReceipt == hasReceipt)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.total, total) || other.total == total)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,number,status,supplierName,supplierId,category,purchaseDate,dueDate,paidAt,invoiceReference,hasReceipt,subtotal,tax,total,paymentMethod,notes,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ExpenseDetail(id: $id, number: $number, status: $status, supplierName: $supplierName, supplierId: $supplierId, category: $category, purchaseDate: $purchaseDate, dueDate: $dueDate, paidAt: $paidAt, invoiceReference: $invoiceReference, hasReceipt: $hasReceipt, subtotal: $subtotal, tax: $tax, total: $total, paymentMethod: $paymentMethod, notes: $notes, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ExpenseDetailCopyWith<$Res> implements $ExpenseDetailCopyWith<$Res> {
  factory _$ExpenseDetailCopyWith(_ExpenseDetail value, $Res Function(_ExpenseDetail) _then) = __$ExpenseDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String number, ExpenseStatus status, String? supplierName, int? supplierId, String? category, String? purchaseDate, String? dueDate, String? paidAt, String? invoiceReference, bool hasReceipt, double subtotal, double tax, double total, PaymentMethod? paymentMethod, String? notes, List<ExpenseItem> items
});




}
/// @nodoc
class __$ExpenseDetailCopyWithImpl<$Res>
    implements _$ExpenseDetailCopyWith<$Res> {
  __$ExpenseDetailCopyWithImpl(this._self, this._then);

  final _ExpenseDetail _self;
  final $Res Function(_ExpenseDetail) _then;

/// Create a copy of ExpenseDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? status = null,Object? supplierName = freezed,Object? supplierId = freezed,Object? category = freezed,Object? purchaseDate = freezed,Object? dueDate = freezed,Object? paidAt = freezed,Object? invoiceReference = freezed,Object? hasReceipt = null,Object? subtotal = null,Object? tax = null,Object? total = null,Object? paymentMethod = freezed,Object? notes = freezed,Object? items = null,}) {
  return _then(_ExpenseDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExpenseStatus,supplierName: freezed == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String?,supplierId: freezed == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as int?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as String?,invoiceReference: freezed == invoiceReference ? _self.invoiceReference : invoiceReference // ignore: cast_nullable_to_non_nullable
as String?,hasReceipt: null == hasReceipt ? _self.hasReceipt : hasReceipt // ignore: cast_nullable_to_non_nullable
as bool,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,tax: null == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ExpenseItem>,
  ));
}


}

/// @nodoc
mixin _$Category {

 String get key; String get label; String get account; String? get accountLabel; String? get examples;
/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCopyWith<Category> get copyWith => _$CategoryCopyWithImpl<Category>(this as Category, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Category;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Category&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.accountLabel, _this.accountLabel) || other.accountLabel == _this.accountLabel)&&(identical(other.examples, _this.examples) || other.examples == _this.examples));
}


@override
int get hashCode {
  final _this = this as Category;
  return Object.hash(runtimeType,_this.key,_this.label,_this.account,_this.accountLabel,_this.examples);
}

@override
String toString() {
  final _this = this as Category;
  return 'Category(key: ${_this.key}, label: ${_this.label}, account: ${_this.account}, accountLabel: ${_this.accountLabel}, examples: ${_this.examples})';
}


}

/// @nodoc
abstract mixin class $CategoryCopyWith<$Res>  {
  factory $CategoryCopyWith(Category value, $Res Function(Category) _then) = _$CategoryCopyWithImpl;
@useResult
$Res call({
 String key, String label, String account, String? accountLabel, String? examples
});




}
/// @nodoc
class _$CategoryCopyWithImpl<$Res>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._self, this._then);

  final Category _self;
  final $Res Function(Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? account = null,Object? accountLabel = freezed,Object? examples = freezed,}) {
  return _then(Category(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,accountLabel: freezed == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String?,examples: freezed == examples ? _self.examples : examples // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Category].
extension CategoryPatterns on Category {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Category value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Category value)  $default,){
final _that = this;
switch (_that) {
case _Category():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Category value)?  $default,){
final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String account,  String? accountLabel,  String? examples)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.key,_that.label,_that.account,_that.accountLabel,_that.examples);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String account,  String? accountLabel,  String? examples)  $default,) {final _that = this;
switch (_that) {
case _Category():
return $default(_that.key,_that.label,_that.account,_that.accountLabel,_that.examples);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String account,  String? accountLabel,  String? examples)?  $default,) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.key,_that.label,_that.account,_that.accountLabel,_that.examples);case _:
  return null;

}
}

}

/// @nodoc


class _Category implements Category {
  const _Category({required this.key, required this.label, required this.account, this.accountLabel, this.examples});
  

@override final  String key;
@override final  String label;
@override final  String account;
@override final  String? accountLabel;
@override final  String? examples;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryCopyWith<_Category> get copyWith => __$CategoryCopyWithImpl<_Category>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Category&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.account, account) || other.account == account)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.examples, examples) || other.examples == examples));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,label,account,accountLabel,examples);
}

@override
String toString() {
    return 'Category(key: $key, label: $label, account: $account, accountLabel: $accountLabel, examples: $examples)';
}


}

/// @nodoc
abstract mixin class _$CategoryCopyWith<$Res> implements $CategoryCopyWith<$Res> {
  factory _$CategoryCopyWith(_Category value, $Res Function(_Category) _then) = __$CategoryCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String account, String? accountLabel, String? examples
});




}
/// @nodoc
class __$CategoryCopyWithImpl<$Res>
    implements _$CategoryCopyWith<$Res> {
  __$CategoryCopyWithImpl(this._self, this._then);

  final _Category _self;
  final $Res Function(_Category) _then;

/// Create a copy of Category
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? account = null,Object? accountLabel = freezed,Object? examples = freezed,}) {
  return _then(_Category(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,accountLabel: freezed == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String?,examples: freezed == examples ? _self.examples : examples // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CategoryGroup {

 String get key; String get label; List<Category> get categories;
/// Create a copy of CategoryGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryGroupCopyWith<CategoryGroup> get copyWith => _$CategoryGroupCopyWithImpl<CategoryGroup>(this as CategoryGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryGroup&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&const DeepCollectionEquality().equals(other.categories, _this.categories));
}


@override
int get hashCode {
  final _this = this as CategoryGroup;
  return Object.hash(runtimeType,_this.key,_this.label,const DeepCollectionEquality().hash(_this.categories));
}

@override
String toString() {
  final _this = this as CategoryGroup;
  return 'CategoryGroup(key: ${_this.key}, label: ${_this.label}, categories: ${_this.categories})';
}


}

/// @nodoc
abstract mixin class $CategoryGroupCopyWith<$Res>  {
  factory $CategoryGroupCopyWith(CategoryGroup value, $Res Function(CategoryGroup) _then) = _$CategoryGroupCopyWithImpl;
@useResult
$Res call({
 String key, String label, List<Category> categories
});




}
/// @nodoc
class _$CategoryGroupCopyWithImpl<$Res>
    implements $CategoryGroupCopyWith<$Res> {
  _$CategoryGroupCopyWithImpl(this._self, this._then);

  final CategoryGroup _self;
  final $Res Function(CategoryGroup) _then;

/// Create a copy of CategoryGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? categories = null,}) {
  return _then(CategoryGroup(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryGroup].
extension CategoryGroupPatterns on CategoryGroup {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryGroup() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryGroup value)  $default,){
final _that = this;
switch (_that) {
case _CategoryGroup():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryGroup value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryGroup() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  List<Category> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryGroup() when $default != null:
return $default(_that.key,_that.label,_that.categories);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  List<Category> categories)  $default,) {final _that = this;
switch (_that) {
case _CategoryGroup():
return $default(_that.key,_that.label,_that.categories);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  List<Category> categories)?  $default,) {final _that = this;
switch (_that) {
case _CategoryGroup() when $default != null:
return $default(_that.key,_that.label,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryGroup implements CategoryGroup {
  const _CategoryGroup({required this.key, required this.label, required  List<Category> categories}): _categories = categories;
  

@override final  String key;
@override final  String label;
 final  List<Category> _categories;
@override List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of CategoryGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryGroupCopyWith<_CategoryGroup> get copyWith => __$CategoryGroupCopyWithImpl<_CategoryGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryGroup&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.categories, _categories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,label,const DeepCollectionEquality().hash(_categories));
}

@override
String toString() {
    return 'CategoryGroup(key: $key, label: $label, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$CategoryGroupCopyWith<$Res> implements $CategoryGroupCopyWith<$Res> {
  factory _$CategoryGroupCopyWith(_CategoryGroup value, $Res Function(_CategoryGroup) _then) = __$CategoryGroupCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, List<Category> categories
});




}
/// @nodoc
class __$CategoryGroupCopyWithImpl<$Res>
    implements _$CategoryGroupCopyWith<$Res> {
  __$CategoryGroupCopyWithImpl(this._self, this._then);

  final _CategoryGroup _self;
  final $Res Function(_CategoryGroup) _then;

/// Create a copy of CategoryGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? categories = null,}) {
  return _then(_CategoryGroup(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,
  ));
}


}

/// @nodoc
mixin _$StatsGroup {

 String get key; String get label; String? get account; double get ht; double get ttc; int get count; double get sharePct;
/// Create a copy of StatsGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsGroupCopyWith<StatsGroup> get copyWith => _$StatsGroupCopyWithImpl<StatsGroup>(this as StatsGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatsGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsGroup&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.ht, _this.ht) || other.ht == _this.ht)&&(identical(other.ttc, _this.ttc) || other.ttc == _this.ttc)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.sharePct, _this.sharePct) || other.sharePct == _this.sharePct));
}


@override
int get hashCode {
  final _this = this as StatsGroup;
  return Object.hash(runtimeType,_this.key,_this.label,_this.account,_this.ht,_this.ttc,_this.count,_this.sharePct);
}

@override
String toString() {
  final _this = this as StatsGroup;
  return 'StatsGroup(key: ${_this.key}, label: ${_this.label}, account: ${_this.account}, ht: ${_this.ht}, ttc: ${_this.ttc}, count: ${_this.count}, sharePct: ${_this.sharePct})';
}


}

/// @nodoc
abstract mixin class $StatsGroupCopyWith<$Res>  {
  factory $StatsGroupCopyWith(StatsGroup value, $Res Function(StatsGroup) _then) = _$StatsGroupCopyWithImpl;
@useResult
$Res call({
 String key, String label, String? account, double ht, double ttc, int count, double sharePct
});




}
/// @nodoc
class _$StatsGroupCopyWithImpl<$Res>
    implements $StatsGroupCopyWith<$Res> {
  _$StatsGroupCopyWithImpl(this._self, this._then);

  final StatsGroup _self;
  final $Res Function(StatsGroup) _then;

/// Create a copy of StatsGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? account = freezed,Object? ht = null,Object? ttc = null,Object? count = null,Object? sharePct = null,}) {
  return _then(StatsGroup(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String?,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,ttc: null == ttc ? _self.ttc : ttc // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,sharePct: null == sharePct ? _self.sharePct : sharePct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsGroup].
extension StatsGroupPatterns on StatsGroup {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsGroup() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsGroup value)  $default,){
final _that = this;
switch (_that) {
case _StatsGroup():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsGroup value)?  $default,){
final _that = this;
switch (_that) {
case _StatsGroup() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String? account,  double ht,  double ttc,  int count,  double sharePct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsGroup() when $default != null:
return $default(_that.key,_that.label,_that.account,_that.ht,_that.ttc,_that.count,_that.sharePct);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String? account,  double ht,  double ttc,  int count,  double sharePct)  $default,) {final _that = this;
switch (_that) {
case _StatsGroup():
return $default(_that.key,_that.label,_that.account,_that.ht,_that.ttc,_that.count,_that.sharePct);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String? account,  double ht,  double ttc,  int count,  double sharePct)?  $default,) {final _that = this;
switch (_that) {
case _StatsGroup() when $default != null:
return $default(_that.key,_that.label,_that.account,_that.ht,_that.ttc,_that.count,_that.sharePct);case _:
  return null;

}
}

}

/// @nodoc


class _StatsGroup implements StatsGroup {
  const _StatsGroup({required this.key, required this.label, this.account, required this.ht, required this.ttc, required this.count, required this.sharePct});
  

@override final  String key;
@override final  String label;
@override final  String? account;
@override final  double ht;
@override final  double ttc;
@override final  int count;
@override final  double sharePct;

/// Create a copy of StatsGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsGroupCopyWith<_StatsGroup> get copyWith => __$StatsGroupCopyWithImpl<_StatsGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsGroup&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.account, account) || other.account == account)&&(identical(other.ht, ht) || other.ht == ht)&&(identical(other.ttc, ttc) || other.ttc == ttc)&&(identical(other.count, count) || other.count == count)&&(identical(other.sharePct, sharePct) || other.sharePct == sharePct));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,label,account,ht,ttc,count,sharePct);
}

@override
String toString() {
    return 'StatsGroup(key: $key, label: $label, account: $account, ht: $ht, ttc: $ttc, count: $count, sharePct: $sharePct)';
}


}

/// @nodoc
abstract mixin class _$StatsGroupCopyWith<$Res> implements $StatsGroupCopyWith<$Res> {
  factory _$StatsGroupCopyWith(_StatsGroup value, $Res Function(_StatsGroup) _then) = __$StatsGroupCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String? account, double ht, double ttc, int count, double sharePct
});




}
/// @nodoc
class __$StatsGroupCopyWithImpl<$Res>
    implements _$StatsGroupCopyWith<$Res> {
  __$StatsGroupCopyWithImpl(this._self, this._then);

  final _StatsGroup _self;
  final $Res Function(_StatsGroup) _then;

/// Create a copy of StatsGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? account = freezed,Object? ht = null,Object? ttc = null,Object? count = null,Object? sharePct = null,}) {
  return _then(_StatsGroup(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String?,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,ttc: null == ttc ? _self.ttc : ttc // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,sharePct: null == sharePct ? _self.sharePct : sharePct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$ExpenseStats {

 int get count; double get totalHt; double get totalTva; double get totalTtc; double get paidTtc; double get toPayTtc; int get missingReceipts; List<StatsGroup> get groups; VatSummary? get vat;
/// Create a copy of ExpenseStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseStatsCopyWith<ExpenseStats> get copyWith => _$ExpenseStatsCopyWithImpl<ExpenseStats>(this as ExpenseStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseStats&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.totalHt, _this.totalHt) || other.totalHt == _this.totalHt)&&(identical(other.totalTva, _this.totalTva) || other.totalTva == _this.totalTva)&&(identical(other.totalTtc, _this.totalTtc) || other.totalTtc == _this.totalTtc)&&(identical(other.paidTtc, _this.paidTtc) || other.paidTtc == _this.paidTtc)&&(identical(other.toPayTtc, _this.toPayTtc) || other.toPayTtc == _this.toPayTtc)&&(identical(other.missingReceipts, _this.missingReceipts) || other.missingReceipts == _this.missingReceipts)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&(identical(other.vat, _this.vat) || other.vat == _this.vat));
}


@override
int get hashCode {
  final _this = this as ExpenseStats;
  return Object.hash(runtimeType,_this.count,_this.totalHt,_this.totalTva,_this.totalTtc,_this.paidTtc,_this.toPayTtc,_this.missingReceipts,const DeepCollectionEquality().hash(_this.groups),_this.vat);
}

@override
String toString() {
  final _this = this as ExpenseStats;
  return 'ExpenseStats(count: ${_this.count}, totalHt: ${_this.totalHt}, totalTva: ${_this.totalTva}, totalTtc: ${_this.totalTtc}, paidTtc: ${_this.paidTtc}, toPayTtc: ${_this.toPayTtc}, missingReceipts: ${_this.missingReceipts}, groups: ${_this.groups}, vat: ${_this.vat})';
}


}

/// @nodoc
abstract mixin class $ExpenseStatsCopyWith<$Res>  {
  factory $ExpenseStatsCopyWith(ExpenseStats value, $Res Function(ExpenseStats) _then) = _$ExpenseStatsCopyWithImpl;
@useResult
$Res call({
 int count, double totalHt, double totalTva, double totalTtc, double paidTtc, double toPayTtc, int missingReceipts, List<StatsGroup> groups, VatSummary? vat
});




}
/// @nodoc
class _$ExpenseStatsCopyWithImpl<$Res>
    implements $ExpenseStatsCopyWith<$Res> {
  _$ExpenseStatsCopyWithImpl(this._self, this._then);

  final ExpenseStats _self;
  final $Res Function(ExpenseStats) _then;

/// Create a copy of ExpenseStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? totalHt = null,Object? totalTva = null,Object? totalTtc = null,Object? paidTtc = null,Object? toPayTtc = null,Object? missingReceipts = null,Object? groups = null,Object? vat = freezed,}) {
  return _then(ExpenseStats(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalHt: null == totalHt ? _self.totalHt : totalHt // ignore: cast_nullable_to_non_nullable
as double,totalTva: null == totalTva ? _self.totalTva : totalTva // ignore: cast_nullable_to_non_nullable
as double,totalTtc: null == totalTtc ? _self.totalTtc : totalTtc // ignore: cast_nullable_to_non_nullable
as double,paidTtc: null == paidTtc ? _self.paidTtc : paidTtc // ignore: cast_nullable_to_non_nullable
as double,toPayTtc: null == toPayTtc ? _self.toPayTtc : toPayTtc // ignore: cast_nullable_to_non_nullable
as double,missingReceipts: null == missingReceipts ? _self.missingReceipts : missingReceipts // ignore: cast_nullable_to_non_nullable
as int,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<StatsGroup>,vat: freezed == vat ? _self.vat : vat // ignore: cast_nullable_to_non_nullable
as VatSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseStats].
extension ExpenseStatsPatterns on ExpenseStats {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseStats() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseStats value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseStats():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseStats value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseStats() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  double totalHt,  double totalTva,  double totalTtc,  double paidTtc,  double toPayTtc,  int missingReceipts,  List<StatsGroup> groups,  VatSummary? vat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseStats() when $default != null:
return $default(_that.count,_that.totalHt,_that.totalTva,_that.totalTtc,_that.paidTtc,_that.toPayTtc,_that.missingReceipts,_that.groups,_that.vat);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  double totalHt,  double totalTva,  double totalTtc,  double paidTtc,  double toPayTtc,  int missingReceipts,  List<StatsGroup> groups,  VatSummary? vat)  $default,) {final _that = this;
switch (_that) {
case _ExpenseStats():
return $default(_that.count,_that.totalHt,_that.totalTva,_that.totalTtc,_that.paidTtc,_that.toPayTtc,_that.missingReceipts,_that.groups,_that.vat);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  double totalHt,  double totalTva,  double totalTtc,  double paidTtc,  double toPayTtc,  int missingReceipts,  List<StatsGroup> groups,  VatSummary? vat)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseStats() when $default != null:
return $default(_that.count,_that.totalHt,_that.totalTva,_that.totalTtc,_that.paidTtc,_that.toPayTtc,_that.missingReceipts,_that.groups,_that.vat);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseStats implements ExpenseStats {
  const _ExpenseStats({required this.count, required this.totalHt, required this.totalTva, required this.totalTtc, required this.paidTtc, required this.toPayTtc, required this.missingReceipts, required  List<StatsGroup> groups, this.vat}): _groups = groups;
  

@override final  int count;
@override final  double totalHt;
@override final  double totalTva;
@override final  double totalTtc;
@override final  double paidTtc;
@override final  double toPayTtc;
@override final  int missingReceipts;
 final  List<StatsGroup> _groups;
@override List<StatsGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

@override final  VatSummary? vat;

/// Create a copy of ExpenseStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseStatsCopyWith<_ExpenseStats> get copyWith => __$ExpenseStatsCopyWithImpl<_ExpenseStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseStats&&(identical(other.count, count) || other.count == count)&&(identical(other.totalHt, totalHt) || other.totalHt == totalHt)&&(identical(other.totalTva, totalTva) || other.totalTva == totalTva)&&(identical(other.totalTtc, totalTtc) || other.totalTtc == totalTtc)&&(identical(other.paidTtc, paidTtc) || other.paidTtc == paidTtc)&&(identical(other.toPayTtc, toPayTtc) || other.toPayTtc == toPayTtc)&&(identical(other.missingReceipts, missingReceipts) || other.missingReceipts == missingReceipts)&&const DeepCollectionEquality().equals(other.groups, _groups)&&(identical(other.vat, vat) || other.vat == vat));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,totalHt,totalTva,totalTtc,paidTtc,toPayTtc,missingReceipts,const DeepCollectionEquality().hash(_groups),vat);
}

@override
String toString() {
    return 'ExpenseStats(count: $count, totalHt: $totalHt, totalTva: $totalTva, totalTtc: $totalTtc, paidTtc: $paidTtc, toPayTtc: $toPayTtc, missingReceipts: $missingReceipts, groups: $groups, vat: $vat)';
}


}

/// @nodoc
abstract mixin class _$ExpenseStatsCopyWith<$Res> implements $ExpenseStatsCopyWith<$Res> {
  factory _$ExpenseStatsCopyWith(_ExpenseStats value, $Res Function(_ExpenseStats) _then) = __$ExpenseStatsCopyWithImpl;
@override @useResult
$Res call({
 int count, double totalHt, double totalTva, double totalTtc, double paidTtc, double toPayTtc, int missingReceipts, List<StatsGroup> groups, VatSummary? vat
});




}
/// @nodoc
class __$ExpenseStatsCopyWithImpl<$Res>
    implements _$ExpenseStatsCopyWith<$Res> {
  __$ExpenseStatsCopyWithImpl(this._self, this._then);

  final _ExpenseStats _self;
  final $Res Function(_ExpenseStats) _then;

/// Create a copy of ExpenseStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? totalHt = null,Object? totalTva = null,Object? totalTtc = null,Object? paidTtc = null,Object? toPayTtc = null,Object? missingReceipts = null,Object? groups = null,Object? vat = freezed,}) {
  return _then(_ExpenseStats(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,totalHt: null == totalHt ? _self.totalHt : totalHt // ignore: cast_nullable_to_non_nullable
as double,totalTva: null == totalTva ? _self.totalTva : totalTva // ignore: cast_nullable_to_non_nullable
as double,totalTtc: null == totalTtc ? _self.totalTtc : totalTtc // ignore: cast_nullable_to_non_nullable
as double,paidTtc: null == paidTtc ? _self.paidTtc : paidTtc // ignore: cast_nullable_to_non_nullable
as double,toPayTtc: null == toPayTtc ? _self.toPayTtc : toPayTtc // ignore: cast_nullable_to_non_nullable
as double,missingReceipts: null == missingReceipts ? _self.missingReceipts : missingReceipts // ignore: cast_nullable_to_non_nullable
as int,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<StatsGroup>,vat: freezed == vat ? _self.vat : vat // ignore: cast_nullable_to_non_nullable
as VatSummary?,
  ));
}


}

/// @nodoc
mixin _$Supplier {

 int get id; String get name; String? get address; String? get postalCode; String? get city; String? get email; String? get phone; String? get siret; String? get vatNumber; String? get type;
/// Create a copy of Supplier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplierCopyWith<Supplier> get copyWith => _$SupplierCopyWithImpl<Supplier>(this as Supplier, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Supplier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Supplier&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.postalCode, _this.postalCode) || other.postalCode == _this.postalCode)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.siret, _this.siret) || other.siret == _this.siret)&&(identical(other.vatNumber, _this.vatNumber) || other.vatNumber == _this.vatNumber)&&(identical(other.type, _this.type) || other.type == _this.type));
}


@override
int get hashCode {
  final _this = this as Supplier;
  return Object.hash(runtimeType,_this.id,_this.name,_this.address,_this.postalCode,_this.city,_this.email,_this.phone,_this.siret,_this.vatNumber,_this.type);
}

@override
String toString() {
  final _this = this as Supplier;
  return 'Supplier(id: ${_this.id}, name: ${_this.name}, address: ${_this.address}, postalCode: ${_this.postalCode}, city: ${_this.city}, email: ${_this.email}, phone: ${_this.phone}, siret: ${_this.siret}, vatNumber: ${_this.vatNumber}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $SupplierCopyWith<$Res>  {
  factory $SupplierCopyWith(Supplier value, $Res Function(Supplier) _then) = _$SupplierCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? address, String? postalCode, String? city, String? email, String? phone, String? siret, String? vatNumber, String? type
});




}
/// @nodoc
class _$SupplierCopyWithImpl<$Res>
    implements $SupplierCopyWith<$Res> {
  _$SupplierCopyWithImpl(this._self, this._then);

  final Supplier _self;
  final $Res Function(Supplier) _then;

/// Create a copy of Supplier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? address = freezed,Object? postalCode = freezed,Object? city = freezed,Object? email = freezed,Object? phone = freezed,Object? siret = freezed,Object? vatNumber = freezed,Object? type = freezed,}) {
  return _then(Supplier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,siret: freezed == siret ? _self.siret : siret // ignore: cast_nullable_to_non_nullable
as String?,vatNumber: freezed == vatNumber ? _self.vatNumber : vatNumber // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Supplier].
extension SupplierPatterns on Supplier {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Supplier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Supplier() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Supplier value)  $default,){
final _that = this;
switch (_that) {
case _Supplier():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Supplier value)?  $default,){
final _that = this;
switch (_that) {
case _Supplier() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? address,  String? postalCode,  String? city,  String? email,  String? phone,  String? siret,  String? vatNumber,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Supplier() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.postalCode,_that.city,_that.email,_that.phone,_that.siret,_that.vatNumber,_that.type);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? address,  String? postalCode,  String? city,  String? email,  String? phone,  String? siret,  String? vatNumber,  String? type)  $default,) {final _that = this;
switch (_that) {
case _Supplier():
return $default(_that.id,_that.name,_that.address,_that.postalCode,_that.city,_that.email,_that.phone,_that.siret,_that.vatNumber,_that.type);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? address,  String? postalCode,  String? city,  String? email,  String? phone,  String? siret,  String? vatNumber,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _Supplier() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.postalCode,_that.city,_that.email,_that.phone,_that.siret,_that.vatNumber,_that.type);case _:
  return null;

}
}

}

/// @nodoc


class _Supplier implements Supplier {
  const _Supplier({required this.id, required this.name, this.address, this.postalCode, this.city, this.email, this.phone, this.siret, this.vatNumber, this.type});
  

@override final  int id;
@override final  String name;
@override final  String? address;
@override final  String? postalCode;
@override final  String? city;
@override final  String? email;
@override final  String? phone;
@override final  String? siret;
@override final  String? vatNumber;
@override final  String? type;

/// Create a copy of Supplier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplierCopyWith<_Supplier> get copyWith => __$SupplierCopyWithImpl<_Supplier>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Supplier&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.city, city) || other.city == city)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.siret, siret) || other.siret == siret)&&(identical(other.vatNumber, vatNumber) || other.vatNumber == vatNumber)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,address,postalCode,city,email,phone,siret,vatNumber,type);
}

@override
String toString() {
    return 'Supplier(id: $id, name: $name, address: $address, postalCode: $postalCode, city: $city, email: $email, phone: $phone, siret: $siret, vatNumber: $vatNumber, type: $type)';
}


}

/// @nodoc
abstract mixin class _$SupplierCopyWith<$Res> implements $SupplierCopyWith<$Res> {
  factory _$SupplierCopyWith(_Supplier value, $Res Function(_Supplier) _then) = __$SupplierCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? address, String? postalCode, String? city, String? email, String? phone, String? siret, String? vatNumber, String? type
});




}
/// @nodoc
class __$SupplierCopyWithImpl<$Res>
    implements _$SupplierCopyWith<$Res> {
  __$SupplierCopyWithImpl(this._self, this._then);

  final _Supplier _self;
  final $Res Function(_Supplier) _then;

/// Create a copy of Supplier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? address = freezed,Object? postalCode = freezed,Object? city = freezed,Object? email = freezed,Object? phone = freezed,Object? siret = freezed,Object? vatNumber = freezed,Object? type = freezed,}) {
  return _then(_Supplier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,siret: freezed == siret ? _self.siret : siret // ignore: cast_nullable_to_non_nullable
as String?,vatNumber: freezed == vatNumber ? _self.vatNumber : vatNumber // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SupplierProduct {

 int get id; String? get name; double? get unitPrice; String? get packaging; double? get packagePrice; String? get unit;
/// Create a copy of SupplierProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplierProductCopyWith<SupplierProduct> get copyWith => _$SupplierProductCopyWithImpl<SupplierProduct>(this as SupplierProduct, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SupplierProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplierProduct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unitPrice, _this.unitPrice) || other.unitPrice == _this.unitPrice)&&(identical(other.packaging, _this.packaging) || other.packaging == _this.packaging)&&(identical(other.packagePrice, _this.packagePrice) || other.packagePrice == _this.packagePrice)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}


@override
int get hashCode {
  final _this = this as SupplierProduct;
  return Object.hash(runtimeType,_this.id,_this.name,_this.unitPrice,_this.packaging,_this.packagePrice,_this.unit);
}

@override
String toString() {
  final _this = this as SupplierProduct;
  return 'SupplierProduct(id: ${_this.id}, name: ${_this.name}, unitPrice: ${_this.unitPrice}, packaging: ${_this.packaging}, packagePrice: ${_this.packagePrice}, unit: ${_this.unit})';
}


}

/// @nodoc
abstract mixin class $SupplierProductCopyWith<$Res>  {
  factory $SupplierProductCopyWith(SupplierProduct value, $Res Function(SupplierProduct) _then) = _$SupplierProductCopyWithImpl;
@useResult
$Res call({
 int id, String? name, double? unitPrice, String? packaging, double? packagePrice, String? unit
});




}
/// @nodoc
class _$SupplierProductCopyWithImpl<$Res>
    implements $SupplierProductCopyWith<$Res> {
  _$SupplierProductCopyWithImpl(this._self, this._then);

  final SupplierProduct _self;
  final $Res Function(SupplierProduct) _then;

/// Create a copy of SupplierProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? unitPrice = freezed,Object? packaging = freezed,Object? packagePrice = freezed,Object? unit = freezed,}) {
  return _then(SupplierProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double?,packaging: freezed == packaging ? _self.packaging : packaging // ignore: cast_nullable_to_non_nullable
as String?,packagePrice: freezed == packagePrice ? _self.packagePrice : packagePrice // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplierProduct].
extension SupplierProductPatterns on SupplierProduct {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplierProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplierProduct() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplierProduct value)  $default,){
final _that = this;
switch (_that) {
case _SupplierProduct():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplierProduct value)?  $default,){
final _that = this;
switch (_that) {
case _SupplierProduct() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? name,  double? unitPrice,  String? packaging,  double? packagePrice,  String? unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplierProduct() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.packaging,_that.packagePrice,_that.unit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? name,  double? unitPrice,  String? packaging,  double? packagePrice,  String? unit)  $default,) {final _that = this;
switch (_that) {
case _SupplierProduct():
return $default(_that.id,_that.name,_that.unitPrice,_that.packaging,_that.packagePrice,_that.unit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? name,  double? unitPrice,  String? packaging,  double? packagePrice,  String? unit)?  $default,) {final _that = this;
switch (_that) {
case _SupplierProduct() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.packaging,_that.packagePrice,_that.unit);case _:
  return null;

}
}

}

/// @nodoc


class _SupplierProduct implements SupplierProduct {
  const _SupplierProduct({required this.id, this.name, this.unitPrice, this.packaging, this.packagePrice, this.unit});
  

@override final  int id;
@override final  String? name;
@override final  double? unitPrice;
@override final  String? packaging;
@override final  double? packagePrice;
@override final  String? unit;

/// Create a copy of SupplierProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplierProductCopyWith<_SupplierProduct> get copyWith => __$SupplierProductCopyWithImpl<_SupplierProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplierProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.packaging, packaging) || other.packaging == packaging)&&(identical(other.packagePrice, packagePrice) || other.packagePrice == packagePrice)&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,unitPrice,packaging,packagePrice,unit);
}

@override
String toString() {
    return 'SupplierProduct(id: $id, name: $name, unitPrice: $unitPrice, packaging: $packaging, packagePrice: $packagePrice, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$SupplierProductCopyWith<$Res> implements $SupplierProductCopyWith<$Res> {
  factory _$SupplierProductCopyWith(_SupplierProduct value, $Res Function(_SupplierProduct) _then) = __$SupplierProductCopyWithImpl;
@override @useResult
$Res call({
 int id, String? name, double? unitPrice, String? packaging, double? packagePrice, String? unit
});




}
/// @nodoc
class __$SupplierProductCopyWithImpl<$Res>
    implements _$SupplierProductCopyWith<$Res> {
  __$SupplierProductCopyWithImpl(this._self, this._then);

  final _SupplierProduct _self;
  final $Res Function(_SupplierProduct) _then;

/// Create a copy of SupplierProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? unitPrice = freezed,Object? packaging = freezed,Object? packagePrice = freezed,Object? unit = freezed,}) {
  return _then(_SupplierProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double?,packaging: freezed == packaging ? _self.packaging : packaging // ignore: cast_nullable_to_non_nullable
as String?,packagePrice: freezed == packagePrice ? _self.packagePrice : packagePrice // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$Missing {

 String get key; String get text; bool get blocking;
/// Create a copy of Missing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MissingCopyWith<Missing> get copyWith => _$MissingCopyWithImpl<Missing>(this as Missing, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Missing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Missing&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.blocking, _this.blocking) || other.blocking == _this.blocking));
}


@override
int get hashCode {
  final _this = this as Missing;
  return Object.hash(runtimeType,_this.key,_this.text,_this.blocking);
}

@override
String toString() {
  final _this = this as Missing;
  return 'Missing(key: ${_this.key}, text: ${_this.text}, blocking: ${_this.blocking})';
}


}

/// @nodoc
abstract mixin class $MissingCopyWith<$Res>  {
  factory $MissingCopyWith(Missing value, $Res Function(Missing) _then) = _$MissingCopyWithImpl;
@useResult
$Res call({
 String key, String text, bool blocking
});




}
/// @nodoc
class _$MissingCopyWithImpl<$Res>
    implements $MissingCopyWith<$Res> {
  _$MissingCopyWithImpl(this._self, this._then);

  final Missing _self;
  final $Res Function(Missing) _then;

/// Create a copy of Missing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? text = null,Object? blocking = null,}) {
  return _then(Missing(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,blocking: null == blocking ? _self.blocking : blocking // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Missing].
extension MissingPatterns on Missing {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Missing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Missing() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Missing value)  $default,){
final _that = this;
switch (_that) {
case _Missing():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Missing value)?  $default,){
final _that = this;
switch (_that) {
case _Missing() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String text,  bool blocking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Missing() when $default != null:
return $default(_that.key,_that.text,_that.blocking);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String text,  bool blocking)  $default,) {final _that = this;
switch (_that) {
case _Missing():
return $default(_that.key,_that.text,_that.blocking);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String text,  bool blocking)?  $default,) {final _that = this;
switch (_that) {
case _Missing() when $default != null:
return $default(_that.key,_that.text,_that.blocking);case _:
  return null;

}
}

}

/// @nodoc


class _Missing implements Missing {
  const _Missing({required this.key, required this.text, required this.blocking});
  

@override final  String key;
@override final  String text;
@override final  bool blocking;

/// Create a copy of Missing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MissingCopyWith<_Missing> get copyWith => __$MissingCopyWithImpl<_Missing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Missing&&(identical(other.key, key) || other.key == key)&&(identical(other.text, text) || other.text == text)&&(identical(other.blocking, blocking) || other.blocking == blocking));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,text,blocking);
}

@override
String toString() {
    return 'Missing(key: $key, text: $text, blocking: $blocking)';
}


}

/// @nodoc
abstract mixin class _$MissingCopyWith<$Res> implements $MissingCopyWith<$Res> {
  factory _$MissingCopyWith(_Missing value, $Res Function(_Missing) _then) = __$MissingCopyWithImpl;
@override @useResult
$Res call({
 String key, String text, bool blocking
});




}
/// @nodoc
class __$MissingCopyWithImpl<$Res>
    implements _$MissingCopyWith<$Res> {
  __$MissingCopyWithImpl(this._self, this._then);

  final _Missing _self;
  final $Res Function(_Missing) _then;

/// Create a copy of Missing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? text = null,Object? blocking = null,}) {
  return _then(_Missing(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,blocking: null == blocking ? _self.blocking : blocking // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CheckRow {

 int get expenseId; String get number; String? get date; String? get supplier; double get ttc; String? get category; List<Missing> get missing;
/// Create a copy of CheckRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckRowCopyWith<CheckRow> get copyWith => _$CheckRowCopyWithImpl<CheckRow>(this as CheckRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckRow&&(identical(other.expenseId, _this.expenseId) || other.expenseId == _this.expenseId)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.supplier, _this.supplier) || other.supplier == _this.supplier)&&(identical(other.ttc, _this.ttc) || other.ttc == _this.ttc)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.missing, _this.missing));
}


@override
int get hashCode {
  final _this = this as CheckRow;
  return Object.hash(runtimeType,_this.expenseId,_this.number,_this.date,_this.supplier,_this.ttc,_this.category,const DeepCollectionEquality().hash(_this.missing));
}

@override
String toString() {
  final _this = this as CheckRow;
  return 'CheckRow(expenseId: ${_this.expenseId}, number: ${_this.number}, date: ${_this.date}, supplier: ${_this.supplier}, ttc: ${_this.ttc}, category: ${_this.category}, missing: ${_this.missing})';
}


}

/// @nodoc
abstract mixin class $CheckRowCopyWith<$Res>  {
  factory $CheckRowCopyWith(CheckRow value, $Res Function(CheckRow) _then) = _$CheckRowCopyWithImpl;
@useResult
$Res call({
 int expenseId, String number, String? date, String? supplier, double ttc, String? category, List<Missing> missing
});




}
/// @nodoc
class _$CheckRowCopyWithImpl<$Res>
    implements $CheckRowCopyWith<$Res> {
  _$CheckRowCopyWithImpl(this._self, this._then);

  final CheckRow _self;
  final $Res Function(CheckRow) _then;

/// Create a copy of CheckRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expenseId = null,Object? number = null,Object? date = freezed,Object? supplier = freezed,Object? ttc = null,Object? category = freezed,Object? missing = null,}) {
  return _then(CheckRow(
expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,supplier: freezed == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as String?,ttc: null == ttc ? _self.ttc : ttc // ignore: cast_nullable_to_non_nullable
as double,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as List<Missing>,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckRow].
extension CheckRowPatterns on CheckRow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckRow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckRow value)  $default,){
final _that = this;
switch (_that) {
case _CheckRow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckRow value)?  $default,){
final _that = this;
switch (_that) {
case _CheckRow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int expenseId,  String number,  String? date,  String? supplier,  double ttc,  String? category,  List<Missing> missing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckRow() when $default != null:
return $default(_that.expenseId,_that.number,_that.date,_that.supplier,_that.ttc,_that.category,_that.missing);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int expenseId,  String number,  String? date,  String? supplier,  double ttc,  String? category,  List<Missing> missing)  $default,) {final _that = this;
switch (_that) {
case _CheckRow():
return $default(_that.expenseId,_that.number,_that.date,_that.supplier,_that.ttc,_that.category,_that.missing);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int expenseId,  String number,  String? date,  String? supplier,  double ttc,  String? category,  List<Missing> missing)?  $default,) {final _that = this;
switch (_that) {
case _CheckRow() when $default != null:
return $default(_that.expenseId,_that.number,_that.date,_that.supplier,_that.ttc,_that.category,_that.missing);case _:
  return null;

}
}

}

/// @nodoc


class _CheckRow implements CheckRow {
  const _CheckRow({required this.expenseId, required this.number, this.date, this.supplier, required this.ttc, this.category, required  List<Missing> missing}): _missing = missing;
  

@override final  int expenseId;
@override final  String number;
@override final  String? date;
@override final  String? supplier;
@override final  double ttc;
@override final  String? category;
 final  List<Missing> _missing;
@override List<Missing> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}


/// Create a copy of CheckRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckRowCopyWith<_CheckRow> get copyWith => __$CheckRowCopyWithImpl<_CheckRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckRow&&(identical(other.expenseId, expenseId) || other.expenseId == expenseId)&&(identical(other.number, number) || other.number == number)&&(identical(other.date, date) || other.date == date)&&(identical(other.supplier, supplier) || other.supplier == supplier)&&(identical(other.ttc, ttc) || other.ttc == ttc)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.missing, _missing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expenseId,number,date,supplier,ttc,category,const DeepCollectionEquality().hash(_missing));
}

@override
String toString() {
    return 'CheckRow(expenseId: $expenseId, number: $number, date: $date, supplier: $supplier, ttc: $ttc, category: $category, missing: $missing)';
}


}

/// @nodoc
abstract mixin class _$CheckRowCopyWith<$Res> implements $CheckRowCopyWith<$Res> {
  factory _$CheckRowCopyWith(_CheckRow value, $Res Function(_CheckRow) _then) = __$CheckRowCopyWithImpl;
@override @useResult
$Res call({
 int expenseId, String number, String? date, String? supplier, double ttc, String? category, List<Missing> missing
});




}
/// @nodoc
class __$CheckRowCopyWithImpl<$Res>
    implements _$CheckRowCopyWith<$Res> {
  __$CheckRowCopyWithImpl(this._self, this._then);

  final _CheckRow _self;
  final $Res Function(_CheckRow) _then;

/// Create a copy of CheckRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expenseId = null,Object? number = null,Object? date = freezed,Object? supplier = freezed,Object? ttc = null,Object? category = freezed,Object? missing = null,}) {
  return _then(_CheckRow(
expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,supplier: freezed == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as String?,ttc: null == ttc ? _self.ttc : ttc // ignore: cast_nullable_to_non_nullable
as double,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<Missing>,
  ));
}


}

/// @nodoc
mixin _$AccountTotal {

 String get account; String get label; double get ht; int get count;
/// Create a copy of AccountTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountTotalCopyWith<AccountTotal> get copyWith => _$AccountTotalCopyWithImpl<AccountTotal>(this as AccountTotal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountTotal&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.ht, _this.ht) || other.ht == _this.ht)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as AccountTotal;
  return Object.hash(runtimeType,_this.account,_this.label,_this.ht,_this.count);
}

@override
String toString() {
  final _this = this as AccountTotal;
  return 'AccountTotal(account: ${_this.account}, label: ${_this.label}, ht: ${_this.ht}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $AccountTotalCopyWith<$Res>  {
  factory $AccountTotalCopyWith(AccountTotal value, $Res Function(AccountTotal) _then) = _$AccountTotalCopyWithImpl;
@useResult
$Res call({
 String account, String label, double ht, int count
});




}
/// @nodoc
class _$AccountTotalCopyWithImpl<$Res>
    implements $AccountTotalCopyWith<$Res> {
  _$AccountTotalCopyWithImpl(this._self, this._then);

  final AccountTotal _self;
  final $Res Function(AccountTotal) _then;

/// Create a copy of AccountTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? account = null,Object? label = null,Object? ht = null,Object? count = null,}) {
  return _then(AccountTotal(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountTotal].
extension AccountTotalPatterns on AccountTotal {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountTotal() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountTotal value)  $default,){
final _that = this;
switch (_that) {
case _AccountTotal():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountTotal value)?  $default,){
final _that = this;
switch (_that) {
case _AccountTotal() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String account,  String label,  double ht,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountTotal() when $default != null:
return $default(_that.account,_that.label,_that.ht,_that.count);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String account,  String label,  double ht,  int count)  $default,) {final _that = this;
switch (_that) {
case _AccountTotal():
return $default(_that.account,_that.label,_that.ht,_that.count);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String account,  String label,  double ht,  int count)?  $default,) {final _that = this;
switch (_that) {
case _AccountTotal() when $default != null:
return $default(_that.account,_that.label,_that.ht,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _AccountTotal implements AccountTotal {
  const _AccountTotal({required this.account, required this.label, required this.ht, required this.count});
  

@override final  String account;
@override final  String label;
@override final  double ht;
@override final  int count;

/// Create a copy of AccountTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountTotalCopyWith<_AccountTotal> get copyWith => __$AccountTotalCopyWithImpl<_AccountTotal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountTotal&&(identical(other.account, account) || other.account == account)&&(identical(other.label, label) || other.label == label)&&(identical(other.ht, ht) || other.ht == ht)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,account,label,ht,count);
}

@override
String toString() {
    return 'AccountTotal(account: $account, label: $label, ht: $ht, count: $count)';
}


}

/// @nodoc
abstract mixin class _$AccountTotalCopyWith<$Res> implements $AccountTotalCopyWith<$Res> {
  factory _$AccountTotalCopyWith(_AccountTotal value, $Res Function(_AccountTotal) _then) = __$AccountTotalCopyWithImpl;
@override @useResult
$Res call({
 String account, String label, double ht, int count
});




}
/// @nodoc
class __$AccountTotalCopyWithImpl<$Res>
    implements _$AccountTotalCopyWith<$Res> {
  __$AccountTotalCopyWithImpl(this._self, this._then);

  final _AccountTotal _self;
  final $Res Function(_AccountTotal) _then;

/// Create a copy of AccountTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? account = null,Object? label = null,Object? ht = null,Object? count = null,}) {
  return _then(_AccountTotal(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$AccountantCheck {

 String get month; int get ready; int get toComplete; int get blocking; List<CheckRow> get rows; List<AccountTotal> get byAccount; String? get note;
/// Create a copy of AccountantCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountantCheckCopyWith<AccountantCheck> get copyWith => _$AccountantCheckCopyWithImpl<AccountantCheck>(this as AccountantCheck, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountantCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountantCheck&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.ready, _this.ready) || other.ready == _this.ready)&&(identical(other.toComplete, _this.toComplete) || other.toComplete == _this.toComplete)&&(identical(other.blocking, _this.blocking) || other.blocking == _this.blocking)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&const DeepCollectionEquality().equals(other.byAccount, _this.byAccount)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as AccountantCheck;
  return Object.hash(runtimeType,_this.month,_this.ready,_this.toComplete,_this.blocking,const DeepCollectionEquality().hash(_this.rows),const DeepCollectionEquality().hash(_this.byAccount),_this.note);
}

@override
String toString() {
  final _this = this as AccountantCheck;
  return 'AccountantCheck(month: ${_this.month}, ready: ${_this.ready}, toComplete: ${_this.toComplete}, blocking: ${_this.blocking}, rows: ${_this.rows}, byAccount: ${_this.byAccount}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $AccountantCheckCopyWith<$Res>  {
  factory $AccountantCheckCopyWith(AccountantCheck value, $Res Function(AccountantCheck) _then) = _$AccountantCheckCopyWithImpl;
@useResult
$Res call({
 String month, int ready, int toComplete, int blocking, List<CheckRow> rows, List<AccountTotal> byAccount, String? note
});




}
/// @nodoc
class _$AccountantCheckCopyWithImpl<$Res>
    implements $AccountantCheckCopyWith<$Res> {
  _$AccountantCheckCopyWithImpl(this._self, this._then);

  final AccountantCheck _self;
  final $Res Function(AccountantCheck) _then;

/// Create a copy of AccountantCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? ready = null,Object? toComplete = null,Object? blocking = null,Object? rows = null,Object? byAccount = null,Object? note = freezed,}) {
  return _then(AccountantCheck(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as int,toComplete: null == toComplete ? _self.toComplete : toComplete // ignore: cast_nullable_to_non_nullable
as int,blocking: null == blocking ? _self.blocking : blocking // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<CheckRow>,byAccount: null == byAccount ? _self.byAccount : byAccount // ignore: cast_nullable_to_non_nullable
as List<AccountTotal>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountantCheck].
extension AccountantCheckPatterns on AccountantCheck {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountantCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountantCheck() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountantCheck value)  $default,){
final _that = this;
switch (_that) {
case _AccountantCheck():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountantCheck value)?  $default,){
final _that = this;
switch (_that) {
case _AccountantCheck() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  int ready,  int toComplete,  int blocking,  List<CheckRow> rows,  List<AccountTotal> byAccount,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountantCheck() when $default != null:
return $default(_that.month,_that.ready,_that.toComplete,_that.blocking,_that.rows,_that.byAccount,_that.note);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  int ready,  int toComplete,  int blocking,  List<CheckRow> rows,  List<AccountTotal> byAccount,  String? note)  $default,) {final _that = this;
switch (_that) {
case _AccountantCheck():
return $default(_that.month,_that.ready,_that.toComplete,_that.blocking,_that.rows,_that.byAccount,_that.note);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  int ready,  int toComplete,  int blocking,  List<CheckRow> rows,  List<AccountTotal> byAccount,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _AccountantCheck() when $default != null:
return $default(_that.month,_that.ready,_that.toComplete,_that.blocking,_that.rows,_that.byAccount,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _AccountantCheck extends AccountantCheck {
  const _AccountantCheck({required this.month, required this.ready, required this.toComplete, required this.blocking, required  List<CheckRow> rows, required  List<AccountTotal> byAccount, this.note}): _rows = rows,_byAccount = byAccount,super._();
  

@override final  String month;
@override final  int ready;
@override final  int toComplete;
@override final  int blocking;
 final  List<CheckRow> _rows;
@override List<CheckRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

 final  List<AccountTotal> _byAccount;
@override List<AccountTotal> get byAccount {
  if (_byAccount is EqualUnmodifiableListView) return _byAccount;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byAccount);
}

@override final  String? note;

/// Create a copy of AccountantCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountantCheckCopyWith<_AccountantCheck> get copyWith => __$AccountantCheckCopyWithImpl<_AccountantCheck>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountantCheck&&(identical(other.month, month) || other.month == month)&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.toComplete, toComplete) || other.toComplete == toComplete)&&(identical(other.blocking, blocking) || other.blocking == blocking)&&const DeepCollectionEquality().equals(other.rows, _rows)&&const DeepCollectionEquality().equals(other.byAccount, _byAccount)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,ready,toComplete,blocking,const DeepCollectionEquality().hash(_rows),const DeepCollectionEquality().hash(_byAccount),note);
}

@override
String toString() {
    return 'AccountantCheck(month: $month, ready: $ready, toComplete: $toComplete, blocking: $blocking, rows: $rows, byAccount: $byAccount, note: $note)';
}


}

/// @nodoc
abstract mixin class _$AccountantCheckCopyWith<$Res> implements $AccountantCheckCopyWith<$Res> {
  factory _$AccountantCheckCopyWith(_AccountantCheck value, $Res Function(_AccountantCheck) _then) = __$AccountantCheckCopyWithImpl;
@override @useResult
$Res call({
 String month, int ready, int toComplete, int blocking, List<CheckRow> rows, List<AccountTotal> byAccount, String? note
});




}
/// @nodoc
class __$AccountantCheckCopyWithImpl<$Res>
    implements _$AccountantCheckCopyWith<$Res> {
  __$AccountantCheckCopyWithImpl(this._self, this._then);

  final _AccountantCheck _self;
  final $Res Function(_AccountantCheck) _then;

/// Create a copy of AccountantCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? ready = null,Object? toComplete = null,Object? blocking = null,Object? rows = null,Object? byAccount = null,Object? note = freezed,}) {
  return _then(_AccountantCheck(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as int,toComplete: null == toComplete ? _self.toComplete : toComplete // ignore: cast_nullable_to_non_nullable
as int,blocking: null == blocking ? _self.blocking : blocking // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<CheckRow>,byAccount: null == byAccount ? _self._byAccount : byAccount // ignore: cast_nullable_to_non_nullable
as List<AccountTotal>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CategoryProposal {

 int get expenseId; String get number; String? get supplier; String? get current; String? get proposed; String? get reason; String? get confidence;
/// Create a copy of CategoryProposal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryProposalCopyWith<CategoryProposal> get copyWith => _$CategoryProposalCopyWithImpl<CategoryProposal>(this as CategoryProposal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryProposal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryProposal&&(identical(other.expenseId, _this.expenseId) || other.expenseId == _this.expenseId)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.supplier, _this.supplier) || other.supplier == _this.supplier)&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.proposed, _this.proposed) || other.proposed == _this.proposed)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence));
}


@override
int get hashCode {
  final _this = this as CategoryProposal;
  return Object.hash(runtimeType,_this.expenseId,_this.number,_this.supplier,_this.current,_this.proposed,_this.reason,_this.confidence);
}

@override
String toString() {
  final _this = this as CategoryProposal;
  return 'CategoryProposal(expenseId: ${_this.expenseId}, number: ${_this.number}, supplier: ${_this.supplier}, current: ${_this.current}, proposed: ${_this.proposed}, reason: ${_this.reason}, confidence: ${_this.confidence})';
}


}

/// @nodoc
abstract mixin class $CategoryProposalCopyWith<$Res>  {
  factory $CategoryProposalCopyWith(CategoryProposal value, $Res Function(CategoryProposal) _then) = _$CategoryProposalCopyWithImpl;
@useResult
$Res call({
 int expenseId, String number, String? supplier, String? current, String? proposed, String? reason, String? confidence
});




}
/// @nodoc
class _$CategoryProposalCopyWithImpl<$Res>
    implements $CategoryProposalCopyWith<$Res> {
  _$CategoryProposalCopyWithImpl(this._self, this._then);

  final CategoryProposal _self;
  final $Res Function(CategoryProposal) _then;

/// Create a copy of CategoryProposal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expenseId = null,Object? number = null,Object? supplier = freezed,Object? current = freezed,Object? proposed = freezed,Object? reason = freezed,Object? confidence = freezed,}) {
  return _then(CategoryProposal(
expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,supplier: freezed == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as String?,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as String?,proposed: freezed == proposed ? _self.proposed : proposed // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,confidence: freezed == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryProposal].
extension CategoryProposalPatterns on CategoryProposal {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryProposal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryProposal() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryProposal value)  $default,){
final _that = this;
switch (_that) {
case _CategoryProposal():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryProposal value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryProposal() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int expenseId,  String number,  String? supplier,  String? current,  String? proposed,  String? reason,  String? confidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryProposal() when $default != null:
return $default(_that.expenseId,_that.number,_that.supplier,_that.current,_that.proposed,_that.reason,_that.confidence);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int expenseId,  String number,  String? supplier,  String? current,  String? proposed,  String? reason,  String? confidence)  $default,) {final _that = this;
switch (_that) {
case _CategoryProposal():
return $default(_that.expenseId,_that.number,_that.supplier,_that.current,_that.proposed,_that.reason,_that.confidence);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int expenseId,  String number,  String? supplier,  String? current,  String? proposed,  String? reason,  String? confidence)?  $default,) {final _that = this;
switch (_that) {
case _CategoryProposal() when $default != null:
return $default(_that.expenseId,_that.number,_that.supplier,_that.current,_that.proposed,_that.reason,_that.confidence);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryProposal implements CategoryProposal {
  const _CategoryProposal({required this.expenseId, required this.number, this.supplier, this.current, this.proposed, this.reason, this.confidence});
  

@override final  int expenseId;
@override final  String number;
@override final  String? supplier;
@override final  String? current;
@override final  String? proposed;
@override final  String? reason;
@override final  String? confidence;

/// Create a copy of CategoryProposal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryProposalCopyWith<_CategoryProposal> get copyWith => __$CategoryProposalCopyWithImpl<_CategoryProposal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryProposal&&(identical(other.expenseId, expenseId) || other.expenseId == expenseId)&&(identical(other.number, number) || other.number == number)&&(identical(other.supplier, supplier) || other.supplier == supplier)&&(identical(other.current, current) || other.current == current)&&(identical(other.proposed, proposed) || other.proposed == proposed)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expenseId,number,supplier,current,proposed,reason,confidence);
}

@override
String toString() {
    return 'CategoryProposal(expenseId: $expenseId, number: $number, supplier: $supplier, current: $current, proposed: $proposed, reason: $reason, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class _$CategoryProposalCopyWith<$Res> implements $CategoryProposalCopyWith<$Res> {
  factory _$CategoryProposalCopyWith(_CategoryProposal value, $Res Function(_CategoryProposal) _then) = __$CategoryProposalCopyWithImpl;
@override @useResult
$Res call({
 int expenseId, String number, String? supplier, String? current, String? proposed, String? reason, String? confidence
});




}
/// @nodoc
class __$CategoryProposalCopyWithImpl<$Res>
    implements _$CategoryProposalCopyWith<$Res> {
  __$CategoryProposalCopyWithImpl(this._self, this._then);

  final _CategoryProposal _self;
  final $Res Function(_CategoryProposal) _then;

/// Create a copy of CategoryProposal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expenseId = null,Object? number = null,Object? supplier = freezed,Object? current = freezed,Object? proposed = freezed,Object? reason = freezed,Object? confidence = freezed,}) {
  return _then(_CategoryProposal(
expenseId: null == expenseId ? _self.expenseId : expenseId // ignore: cast_nullable_to_non_nullable
as int,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,supplier: freezed == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as String?,current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as String?,proposed: freezed == proposed ? _self.proposed : proposed // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,confidence: freezed == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$VatRate {

 double get rate; double get ht; double get tva;
/// Create a copy of VatRate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VatRateCopyWith<VatRate> get copyWith => _$VatRateCopyWithImpl<VatRate>(this as VatRate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VatRate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VatRate&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.ht, _this.ht) || other.ht == _this.ht)&&(identical(other.tva, _this.tva) || other.tva == _this.tva));
}


@override
int get hashCode {
  final _this = this as VatRate;
  return Object.hash(runtimeType,_this.rate,_this.ht,_this.tva);
}

@override
String toString() {
  final _this = this as VatRate;
  return 'VatRate(rate: ${_this.rate}, ht: ${_this.ht}, tva: ${_this.tva})';
}


}

/// @nodoc
abstract mixin class $VatRateCopyWith<$Res>  {
  factory $VatRateCopyWith(VatRate value, $Res Function(VatRate) _then) = _$VatRateCopyWithImpl;
@useResult
$Res call({
 double rate, double ht, double tva
});




}
/// @nodoc
class _$VatRateCopyWithImpl<$Res>
    implements $VatRateCopyWith<$Res> {
  _$VatRateCopyWithImpl(this._self, this._then);

  final VatRate _self;
  final $Res Function(VatRate) _then;

/// Create a copy of VatRate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rate = null,Object? ht = null,Object? tva = null,}) {
  return _then(VatRate(
rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,tva: null == tva ? _self.tva : tva // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [VatRate].
extension VatRatePatterns on VatRate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VatRate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VatRate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VatRate value)  $default,){
final _that = this;
switch (_that) {
case _VatRate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VatRate value)?  $default,){
final _that = this;
switch (_that) {
case _VatRate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double rate,  double ht,  double tva)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VatRate() when $default != null:
return $default(_that.rate,_that.ht,_that.tva);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double rate,  double ht,  double tva)  $default,) {final _that = this;
switch (_that) {
case _VatRate():
return $default(_that.rate,_that.ht,_that.tva);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double rate,  double ht,  double tva)?  $default,) {final _that = this;
switch (_that) {
case _VatRate() when $default != null:
return $default(_that.rate,_that.ht,_that.tva);case _:
  return null;

}
}

}

/// @nodoc


class _VatRate implements VatRate {
  const _VatRate({required this.rate, required this.ht, required this.tva});
  

@override final  double rate;
@override final  double ht;
@override final  double tva;

/// Create a copy of VatRate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VatRateCopyWith<_VatRate> get copyWith => __$VatRateCopyWithImpl<_VatRate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VatRate&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.ht, ht) || other.ht == ht)&&(identical(other.tva, tva) || other.tva == tva));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rate,ht,tva);
}

@override
String toString() {
    return 'VatRate(rate: $rate, ht: $ht, tva: $tva)';
}


}

/// @nodoc
abstract mixin class _$VatRateCopyWith<$Res> implements $VatRateCopyWith<$Res> {
  factory _$VatRateCopyWith(_VatRate value, $Res Function(_VatRate) _then) = __$VatRateCopyWithImpl;
@override @useResult
$Res call({
 double rate, double ht, double tva
});




}
/// @nodoc
class __$VatRateCopyWithImpl<$Res>
    implements _$VatRateCopyWith<$Res> {
  __$VatRateCopyWithImpl(this._self, this._then);

  final _VatRate _self;
  final $Res Function(_VatRate) _then;

/// Create a copy of VatRate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rate = null,Object? ht = null,Object? tva = null,}) {
  return _then(_VatRate(
rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,tva: null == tva ? _self.tva : tva // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$ScanSupplier {

 int? get existingId; String? get existingName; String? get matchedBy; String? get name; String? get siret; String? get vatNumber;
/// Create a copy of ScanSupplier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanSupplierCopyWith<ScanSupplier> get copyWith => _$ScanSupplierCopyWithImpl<ScanSupplier>(this as ScanSupplier, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanSupplier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanSupplier&&(identical(other.existingId, _this.existingId) || other.existingId == _this.existingId)&&(identical(other.existingName, _this.existingName) || other.existingName == _this.existingName)&&(identical(other.matchedBy, _this.matchedBy) || other.matchedBy == _this.matchedBy)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.siret, _this.siret) || other.siret == _this.siret)&&(identical(other.vatNumber, _this.vatNumber) || other.vatNumber == _this.vatNumber));
}


@override
int get hashCode {
  final _this = this as ScanSupplier;
  return Object.hash(runtimeType,_this.existingId,_this.existingName,_this.matchedBy,_this.name,_this.siret,_this.vatNumber);
}

@override
String toString() {
  final _this = this as ScanSupplier;
  return 'ScanSupplier(existingId: ${_this.existingId}, existingName: ${_this.existingName}, matchedBy: ${_this.matchedBy}, name: ${_this.name}, siret: ${_this.siret}, vatNumber: ${_this.vatNumber})';
}


}

/// @nodoc
abstract mixin class $ScanSupplierCopyWith<$Res>  {
  factory $ScanSupplierCopyWith(ScanSupplier value, $Res Function(ScanSupplier) _then) = _$ScanSupplierCopyWithImpl;
@useResult
$Res call({
 int? existingId, String? existingName, String? matchedBy, String? name, String? siret, String? vatNumber
});




}
/// @nodoc
class _$ScanSupplierCopyWithImpl<$Res>
    implements $ScanSupplierCopyWith<$Res> {
  _$ScanSupplierCopyWithImpl(this._self, this._then);

  final ScanSupplier _self;
  final $Res Function(ScanSupplier) _then;

/// Create a copy of ScanSupplier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? existingId = freezed,Object? existingName = freezed,Object? matchedBy = freezed,Object? name = freezed,Object? siret = freezed,Object? vatNumber = freezed,}) {
  return _then(ScanSupplier(
existingId: freezed == existingId ? _self.existingId : existingId // ignore: cast_nullable_to_non_nullable
as int?,existingName: freezed == existingName ? _self.existingName : existingName // ignore: cast_nullable_to_non_nullable
as String?,matchedBy: freezed == matchedBy ? _self.matchedBy : matchedBy // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,siret: freezed == siret ? _self.siret : siret // ignore: cast_nullable_to_non_nullable
as String?,vatNumber: freezed == vatNumber ? _self.vatNumber : vatNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ScanSupplier].
extension ScanSupplierPatterns on ScanSupplier {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanSupplier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanSupplier() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanSupplier value)  $default,){
final _that = this;
switch (_that) {
case _ScanSupplier():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanSupplier value)?  $default,){
final _that = this;
switch (_that) {
case _ScanSupplier() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? existingId,  String? existingName,  String? matchedBy,  String? name,  String? siret,  String? vatNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanSupplier() when $default != null:
return $default(_that.existingId,_that.existingName,_that.matchedBy,_that.name,_that.siret,_that.vatNumber);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? existingId,  String? existingName,  String? matchedBy,  String? name,  String? siret,  String? vatNumber)  $default,) {final _that = this;
switch (_that) {
case _ScanSupplier():
return $default(_that.existingId,_that.existingName,_that.matchedBy,_that.name,_that.siret,_that.vatNumber);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? existingId,  String? existingName,  String? matchedBy,  String? name,  String? siret,  String? vatNumber)?  $default,) {final _that = this;
switch (_that) {
case _ScanSupplier() when $default != null:
return $default(_that.existingId,_that.existingName,_that.matchedBy,_that.name,_that.siret,_that.vatNumber);case _:
  return null;

}
}

}

/// @nodoc


class _ScanSupplier implements ScanSupplier {
  const _ScanSupplier({this.existingId, this.existingName, this.matchedBy, this.name, this.siret, this.vatNumber});
  

@override final  int? existingId;
@override final  String? existingName;
@override final  String? matchedBy;
@override final  String? name;
@override final  String? siret;
@override final  String? vatNumber;

/// Create a copy of ScanSupplier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanSupplierCopyWith<_ScanSupplier> get copyWith => __$ScanSupplierCopyWithImpl<_ScanSupplier>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanSupplier&&(identical(other.existingId, existingId) || other.existingId == existingId)&&(identical(other.existingName, existingName) || other.existingName == existingName)&&(identical(other.matchedBy, matchedBy) || other.matchedBy == matchedBy)&&(identical(other.name, name) || other.name == name)&&(identical(other.siret, siret) || other.siret == siret)&&(identical(other.vatNumber, vatNumber) || other.vatNumber == vatNumber));
}


@override
int get hashCode {
    return Object.hash(runtimeType,existingId,existingName,matchedBy,name,siret,vatNumber);
}

@override
String toString() {
    return 'ScanSupplier(existingId: $existingId, existingName: $existingName, matchedBy: $matchedBy, name: $name, siret: $siret, vatNumber: $vatNumber)';
}


}

/// @nodoc
abstract mixin class _$ScanSupplierCopyWith<$Res> implements $ScanSupplierCopyWith<$Res> {
  factory _$ScanSupplierCopyWith(_ScanSupplier value, $Res Function(_ScanSupplier) _then) = __$ScanSupplierCopyWithImpl;
@override @useResult
$Res call({
 int? existingId, String? existingName, String? matchedBy, String? name, String? siret, String? vatNumber
});




}
/// @nodoc
class __$ScanSupplierCopyWithImpl<$Res>
    implements _$ScanSupplierCopyWith<$Res> {
  __$ScanSupplierCopyWithImpl(this._self, this._then);

  final _ScanSupplier _self;
  final $Res Function(_ScanSupplier) _then;

/// Create a copy of ScanSupplier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? existingId = freezed,Object? existingName = freezed,Object? matchedBy = freezed,Object? name = freezed,Object? siret = freezed,Object? vatNumber = freezed,}) {
  return _then(_ScanSupplier(
existingId: freezed == existingId ? _self.existingId : existingId // ignore: cast_nullable_to_non_nullable
as int?,existingName: freezed == existingName ? _self.existingName : existingName // ignore: cast_nullable_to_non_nullable
as String?,matchedBy: freezed == matchedBy ? _self.matchedBy : matchedBy // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,siret: freezed == siret ? _self.siret : siret // ignore: cast_nullable_to_non_nullable
as String?,vatNumber: freezed == vatNumber ? _self.vatNumber : vatNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ScanPreview {

 String get scanId; DateTime? get expiresAt; ScanSupplier get supplier; String? get invoiceNumber; String? get purchaseDate; String? get dueDate; List<ExpenseItem> get lines; double get ht; double get tva; double get ttc; List<VatRate> get byRate; double? get readTtc; List<String> get warnings; String? get duplicateNumber; String? get duplicateDate; String? get category; String? get categoryLabel; String? get categoryReason; int get pages;
/// Create a copy of ScanPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanPreviewCopyWith<ScanPreview> get copyWith => _$ScanPreviewCopyWithImpl<ScanPreview>(this as ScanPreview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanPreview&&(identical(other.scanId, _this.scanId) || other.scanId == _this.scanId)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.supplier, _this.supplier) || other.supplier == _this.supplier)&&(identical(other.invoiceNumber, _this.invoiceNumber) || other.invoiceNumber == _this.invoiceNumber)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.ht, _this.ht) || other.ht == _this.ht)&&(identical(other.tva, _this.tva) || other.tva == _this.tva)&&(identical(other.ttc, _this.ttc) || other.ttc == _this.ttc)&&const DeepCollectionEquality().equals(other.byRate, _this.byRate)&&(identical(other.readTtc, _this.readTtc) || other.readTtc == _this.readTtc)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&(identical(other.duplicateNumber, _this.duplicateNumber) || other.duplicateNumber == _this.duplicateNumber)&&(identical(other.duplicateDate, _this.duplicateDate) || other.duplicateDate == _this.duplicateDate)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryLabel, _this.categoryLabel) || other.categoryLabel == _this.categoryLabel)&&(identical(other.categoryReason, _this.categoryReason) || other.categoryReason == _this.categoryReason)&&(identical(other.pages, _this.pages) || other.pages == _this.pages));
}


@override
int get hashCode {
  final _this = this as ScanPreview;
  return Object.hashAll([runtimeType,_this.scanId,_this.expiresAt,_this.supplier,_this.invoiceNumber,_this.purchaseDate,_this.dueDate,const DeepCollectionEquality().hash(_this.lines),_this.ht,_this.tva,_this.ttc,const DeepCollectionEquality().hash(_this.byRate),_this.readTtc,const DeepCollectionEquality().hash(_this.warnings),_this.duplicateNumber,_this.duplicateDate,_this.category,_this.categoryLabel,_this.categoryReason,_this.pages]);
}

@override
String toString() {
  final _this = this as ScanPreview;
  return 'ScanPreview(scanId: ${_this.scanId}, expiresAt: ${_this.expiresAt}, supplier: ${_this.supplier}, invoiceNumber: ${_this.invoiceNumber}, purchaseDate: ${_this.purchaseDate}, dueDate: ${_this.dueDate}, lines: ${_this.lines}, ht: ${_this.ht}, tva: ${_this.tva}, ttc: ${_this.ttc}, byRate: ${_this.byRate}, readTtc: ${_this.readTtc}, warnings: ${_this.warnings}, duplicateNumber: ${_this.duplicateNumber}, duplicateDate: ${_this.duplicateDate}, category: ${_this.category}, categoryLabel: ${_this.categoryLabel}, categoryReason: ${_this.categoryReason}, pages: ${_this.pages})';
}


}

/// @nodoc
abstract mixin class $ScanPreviewCopyWith<$Res>  {
  factory $ScanPreviewCopyWith(ScanPreview value, $Res Function(ScanPreview) _then) = _$ScanPreviewCopyWithImpl;
@useResult
$Res call({
 String scanId, DateTime? expiresAt, ScanSupplier supplier, String? invoiceNumber, String? purchaseDate, String? dueDate, List<ExpenseItem> lines, double ht, double tva, double ttc, List<VatRate> byRate, double? readTtc, List<String> warnings, String? duplicateNumber, String? duplicateDate, String? category, String? categoryLabel, String? categoryReason, int pages
});


$ScanSupplierCopyWith<$Res> get supplier;

}
/// @nodoc
class _$ScanPreviewCopyWithImpl<$Res>
    implements $ScanPreviewCopyWith<$Res> {
  _$ScanPreviewCopyWithImpl(this._self, this._then);

  final ScanPreview _self;
  final $Res Function(ScanPreview) _then;

/// Create a copy of ScanPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scanId = null,Object? expiresAt = freezed,Object? supplier = null,Object? invoiceNumber = freezed,Object? purchaseDate = freezed,Object? dueDate = freezed,Object? lines = null,Object? ht = null,Object? tva = null,Object? ttc = null,Object? byRate = null,Object? readTtc = freezed,Object? warnings = null,Object? duplicateNumber = freezed,Object? duplicateDate = freezed,Object? category = freezed,Object? categoryLabel = freezed,Object? categoryReason = freezed,Object? pages = null,}) {
  return _then(ScanPreview(
scanId: null == scanId ? _self.scanId : scanId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,supplier: null == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as ScanSupplier,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ExpenseItem>,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,tva: null == tva ? _self.tva : tva // ignore: cast_nullable_to_non_nullable
as double,ttc: null == ttc ? _self.ttc : ttc // ignore: cast_nullable_to_non_nullable
as double,byRate: null == byRate ? _self.byRate : byRate // ignore: cast_nullable_to_non_nullable
as List<VatRate>,readTtc: freezed == readTtc ? _self.readTtc : readTtc // ignore: cast_nullable_to_non_nullable
as double?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,duplicateNumber: freezed == duplicateNumber ? _self.duplicateNumber : duplicateNumber // ignore: cast_nullable_to_non_nullable
as String?,duplicateDate: freezed == duplicateDate ? _self.duplicateDate : duplicateDate // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryLabel: freezed == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String?,categoryReason: freezed == categoryReason ? _self.categoryReason : categoryReason // ignore: cast_nullable_to_non_nullable
as String?,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ScanPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanSupplierCopyWith<$Res> get supplier {
  
  return $ScanSupplierCopyWith<$Res>(_self.supplier, (value) {
    return _then(_self.copyWith(supplier: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScanPreview].
extension ScanPreviewPatterns on ScanPreview {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanPreview() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanPreview value)  $default,){
final _that = this;
switch (_that) {
case _ScanPreview():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanPreview value)?  $default,){
final _that = this;
switch (_that) {
case _ScanPreview() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String scanId,  DateTime? expiresAt,  ScanSupplier supplier,  String? invoiceNumber,  String? purchaseDate,  String? dueDate,  List<ExpenseItem> lines,  double ht,  double tva,  double ttc,  List<VatRate> byRate,  double? readTtc,  List<String> warnings,  String? duplicateNumber,  String? duplicateDate,  String? category,  String? categoryLabel,  String? categoryReason,  int pages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanPreview() when $default != null:
return $default(_that.scanId,_that.expiresAt,_that.supplier,_that.invoiceNumber,_that.purchaseDate,_that.dueDate,_that.lines,_that.ht,_that.tva,_that.ttc,_that.byRate,_that.readTtc,_that.warnings,_that.duplicateNumber,_that.duplicateDate,_that.category,_that.categoryLabel,_that.categoryReason,_that.pages);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String scanId,  DateTime? expiresAt,  ScanSupplier supplier,  String? invoiceNumber,  String? purchaseDate,  String? dueDate,  List<ExpenseItem> lines,  double ht,  double tva,  double ttc,  List<VatRate> byRate,  double? readTtc,  List<String> warnings,  String? duplicateNumber,  String? duplicateDate,  String? category,  String? categoryLabel,  String? categoryReason,  int pages)  $default,) {final _that = this;
switch (_that) {
case _ScanPreview():
return $default(_that.scanId,_that.expiresAt,_that.supplier,_that.invoiceNumber,_that.purchaseDate,_that.dueDate,_that.lines,_that.ht,_that.tva,_that.ttc,_that.byRate,_that.readTtc,_that.warnings,_that.duplicateNumber,_that.duplicateDate,_that.category,_that.categoryLabel,_that.categoryReason,_that.pages);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String scanId,  DateTime? expiresAt,  ScanSupplier supplier,  String? invoiceNumber,  String? purchaseDate,  String? dueDate,  List<ExpenseItem> lines,  double ht,  double tva,  double ttc,  List<VatRate> byRate,  double? readTtc,  List<String> warnings,  String? duplicateNumber,  String? duplicateDate,  String? category,  String? categoryLabel,  String? categoryReason,  int pages)?  $default,) {final _that = this;
switch (_that) {
case _ScanPreview() when $default != null:
return $default(_that.scanId,_that.expiresAt,_that.supplier,_that.invoiceNumber,_that.purchaseDate,_that.dueDate,_that.lines,_that.ht,_that.tva,_that.ttc,_that.byRate,_that.readTtc,_that.warnings,_that.duplicateNumber,_that.duplicateDate,_that.category,_that.categoryLabel,_that.categoryReason,_that.pages);case _:
  return null;

}
}

}

/// @nodoc


class _ScanPreview extends ScanPreview {
  const _ScanPreview({required this.scanId, this.expiresAt, required this.supplier, this.invoiceNumber, this.purchaseDate, this.dueDate, required  List<ExpenseItem> lines, required this.ht, required this.tva, required this.ttc, required  List<VatRate> byRate, this.readTtc, required  List<String> warnings, this.duplicateNumber, this.duplicateDate, this.category, this.categoryLabel, this.categoryReason, required this.pages}): _lines = lines,_byRate = byRate,_warnings = warnings,super._();
  

@override final  String scanId;
@override final  DateTime? expiresAt;
@override final  ScanSupplier supplier;
@override final  String? invoiceNumber;
@override final  String? purchaseDate;
@override final  String? dueDate;
 final  List<ExpenseItem> _lines;
@override List<ExpenseItem> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  double ht;
@override final  double tva;
@override final  double ttc;
 final  List<VatRate> _byRate;
@override List<VatRate> get byRate {
  if (_byRate is EqualUnmodifiableListView) return _byRate;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byRate);
}

@override final  double? readTtc;
 final  List<String> _warnings;
@override List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

@override final  String? duplicateNumber;
@override final  String? duplicateDate;
@override final  String? category;
@override final  String? categoryLabel;
@override final  String? categoryReason;
@override final  int pages;

/// Create a copy of ScanPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanPreviewCopyWith<_ScanPreview> get copyWith => __$ScanPreviewCopyWithImpl<_ScanPreview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanPreview&&(identical(other.scanId, scanId) || other.scanId == scanId)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.supplier, supplier) || other.supplier == supplier)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.ht, ht) || other.ht == ht)&&(identical(other.tva, tva) || other.tva == tva)&&(identical(other.ttc, ttc) || other.ttc == ttc)&&const DeepCollectionEquality().equals(other.byRate, _byRate)&&(identical(other.readTtc, readTtc) || other.readTtc == readTtc)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&(identical(other.duplicateNumber, duplicateNumber) || other.duplicateNumber == duplicateNumber)&&(identical(other.duplicateDate, duplicateDate) || other.duplicateDate == duplicateDate)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryLabel, categoryLabel) || other.categoryLabel == categoryLabel)&&(identical(other.categoryReason, categoryReason) || other.categoryReason == categoryReason)&&(identical(other.pages, pages) || other.pages == pages));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,scanId,expiresAt,supplier,invoiceNumber,purchaseDate,dueDate,const DeepCollectionEquality().hash(_lines),ht,tva,ttc,const DeepCollectionEquality().hash(_byRate),readTtc,const DeepCollectionEquality().hash(_warnings),duplicateNumber,duplicateDate,category,categoryLabel,categoryReason,pages]);
}

@override
String toString() {
    return 'ScanPreview(scanId: $scanId, expiresAt: $expiresAt, supplier: $supplier, invoiceNumber: $invoiceNumber, purchaseDate: $purchaseDate, dueDate: $dueDate, lines: $lines, ht: $ht, tva: $tva, ttc: $ttc, byRate: $byRate, readTtc: $readTtc, warnings: $warnings, duplicateNumber: $duplicateNumber, duplicateDate: $duplicateDate, category: $category, categoryLabel: $categoryLabel, categoryReason: $categoryReason, pages: $pages)';
}


}

/// @nodoc
abstract mixin class _$ScanPreviewCopyWith<$Res> implements $ScanPreviewCopyWith<$Res> {
  factory _$ScanPreviewCopyWith(_ScanPreview value, $Res Function(_ScanPreview) _then) = __$ScanPreviewCopyWithImpl;
@override @useResult
$Res call({
 String scanId, DateTime? expiresAt, ScanSupplier supplier, String? invoiceNumber, String? purchaseDate, String? dueDate, List<ExpenseItem> lines, double ht, double tva, double ttc, List<VatRate> byRate, double? readTtc, List<String> warnings, String? duplicateNumber, String? duplicateDate, String? category, String? categoryLabel, String? categoryReason, int pages
});


@override $ScanSupplierCopyWith<$Res> get supplier;

}
/// @nodoc
class __$ScanPreviewCopyWithImpl<$Res>
    implements _$ScanPreviewCopyWith<$Res> {
  __$ScanPreviewCopyWithImpl(this._self, this._then);

  final _ScanPreview _self;
  final $Res Function(_ScanPreview) _then;

/// Create a copy of ScanPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scanId = null,Object? expiresAt = freezed,Object? supplier = null,Object? invoiceNumber = freezed,Object? purchaseDate = freezed,Object? dueDate = freezed,Object? lines = null,Object? ht = null,Object? tva = null,Object? ttc = null,Object? byRate = null,Object? readTtc = freezed,Object? warnings = null,Object? duplicateNumber = freezed,Object? duplicateDate = freezed,Object? category = freezed,Object? categoryLabel = freezed,Object? categoryReason = freezed,Object? pages = null,}) {
  return _then(_ScanPreview(
scanId: null == scanId ? _self.scanId : scanId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,supplier: null == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as ScanSupplier,invoiceNumber: freezed == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as String?,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ExpenseItem>,ht: null == ht ? _self.ht : ht // ignore: cast_nullable_to_non_nullable
as double,tva: null == tva ? _self.tva : tva // ignore: cast_nullable_to_non_nullable
as double,ttc: null == ttc ? _self.ttc : ttc // ignore: cast_nullable_to_non_nullable
as double,byRate: null == byRate ? _self._byRate : byRate // ignore: cast_nullable_to_non_nullable
as List<VatRate>,readTtc: freezed == readTtc ? _self.readTtc : readTtc // ignore: cast_nullable_to_non_nullable
as double?,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,duplicateNumber: freezed == duplicateNumber ? _self.duplicateNumber : duplicateNumber // ignore: cast_nullable_to_non_nullable
as String?,duplicateDate: freezed == duplicateDate ? _self.duplicateDate : duplicateDate // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryLabel: freezed == categoryLabel ? _self.categoryLabel : categoryLabel // ignore: cast_nullable_to_non_nullable
as String?,categoryReason: freezed == categoryReason ? _self.categoryReason : categoryReason // ignore: cast_nullable_to_non_nullable
as String?,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ScanPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanSupplierCopyWith<$Res> get supplier {
  
  return $ScanSupplierCopyWith<$Res>(_self.supplier, (value) {
    return _then(_self.copyWith(supplier: value));
  });
}
}

// dart format on
