import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.*;
import com.android.tools.smali.dexlib2.*;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedTryBlock;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.dexlib2.iface.reference.*;

/** Static inspection of the actual assembled DEX; never loads application classes. */
public final class HostHandlerAudit {
  public static void main(String[] args) throws Exception {
    DexBackedDexFile dex=new DexBackedDexFile(new Opcodes(28,-1),Files.readAllBytes(Paths.get(args[0])),0);
    int diagnostic=0,registration=0;
    for(Object rawClass:dex.classSection) {
      ClassDef c=(ClassDef)rawClass;
      if(!c.getType().endsWith("/MediaStatusManager$2;")&&!c.getType().endsWith("/MediaStatusManager$5;"))continue;
      for(Iterable group:new Iterable[]{c.getDirectMethods(),c.getVirtualMethods()})for(Object rawMethod:group) {
        Method m=(Method)rawMethod;
        MethodImplementation impl=m.getImplementation();if(impl==null)continue;
        int address=0;
        for(Object rawInstruction:impl.getInstructions()) {
          Instruction ins=(Instruction)rawInstruction;
          if(ins instanceof ReferenceInstruction) {
            Reference reference=((ReferenceInstruction)ins).getReference();
            if(reference instanceof MethodReference) {
              MethodReference method=(MethodReference)reference;
              boolean hook=method.getDefiningClass().endsWith("/RouteChainDiagnostics;")&&method.getName().equals("registration")
                ||method.getDefiningClass().endsWith("/SourceRuntime;")&&method.getName().equals("observeOemPlaying");
              boolean original=method.getName().equals("of_registerAudioSourceCCIIListener");
              if(hook||original) {
                List<String> types=new ArrayList<String>();
                List<Integer> handlers=new ArrayList<Integer>();
                for(Object rawTry:impl.getTryBlocks()) {
                  DexBackedTryBlock t=(DexBackedTryBlock)rawTry;
                  if(address>=t.getStartCodeAddress()&&address<t.getStartCodeAddress()+t.getCodeUnitCount())
                    for(Object rawHandler:t.getExceptionHandlers()){ExceptionHandler h=(ExceptionHandler)rawHandler;types.add(h.getExceptionType());handlers.add(h.getHandlerCodeAddress());}
                }
                String wanted=hook?"Ljava/lang/Throwable;":"Landroid/os/RemoteException;";
                if(types.isEmpty()||!wanted.equals(types.get(0)))throw new AssertionError(c.getType()+m.getName()+"@"+address+" priority "+types);
                for(Integer handler:handlers) {
                  int a=0;boolean valid=false;
                  for(Object raw:impl.getInstructions()){Instruction i=(Instruction)raw;if(a==handler){valid="move-exception".equals(i.getOpcode().name);break;}a+=i.getCodeUnits();}
                  if(!valid)throw new AssertionError("Handler does not start with move-exception");
                }
                System.out.println(c.getType()+"->"+m.getName()+" address="+address+" registers="+impl.getRegisterCount()+" invoke="+method.getDefiningClass()+"->"+method.getName()+method.getParameterTypes()+method.getReturnType()+" handlers="+types+" targets="+handlers);
                if(hook)diagnostic++;else registration++;
              }
            }
          }
          address+=ins.getCodeUnits();
        }
      }
    }
    if(diagnostic!=5||registration!=1)throw new AssertionError("Hook count "+diagnostic+" original "+registration);
    System.out.println("PASS diagnostic=5 original_registration=1 all_first_handlers_and_move_exception_valid=true");
  }
}
