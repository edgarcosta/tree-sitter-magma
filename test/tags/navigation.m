function Sum(values)
//       ^ definition.function
    function Identity(x)
//           ^ definition.function
        return x;
    end function;
    return Identity(&+values);
//         ^ reference.call
end function;

procedure Bump(~value)
//        ^ definition.function
    value +:= 1;
end procedure;

intrinsic Twice(x::RngIntElt) -> RngIntElt
//        ^ definition.function
{Return twice the input.}
    return 2*x;
end intrinsic;

intrinsic Twice(x::FldRatElt) -> FldRatElt
//        ^ definition.function
{The rational overload.};
    return 2*x;
end intrinsic;

intrinsic Reset(~x::RngIntElt)
//        ^ definition.function
{Reset the input.}
    x := 0;
end intrinsic;

closure := function(x)
// <- definition.function
    return Twice(x);
//         ^ reference.call
end function;

change := procedure(~x)
// <- definition.function
    Bump(~x);
//  ^ reference.call
end procedure;

square := func<x | x^2>;
// <- definition.function
scaled := func<x : Scale := 2 | Scale*x>;
// <- definition.function
update := proc<~x | Bump(~x)>;
// <- definition.function
//                  ^ reference.call

declare type Widget: Parent;
//           ^ definition.type
declare type GrpPSL2[GrpPSL2Elt]: Parent;
//           ^ definition.type
declare attributes Widget: value, action;
//                         ^ definition.field
//                                ^ definition.field
format := recformat<value: RngIntElt, action>;
//                  ^ definition.field
//                                    ^ definition.field

answer := Sum([1, 2]);
//        ^ reference.call
answer := square(answer);
//        ^ reference.call
item`action(answer);
//   ^ reference.call
item`child`action(answer);
//         ^ reference.call
Factory()(answer);
// <- reference.call

// These have no definitions or named call references of their own.
forward Pending;
import "other.m": Imported;
ordinary := 1;
alias := Sum;
record := rec<format | value := 1>;
mapping := map<domain -> codomain | x :-> x>;
left, right := /* before */ func<x | x>, 1;
single := /* before */ func<x | x> /* trailing */, 1;
handlers[1](answer);

/* leading */ commented_func /* before */ := /* after */ func<x | x> /* trailing */;
//            ^ definition.function
commented_proc := /* first */ /* second */ proc<~x | x := 1>;
// <- definition.function
commented_function /* before */ := function(x) return x; end function;
// <- definition.function
commented_procedure := /* after */ procedure(~x) x := 1; end procedure;
// <- definition.function
commented_left, commented_right := /* before */ function(x) return x; end function, 1;
wrapped := /* before */ (func<x | x>);
(square)(answer);

item /* receiver */`/* selected */invoke /* arguments */(1);
//                                ^ reference.call
item`/* first */child`/* middle */make(1)`/* final */finish(2);
//                                ^ reference.call
//                                                   ^ reference.call
item`/* selected */field;
(item`/* selected */hidden)(1);

continued := fu\
 nc<x | x>;
continued_action := pr\
 oc<~x | x>;
fake := func\
 tional<x | x>;
function fo\
o()
    return 1;
end function;
fo\
o();
foo();
// <- reference.call
commented := func /* parameter */ <x | x>;
// <- definition.function
