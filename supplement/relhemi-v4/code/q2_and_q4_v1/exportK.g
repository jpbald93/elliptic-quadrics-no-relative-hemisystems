for M in [3,4] do
  Read(Concatenation("mat", String(M), ".g"));
  K := NullspaceIntMat(A);
  PrintTo(Concatenation("K", String(M), ".txt"), K);
od;
QUIT;
