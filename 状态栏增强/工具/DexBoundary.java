import java.io.*;
import com.android.tools.smali.dexlib2.*;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
public class DexBoundary {
  public static void main(String[] args) throws Exception {
    var z = DexFileFactory.loadDexContainer(new File(args[0]), new Opcodes(28,-1));
    for (Object n : z.getDexEntryNames()) {
      var d = z.getEntry((String)n).getDexFile();
      System.out.println(n+" classes="+d.classSection.size()+" strings="+d.stringSection.size()+" methods="+d.methodSection.size()+" fields="+d.fieldSection.size());
      for(Object raw : d.classSection) {
        ClassDef c=(ClassDef)raw;
        if(!c.getType().equals("Lcom/hozon/screensaver/ui/screen/widget/SuperPAGImageView;")) continue;
        for(Object rm:c.getVirtualMethods()) {
          Method m=(Method)rm;
          if(!m.getName().equals("setComposition") || m.getParameters().size()!=2) continue;
          int offset=0;
          for(Object ri:m.getImplementation().getInstructions()) {
            Instruction i=(Instruction)ri;
            String ref = i instanceof ReferenceInstruction ? ((ReferenceInstruction)i).getReference().toString() : "";
            System.out.println(Integer.toHexString(offset)+" "+i.getOpcode()+" "+ref);
            offset+=i.getCodeUnits();
          }
        }
      }
    }
  }
}
