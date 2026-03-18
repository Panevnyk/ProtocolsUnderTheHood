//
//  main.swift
//  GenericSpecialization
//
//  Created by Panevnyk, Vladyslav on 3/10/26.
//

protocol SomeProtocol {
    func doSomething()  -> Int
}

struct SomeStruct: SomeProtocol {
    func doSomething() -> Int {
        return 10
    }
}

func doSomething<T: SomeProtocol>(_ value: T) -> Int {
    value.doSomething()
}

let someValue = SomeStruct()
let result = doSomething(someValue)

// ************************************
//MARK: - Run in terminal: GenericSpecialization % swiftc -O -emit-sil main.swift | xcrun swift-demangle
// ************************************

//// main
//// Isolation: unspecified
//sil @main : $@convention(c) (Int32, UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>) -> Int32 {
//[%1: noescape **]
//[global: read,write,copy,deinit_barrier]
//bb0(%0 : $Int32, %1 : $UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>):
//  alloc_global @main.someValue : main.SomeStruct // id: %2
//  %3 = global_addr @main.someValue : main.SomeStruct : $*SomeStruct // user: %5
//  %4 = struct $SomeStruct ()                      // user: %5
//  store %4 to %3 : $*SomeStruct                   // id: %5
//  alloc_global @main.result : Swift.Int                // id: %6
//  %7 = global_addr @main.result : Swift.Int : $*Int    // user: %10
//  %8 = integer_literal $Builtin.Int64, 10         // user: %9
//  %9 = struct $Int (%8 : $Builtin.Int64)          // user: %10
//  store %9 to %7 : $*Int                          // id: %10
//  %11 = integer_literal $Builtin.Int32, 0         // user: %12
//  %12 = struct $Int32 (%11 : $Builtin.Int32)      // user: %13
//  return %12 : $Int32                             // id: %13
//} // end sil function 'main'
//
//// SomeStruct.init()
//// Isolation: unspecified
//sil hidden @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct {
//[global: ]
//// %0 "$metatype"
//bb0(%0 : $@thin SomeStruct.Type):
//  %1 = struct $SomeStruct ()                      // user: %2
//  return %1 : $SomeStruct                         // id: %2
//} // end sil function 'main.SomeStruct.init() -> main.SomeStruct'
//
//// doSomething<A>(_:)
//// Isolation: unspecified
//sil hidden @main.doSomething<A where A: main.SomeProtocol>(A) -> Swift.Int : $@convention(thin) <T where T : SomeProtocol> (@in_guaranteed T) -> Int {
//[%0: read v**, write v**, copy v**, destroy v**]
//[global: read,write,copy,destroy,allocate,deinit_barrier]
//// %0 "value"                                     // users: %3, %1
//bb0(%0 : $*T):
//  debug_value %0 : $*T, let, name "value", argno 1, expr op_deref // id: %1
//  %2 = witness_method $T, #SomeProtocol.doSomething : <Self where Self : SomeProtocol> (Self) -> () -> Int : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %3
//  %3 = apply %2<T>(%0) : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %4
//  return %3 : $Int                                // id: %4
//} // end sil function 'main.doSomething<A where A: main.SomeProtocol>(A) -> Swift.Int'
//
//// SomeStruct.doSomething()
//// Isolation: unspecified
//sil hidden @main.SomeStruct.doSomething() -> Swift.Int : $@convention(method) (SomeStruct) -> Int {
//[global: ]
//// %0 "self"                                      // user: %1
//bb0(%0 : $SomeStruct):
//  debug_value %0 : $SomeStruct, let, name "self", argno 1 // id: %1
//  %2 = integer_literal $Builtin.Int64, 10         // user: %3
//  %3 = struct $Int (%2 : $Builtin.Int64)          // user: %4
//  return %3 : $Int                                // id: %4
//} // end sil function 'main.SomeStruct.doSomething() -> Swift.Int'
//
//// protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//sil private [transparent] [thunk] @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main : $@convention(witness_method: SomeProtocol) (@in_guaranteed SomeStruct) -> Int {
//[global: ]
//bb0(%0 : $*SomeStruct):
//  %1 = integer_literal $Builtin.Int64, 10         // user: %2
//  %2 = struct $Int (%1 : $Builtin.Int64)          // user: %3
//  return %2 : $Int                                // id: %3
//} // end sil function 'protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main'
//
//sil_witness_table hidden SomeStruct: SomeProtocol module main {
//  method #SomeProtocol.doSomething: <Self where Self : SomeProtocol> (Self) -> () -> Int : @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main    // protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//}
