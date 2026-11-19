# r3 encoding revision

## r3: spell both terminal branch aliases

The actual r2 API28 union assembled successfully and resolved all actual SDK/host members, but strict readback rejected five new MediaStatusManager methods. Each used one terminal return label for both conditional and normal goto branches. Baksmali emits distinct condition/goto aliases at that same instruction address; the unchanged strict comparator retains both aliases.

r3 changes only those five normal goto label references and adds their corresponding aliases immediately beside the existing terminal return labels. Every instruction, register, try boundary, conditional target and actual instruction address stays the same. All 50 Java files and the other two host files are byte-identical to accepted r2. The original strict comparator is unchanged. The new assembled union must additionally be byte-identical to the r2 union DEX, providing actual encoding evidence in addition to the reversible source-label transform.

The r2 generation and failed strict validation remain untouched. Source acceptance applies only after independent r3 increment review; root owns production integration.
