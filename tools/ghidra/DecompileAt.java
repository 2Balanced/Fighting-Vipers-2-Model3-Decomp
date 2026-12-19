// Decompile the functions at the given addresses (creating them if needed)
// and write the C to a file. Args: <out.txt> <addr> [<addr> ...]
//@category FV2
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;

public class DecompileAt extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        FunctionManager fm = currentProgram.getFunctionManager();
        StringBuilder sb = new StringBuilder();
        sb.append("// program ").append(currentProgram.getName())
          .append(" language ").append(currentProgram.getLanguageID())
          .append(" functions after auto-analysis: ").append(fm.getFunctionCount()).append("\n");
        DecompInterface ifc = new DecompInterface();
        ifc.openProgram(currentProgram);
        for (int i = 1; i < args.length; i++) {
            Address a = toAddr(args[i]);
            Function f = fm.getFunctionAt(a);
            if (f == null) {
                disassemble(a);
                f = createFunction(a, null);
            }
            if (f == null) {
                sb.append("// no function at ").append(args[i]).append("\n");
                continue;
            }
            DecompileResults r = ifc.decompileFunction(f, 120, monitor);
            sb.append("\n// ===== ").append(f.getName()).append(" @ ").append(a).append("\n");
            sb.append(r.decompileCompleted() ? r.getDecompiledFunction().getC() : "// failed: " + r.getErrorMessage());
        }
        ifc.dispose();
        java.nio.file.Files.writeString(java.nio.file.Path.of(args[0]), sb.toString());
    }
}
