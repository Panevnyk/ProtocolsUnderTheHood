//
//  main.swift
//  SomeVSAny
//
//  Created by Panevnyk, Vladyslav on 3/17/26.
//

protocol SomeProtocol {
    func doSomething()  -> Int
}

struct SomeStruct: SomeProtocol {
    func doSomething() -> Int {
        return 10
    }
}

struct AnotherSomeStruct: SomeProtocol {
    func doSomething() -> Int {
        return 3
    }
}

func doSome(_ value: some SomeProtocol) -> some SomeProtocol {
    value.doSomething() > 5 ? SomeStruct() : SomeStruct()
}

func doAny(_ value: any SomeProtocol) -> any SomeProtocol {
    value.doSomething() > 5 ? value : AnotherSomeStruct()
}

let someValue: any SomeProtocol = SomeStruct()

let someResult = doSome(someValue)
let anyResult = doAny(someValue)

// ************************************
//MARK: - Run in terminal: SomeVSAny % swiftc -emit-sil main.swift | xcrun swift-demangle
// ************************************

//// main
//// Isolation: unspecified
//sil @main : $@convention(c) (Int32, UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>) -> Int32 {
//bb0(%0 : $Int32, %1 : $UnsafeMutablePointer<Optional<UnsafeMutablePointer<Int8>>>):
//  alloc_global @main.someValue : main.SomeProtocol // id: %2
//  %3 = global_addr @main.someValue : main.SomeProtocol : $*any SomeProtocol // users: %18, %11, %7
//  %4 = metatype $@thin SomeStruct.Type            // user: %6
//  // function_ref SomeStruct.init()
//  %5 = function_ref @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %6
//  %6 = apply %5(%4) : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %8
//  %7 = init_existential_addr %3, $SomeStruct      // user: %8
//  store %6 to %7                                  // id: %8
//  alloc_global @main.someResult : main.SomeProtocol // id: %9
//  %10 = global_addr @main.someResult : main.SomeProtocol : $*any SomeProtocol // user: %13
//  %11 = open_existential_addr immutable_access %3 to $*@opened("2D280DD8-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self // users: %14, %14, %13
//  // function_ref doSome<A>(_:)
//  %12 = function_ref @main.doSome<A where A: main.SomeProtocol>(A) -> some : $@convention(thin) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> @out SomeStruct // user: %14
//  %13 = init_existential_addr %10, $@_opaqueReturnTypeOf("main.doSome<A where A: main.SomeProtocol>(A) -> some", 0) __<@opened("2D280DD8-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self> // type-defs: %11; user: %14
//  %14 = apply %12<@opened("2D280DD8-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self>(%13, %11) : $@convention(thin) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> @out SomeStruct // type-defs: %11
//  alloc_global @main.anyResult : main.SomeProtocol // id: %15
//  %16 = global_addr @main.anyResult : main.SomeProtocol : $*any SomeProtocol // user: %18
//  // function_ref doAny(_:)
//  %17 = function_ref @main.doAny(main.SomeProtocol) -> main.SomeProtocol : $@convention(thin) (@in_guaranteed any SomeProtocol) -> @out any SomeProtocol // user: %18
//  %18 = apply %17(%16, %3) : $@convention(thin) (@in_guaranteed any SomeProtocol) -> @out any SomeProtocol
//  %19 = integer_literal $Builtin.Int32, 0         // user: %20
//  %20 = struct $Int32 (%19)                       // user: %21
//  return %20                                      // id: %21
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
//// doSome<A>(_:)
//// Isolation: unspecified
//sil hidden @main.doSome<A where A: main.SomeProtocol>(A) -> some : $@convention(thin) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> @out @_opaqueReturnTypeOf("main.doSome<A where A: main.SomeProtocol>(A) -> some", 0) __<τ_0_0> {
//// %0 "$return_value"                             // user: %18
//// %1 "value"                                     // users: %4, %2
//bb0(%0 : $*SomeStruct, %1 : $*τ_0_0):
//  debug_value %1, let, name "value", argno 1, expr op_deref // id: %2
//  %3 = witness_method $τ_0_0, #SomeProtocol.doSomething : <Self where Self : SomeProtocol> (Self) -> () -> Int : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %4
//  %4 = apply %3<τ_0_0>(%1) : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // user: %6
//  %5 = integer_literal $Builtin.Int64, 5          // user: %7
//  %6 = struct_extract %4, #Int._value             // user: %7
//  %7 = builtin "cmp_slt_Int64"(%5, %6) : $Builtin.Int1 // user: %8
//  cond_br %7, bb1, bb2                            // id: %8
//
//bb1:                                              // Preds: bb0
//  %9 = metatype $@thin SomeStruct.Type            // user: %11
//  // function_ref SomeStruct.init()
//  %10 = function_ref @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %11
//  %11 = apply %10(%9) : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %12
//  br bb3(%11)                                     // id: %12
//
//bb2:                                              // Preds: bb0
//  %13 = metatype $@thin SomeStruct.Type           // user: %15
//  // function_ref SomeStruct.init()
//  %14 = function_ref @main.SomeStruct.init() -> main.SomeStruct : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %15
//  %15 = apply %14(%13) : $@convention(method) (@thin SomeStruct.Type) -> SomeStruct // user: %16
//  br bb3(%15)                                     // id: %16
//
//// %17                                            // user: %18
//bb3(%17 : $SomeStruct):                           // Preds: bb2 bb1
//  store %17 to %0                                 // id: %18
//  %19 = tuple ()                                  // user: %20
//  return %19                                      // id: %20
//} // end sil function 'main.doSome<A where A: main.SomeProtocol>(A) -> some'
//
//// doAny(_:)
//// Isolation: unspecified
//sil hidden @main.doAny(main.SomeProtocol) -> main.SomeProtocol : $@convention(thin) (@in_guaranteed any SomeProtocol) -> @out any SomeProtocol {
//// %0 "$return_value"                             // users: %15, %10
//// %1 "value"                                     // users: %10, %3, %2
//bb0(%0 : $*any SomeProtocol, %1 : $*any SomeProtocol):
//  debug_value %1, let, name "value", argno 1, expr op_deref // id: %2
//  %3 = open_existential_addr immutable_access %1 to $*@opened("2D282962-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self // users: %5, %5, %4
//  %4 = witness_method $@opened("2D282962-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self, #SomeProtocol.doSomething : <Self where Self : SomeProtocol> (Self) -> () -> Int, %3 : $*@opened("2D282962-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // type-defs: %3; user: %5
//  %5 = apply %4<@opened("2D282962-21FB-11F1-ABFD-6A98C53D0D65", any SomeProtocol) Self>(%3) : $@convention(witness_method: SomeProtocol) <τ_0_0 where τ_0_0 : SomeProtocol> (@in_guaranteed τ_0_0) -> Int // type-defs: %3; user: %7
//  %6 = integer_literal $Builtin.Int64, 5          // user: %8
//  %7 = struct_extract %5, #Int._value             // user: %8
//  %8 = builtin "cmp_slt_Int64"(%6, %7) : $Builtin.Int1 // user: %9
//  cond_br %8, bb1, bb2                            // id: %9
//
//bb1:                                              // Preds: bb0
//  copy_addr %1 to [init] %0                       // id: %10
//  br bb3                                          // id: %11
//
//bb2:                                              // Preds: bb0
//  %12 = metatype $@thin AnotherSomeStruct.Type    // user: %14
//  // function_ref AnotherSomeStruct.init()
//  %13 = function_ref @main.AnotherSomeStruct.init() -> main.AnotherSomeStruct : $@convention(method) (@thin AnotherSomeStruct.Type) -> AnotherSomeStruct // user: %14
//  %14 = apply %13(%12) : $@convention(method) (@thin AnotherSomeStruct.Type) -> AnotherSomeStruct // user: %16
//  %15 = init_existential_addr %0, $AnotherSomeStruct // user: %16
//  store %14 to %15                                // id: %16
//  br bb3                                          // id: %17
//
//bb3:                                              // Preds: bb2 bb1
//  %18 = tuple ()                                  // user: %19
//  return %18                                      // id: %19
//} // end sil function 'main.doAny(main.SomeProtocol) -> main.SomeProtocol'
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
//// AnotherSomeStruct.doSomething()
//// Isolation: unspecified
//sil hidden @main.AnotherSomeStruct.doSomething() -> Swift.Int : $@convention(method) (AnotherSomeStruct) -> Int {
//// %0 "self"                                      // user: %1
//bb0(%0 : $AnotherSomeStruct):
//  debug_value %0, let, name "self", argno 1       // id: %1
//  %2 = integer_literal $Builtin.Int64, 3          // user: %3
//  %3 = struct $Int (%2)                           // user: %4
//  return %3                                       // id: %4
//} // end sil function 'main.AnotherSomeStruct.doSomething() -> Swift.Int'
//
//// AnotherSomeStruct.init()
//// Isolation: unspecified
//sil hidden @main.AnotherSomeStruct.init() -> main.AnotherSomeStruct : $@convention(method) (@thin AnotherSomeStruct.Type) -> AnotherSomeStruct {
//// %0 "$metatype"
//bb0(%0 : $@thin AnotherSomeStruct.Type):
//  %1 = alloc_stack [var_decl] $AnotherSomeStruct, var, name "self", type $AnotherSomeStruct // users: %2, %3
//  %2 = load %1                                    // user: %4
//  dealloc_stack %1                                // id: %3
//  return %2                                       // id: %4
//} // end sil function 'main.AnotherSomeStruct.init() -> main.AnotherSomeStruct'
//
//// protocol witness for SomeProtocol.doSomething() in conformance AnotherSomeStruct
//// Isolation: unspecified
//sil private [transparent] [thunk] @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.AnotherSomeStruct : main.SomeProtocol in main : $@convention(witness_method: SomeProtocol) (@in_guaranteed AnotherSomeStruct) -> Int {
//// %0                                             // user: %1
//bb0(%0 : $*AnotherSomeStruct):
//  %1 = load %0                                    // user: %3
//  // function_ref AnotherSomeStruct.doSomething()
//  %2 = function_ref @main.AnotherSomeStruct.doSomething() -> Swift.Int : $@convention(method) (AnotherSomeStruct) -> Int // user: %3
//  %3 = apply %2(%1) : $@convention(method) (AnotherSomeStruct) -> Int // user: %4
//  return %3                                       // id: %4
//} // end sil function 'protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.AnotherSomeStruct : main.SomeProtocol in main'
//
//// static Int.> infix(_:_:)
//// Isolation: unspecified
//sil public_external [transparent] @static Swift.Int.> infix(Swift.Int, Swift.Int) -> Swift.Bool : $@convention(method) (Int, Int, @thin Int.Type) -> Bool {
//// %0                                             // user: %4
//// %1                                             // user: %3
//bb0(%0 : $Int, %1 : $Int, %2 : $@thin Int.Type):
//  %3 = struct_extract %1, #Int._value             // user: %5
//  %4 = struct_extract %0, #Int._value             // user: %5
//  %5 = builtin "cmp_slt_Int64"(%3, %4) : $Builtin.Int1 // user: %6
//  %6 = struct $Bool (%5)                          // user: %7
//  return %6                                       // id: %7
//} // end sil function 'static Swift.Int.> infix(Swift.Int, Swift.Int) -> Swift.Bool'
//
//sil_witness_table hidden SomeStruct: SomeProtocol module main {
//  method #SomeProtocol.doSomething: <Self where Self : SomeProtocol> (Self) -> () -> Int : @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.SomeStruct : main.SomeProtocol in main    // protocol witness for SomeProtocol.doSomething() in conformance SomeStruct
//}
//
//sil_witness_table hidden AnotherSomeStruct: SomeProtocol module main {
//  method #SomeProtocol.doSomething: <Self where Self : SomeProtocol> (Self) -> () -> Int : @protocol witness for main.SomeProtocol.doSomething() -> Swift.Int in conformance main.AnotherSomeStruct : main.SomeProtocol in main    // protocol witness for SomeProtocol.doSomething() in conformance AnotherSomeStruct
//}
