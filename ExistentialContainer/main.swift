//
//  main.swift
//  ExistentialContainer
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

func doSomething(_ value: SomeProtocol) -> Int {
    value.doSomething()
}

let someValue: any SomeProtocol = SomeStruct()
let result = doSomething(someValue)

// ************************************
//MARK: - Run in terminal: ExistentialContainer % swiftc -emit-sil main.swift | xcrun swift-demangle
// ************************************

//// main
//// Isolation: unspecified
//sil @main : $@convention(c) (Int32, UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>) -> Int32 {
//bb0(%0 : $Int32, %1 : $UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>):
//  alloc_global @main.someValue : main.SomeProtocol // id: %2
//  %3 = global_addr @main.someValue : main.SomeProtocol : $*any SomeProtocol // users: %12, %7
//  %4 = metatype $@thin SomeStruct.Type            // user: %6
//  // function_ref SomeStruct.init()
//  %5 = function_ref @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %6
//  %6 = apply %5(%4) : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %8
//  %7 = init_existential_addr %3, $SomeStruct      // user: %8
//  store %6 to %7                                  // id: %8
//  alloc_global @main.result : Swift.Int                // id: %9
//  %10 = global_addr @main.result : Swift.Int : $*Int   // user: %13
//  // function_ref doSomething(_:)
//  %11 = function_ref @main.doSomething(main.SomeProtocol) -> Swift.Int : $@convention(thin) (@in_guaranteed any SomeProtocol) -> Int // user: %12
//  %12 = apply %11(%3) : $@convention(thin) (@in_guaranteed any SomeProtocol) -> Int // user: %13
//  store %12 to %10                                // id: %13
//  %14 = integer_literal $Builtin.Int32, 0         // user: %15
//  %15 = struct $Int32 (%14)                       // user: %16
//  return %15                                      // id: %16
//} // end sil function 'main'
//
//// SomeStruct.init()
//// Isolation: unspecified
//sil hidden @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct {
//// %0 "$metatype"
//bb0(%0 : $@thin SomeStruct.Type):
//  %1 = alloc_stack [var_decl] $SomeStruct, var, name "self", type $SomeStruct // users: %2, %3
//  %2 = load %1                                    // user: %4
//  dealloc_stack %1                                // id: %3
//  return %2                                       // id: %4
//} // end sil function 'main.SomeStruct.init() -> main.SomeStruct'
//
//// doSomething(_:)
//// Isolation: unspecified
//sil hidden @main.doSomething(main.SomeProtocol) -> Swift.Int : $@convention(thin) (@in_guaranteed any SomeProtocol) -> Int {
//// %0 "value"                                     // users: %2, %1
//bb0(%0 : $*any SomeProtocol):
//  debug_value %0, let, name "value", argno 1, expr op_deref // id: %1
//  %2 = open_existential_addr immutable_access %0 to $*@opened("EEC5A9B6-1EE8-11F1-8653-6A98C53D0D65", any SomeProtocol) Self // users: %4, %4, %3
//  %3 = witness_method $@opened("EEC5A9B6-1EE8-11F1-8653-6A98C53D0D65", any SomeProtocol) Self, #SomeProtocol.doSomething : <Self where Self : SomeProtocol> (Self) -> () -> Int, %2 : $*@opened("EEC5A9B6-1EE8-11F1-8653-6A98C53D0D65", any SomeProtocol) Self : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // type-defs: %2; user: %4
//  %4 = apply %3<@opened("EEC5A9B6-1EE8-11F1-8653-6A98C53D0D65", any SomeProtocol) Self>(%2) : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // type-defs: %2; user: %5
//  return %4                                       // id: %5
//} // end sil function 'main.doSomething(main.SomeProtocol) -> Swift.Int'
//
//// SomeStruct.doSomething()
//// Isolation: unspecified
//sil hidden @main.SomeStruct.doSomething() -> Swift.Int : $@convention(method) (SomeStruct) -> Int {
//// %0 "self"                                      // user: %1
//bb0(%0 : $SomeStruct):
//  debug_value %0, let, name "self", argno 1       // id: %1
//  %2 = integer_literal $Builtin.Int64, 10         // user: %3
//  %3 = struct $Int (%2)                           // user: %4
//  return %3                                       // id: %4
//} // end sil function 'main.SomeStruct.doSomething() -> Swift.Int'
//
//// Int.init(_builtinIntegerLiteral:)
//// Isolation: unspecified
//sil public_external [transparent] @Swift.Int.init(_builtinIntegerLiteral: Builtin.IntLiteral) -> Swift.Int : $@convention(method) (Builtin.IntLiteral, @thin Int.Type) -> Int {
//// %0                                             // user: %2
//bb0(%0 : $Builtin.IntLiteral, %1 : $@thin Int.Type):
//  %2 = builtin "s_to_s_checked_trunc_IntLiteral_Int64"(%0) : $(Builtin.Int64, Builtin.Int1) // user: %3
//  %3 = tuple_extract %2, 0                        // user: %4
//  %4 = struct $Int (%3)                           // user: %5
//  return %4                                       // id: %5
//} // end sil function 'Swift.Int.init(_builtinIntegerLiteral: Builtin.IntLiteral) -> Swift.Int'
//
//// protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//// Isolation: unspecified
//sil private [transparent] [thunk] @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main : $@convention(witness_method: SomeProtocol) (@in_guaranteed SomeStruct) -> Int {
//// %0                                             // user: %1
//bb0(%0 : $*SomeStruct):
//  %1 = load %0                                    // user: %3
//  // function_ref SomeStruct.doSomething()
//  %2 = function_ref @main.SomeStruct.doSomething() -> Swift.Int : $@convention(method) (SomeStruct) -> Int // user: %3
//  %3 = apply %2(%1) : $@convention(method) (SomeStruct) -> Int // user: %4
//  return %3                                       // id: %4
//} // end sil function 'protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main'
//
//sil_witness_table hidden SomeStruct: SomeProtocol module main {
//  method #SomeProtocol.doSomething: <Self where Self : SomeProtocol> (Self) -> () -> Int : @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main    // protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//}
