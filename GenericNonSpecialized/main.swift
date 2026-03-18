//
//  main.swift
//  GenericNonSpecialized
//
//  Created by Panevnyk, Vladyslav on 3/12/26.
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

let someValue: any SomeProtocol = SomeStruct()
let result = doSomething(someValue)

// ************************************
//MARK: - Run in terminal: GenericSpecialization % swiftc -O -emit-sil main.swift | xcrun swift-demangle
// ************************************

//// main
//// Isolation: unspecified
//sil @main : $@convention(c) (Int32, UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>) -> Int32 {
//[%1: noescape **]
//[global: read,write,copy,destroy,allocate,deinit_barrier]
//bb0(%0 : $Int32, %1 : $UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>):
//  alloc_global @main.someValue : main.SomeProtocol // id: %2
//  %3 = global_addr @main.someValue : main.SomeProtocol : $*any SomeProtocol // users: %9, %5
//  %4 = struct $SomeStruct ()                      // user: %6
//  %5 = init_existential_addr %3, $SomeStruct      // user: %6
//  store %4 to %5                                  // id: %6
//  alloc_global @main.result : Swift.Int                // id: %7
//  %8 = global_addr @main.result : Swift.Int : $*Int    // user: %12
//  %9 = open_existential_addr immutable_access %3 to $*@opened("BE63A9A4-1E06-11F1-A469-6A98C53D0D65", any SomeProtocol) Self // users: %11, %11
//  // function_ref doSomething<A>(_:)
//  %10 = function_ref @main.doSomething<A where A: main.SomeProtocol>(A) -> Swift.Int : $@convention(thin) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %11
//  %11 = apply %10<@opened("BE63A9A4-1E06-11F1-A469-6A98C53D0D65", any SomeProtocol) Self>(%9) : $@convention(thin) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // type-defs: %9; user: %12
//  store %11 to %8                                 // id: %12
//  %13 = integer_literal $Builtin.Int32, 0         // user: %14
//  %14 = struct $Int32 (%13)                       // user: %15
//  return %14                                      // id: %15
//} // end sil function 'main'
//
//// SomeStruct.init()
//// Isolation: unspecified
//sil hidden @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct {
//[global: ]
//// %0 "$metatype"
//bb0(%0 : $@thin SomeStruct.Type):
//  %1 = struct $SomeStruct ()                      // user: %2
//  return %1                                       // id: %2
//} // end sil function 'main.SomeStruct.init() -> main.SomeStruct'
//
//// doSomething<A>(_:)
//// Isolation: unspecified
//sil hidden @main.doSomething<A where A: main.SomeProtocol>(A) -> Swift.Int : $@convention(thin) <T where T : SomeProtocol> (@in_guaranteed T) -> Int {
//[%0: read v**, write v**, copy v**, destroy v**]
//[global: read,write,copy,destroy,allocate,deinit_barrier]
//// %0 "value"                                     // users: %3, %1
//bb0(%0 : $*T):
//  debug_value %0, let, name "value", argno 1, expr op_deref // id: %1
//  %2 = witness_method $T, #SomeProtocol.doSomething : <Self where Self : SomeProtocol> (Self) -> () -> Int : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %3
//  %3 = apply %2<T>(%0) : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %4
//  return %3                                       // id: %4
//} // end sil function 'main.doSomething<A where A: main.SomeProtocol>(A) -> Swift.Int'
//
//// SomeStruct.doSomething()
//// Isolation: unspecified
//sil hidden @main.SomeStruct.doSomething() -> Swift.Int : $@convention(method) (SomeStruct) -> Int {
//[global: ]
//// %0 "self"                                      // user: %1
//bb0(%0 : $SomeStruct):
//  debug_value %0, let, name "self", argno 1       // id: %1
//  %2 = integer_literal $Builtin.Int64, 10         // user: %3
//  %3 = struct $Int (%2)                           // user: %4
//  return %3                                       // id: %4
//} // end sil function 'main.SomeStruct.doSomething() -> Swift.Int'
//
//// protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//// Isolation: unspecified
//sil private [transparent] [thunk] @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main : $@convention(witness_method: SomeProtocol) (@in_guaranteed SomeStruct) -> Int {
//[global: ]
//bb0(%0 : $*SomeStruct):
//  %1 = integer_literal $Builtin.Int64, 10         // user: %2
//  %2 = struct $Int (%1)                           // user: %3
//  return %2                                       // id: %3
//} // end sil function 'protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main'
//
//sil_witness_table hidden SomeStruct: SomeProtocol module main {
//  method #SomeProtocol.doSomething: <Self where Self : SomeProtocol> (Self) -> () -> Int : @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main    // protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//}
