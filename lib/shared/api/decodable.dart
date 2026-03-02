// ignore: one_member_abstracts
abstract class Decodable<T> {
  T decode(dynamic data);
}

// Implementation Example
// class TypeDecodable<T> implements Decodable<TypeDecodable<T>> {
//   T value;
//
//   TypeDecodable({required this.value});
//
//   @override
//   TypeDecodable<T> decode(dynamic data) {
//     value = data as T;
//     return this;
//   }
// }
