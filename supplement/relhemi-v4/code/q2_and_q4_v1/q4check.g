Read("q4mat2.g"); K := NullspaceIntMat(A); G := K*TransposedMat(K);
Print("q=4 N=2: rank ", Length(K), "  Gram entries not divisible by 5: ", Number(Flat(G), x -> x mod 5 <> 0),
      "  by 3: ", Number(Flat(G), x -> x mod 3 <> 0), "  norms mod 5: ", Set(List(K, v -> (v*v) mod 5)), "\n");
QUIT;
