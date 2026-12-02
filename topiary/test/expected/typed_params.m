intrinsic Foo(x::RngIntElt, y::SeqEnum) -> SeqEnum
{Return a copy of y.}
    return [y[i] : i in [1..#y]];
end intrinsic;

intrinsic Bar(~S::SetIndx, k::RngIntElt)
{Include k in S.}
    Include(~S, k);
end intrinsic;
