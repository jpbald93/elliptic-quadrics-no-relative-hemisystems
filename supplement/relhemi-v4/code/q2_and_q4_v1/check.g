for M in [2,3,4,5] do
  Read(Concatenation("mat", String(M), ".g"));
  K := NullspaceIntMat(A);              # saturated integer kernel (rows = basis vectors)
  G := K * TransposedMat(K);            # Gram matrix
  bad := Number(Flat(G), x -> x mod 3 <> 0);
  Print("M=", M, "  rank of integer kernel = ", Length(K), "  Gram entries not divisible by 3: ", bad,
        "   norms mod 3 of basis: ", Set(List(K, v -> (v*v) mod 3)), "\n");
od;
QUIT;
