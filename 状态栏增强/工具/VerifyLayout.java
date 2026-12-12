import java.io.File;
import java.io.StringWriter;
import java.util.*;
import java.util.regex.*;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.baksmali.Adaptors.ClassDefinition;
import com.android.tools.smali.baksmali.formatter.BaksmaliWriter;
import brut.androlib.src.SmaliBuilder;
import com.android.tools.smali.dexlib2.*;
import com.android.tools.smali.dexlib2.base.BaseTryBlock;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.dexlib2.iface.reference.MethodReference;
import com.android.tools.smali.dexlib2.iface.reference.FieldReference;
import com.android.tools.smali.dexlib2.iface.reference.TypeReference;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;

/** Assemble only the changed host/callback and generated helper; no APK or device operations. */
public final class VerifyLayout {
    private static final String HELPER = "Lcom/hozonauto/systemui/sr/SrStatusBarViews;";
    private static final String HOST = "Lcom/hozonauto/systemui/statusbar/car/StatusBarWindowView;";
    private static final String CALLBACK = "Lc/g/d/x0/s/v1;";
    private static final String LOGGER = "Lcom/hozonauto/systemui/sr/SrStatusBarLog;";
    private static final String CONTROL_BINDER = "Lcom/hozonauto/systemui/service/SystemUILibService$a;";
    private static final String CONTROL_PARENT = "Lc/g/e/a;";
    private static final String SERVICE = "Lcom/hozonauto/systemui/service/SystemUILibService;";
    private static final String CONTROLLER = "Lcom/hozonauto/systemui/statusbar/policy/SystemUILibControllerImpl;";
    private static final String APPLICATION = "Lc/f/a/c/a;";
    private static final String ACC = "Lcom/hozonauto/systemui/statusbar/AccView;";
    private static final String CLOCK = "Lcom/hozonauto/systemui/statusbar/Clock;";
    private static final String PLAYBAR = "Lcom/hozonauto/systemui/statusbar/policy/PlayBarShowControllerImpl;";
    private static final String OWNER = "Lcom/hozonauto/systemui/sr/SrStatusBarViews$ObservedContainer;";
    private static final String SPEED = "Lcom/hozonauto/systemui/sr/SrSpeedLimitView;";
    private static final String ACC_DRAW = "drawAccText(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Paint;)V";

    private static List<Method> methods(ClassDef cls) {
        List<Method> result = new ArrayList<>();
        for (Object raw : cls.getDirectMethods()) result.add((Method) raw);
        for (Object raw : cls.getVirtualMethods()) result.add((Method) raw);
        return result;
    }

    private static Map<String, ClassDef> loadClasses(String path, Set<String> required) throws Exception {
        var container = DexFileFactory.loadDexContainer(new File(path), new Opcodes(28, -1));
        Map<String, ClassDef> result = new HashMap<>();
        for (Object entry : container.getDexEntryNames())
            for (Object raw : container.getEntry((String) entry).getDexFile().classSection) {
                ClassDef cls = (ClassDef) raw;
                if (required != null && !required.contains(cls.getType())
                        && !cls.getType().startsWith("Lcom/hozonauto/systemui/sr/")) continue;
                if (result.put(cls.getType(), cls) != null)
                    throw new IllegalStateException("duplicate final layout class: " + cls.getType());
            }
        return result;
    }

    private static String canonical(ClassDef cls) throws Exception {
        BaksmaliOptions options = new BaksmaliOptions();
        options.debugInfo = false;
        options.localsDirective = true;
        StringWriter buffer = new StringWriter();
        new ClassDefinition(options, cls).writeTo(new BaksmaliWriter(buffer));
        return buffer.toString().replace("\r\n", "\n");
    }

    private static Method method(ClassDef cls, String name) {
        Method result = null;
        for (Method candidate : methods(cls)) if (candidate.getName().equals(name)) {
            if (result != null) throw new IllegalStateException("ambiguous audit method " + name);
            result = candidate;
        }
        if (result == null || result.getImplementation() == null)
            throw new IllegalStateException("missing audit method " + name);
        return result;
    }

    private static int calls(Method method, String owner, String name) {
        int count = 0;
        for (Object raw : method.getImplementation().getInstructions()) {
            if (!(raw instanceof ReferenceInstruction)) continue;
            var ref = ((ReferenceInstruction) raw).getReference();
            if (ref instanceof MethodReference && ((MethodReference) ref).getDefiningClass().equals(owner)
                    && ((MethodReference) ref).getName().equals(name)) count++;
        }
        return count;
    }

    private static boolean catchAll(Method method) {
        for (Object rawTry : method.getImplementation().getTryBlocks())
            for (Object raw : ((BaseTryBlock) rawTry).getExceptionHandlers())
                if (((ExceptionHandler) raw).getExceptionType() == null) return true;
        return false;
    }

    private static String methodText(ClassDef cls, String name) throws Exception {
        String text = canonical(cls);
        int start = -1;
        for (String line : text.split("\n")) {
            if (!line.startsWith(".method ") || !line.contains(" " + name + "(")) continue;
            if (start >= 0) throw new IllegalStateException("ambiguous method text " + name);
            start = text.indexOf(line + "\n");
        }
        if (start < 0) throw new IllegalStateException("missing method text " + name);
        return text.substring(start, text.indexOf(".end method", start));
    }

    // Java 8 private outer accessors are generated, so bind each exact two-instruction forwarding body.
    private static String forwardingName(ClassDef cls, String target) {
        String name = null;
        for (Method candidate : methods(cls)) {
            if (candidate.getImplementation() == null || calls(candidate, HELPER, target) != 1) continue;
            int count = 0;
            for (Object instruction : candidate.getImplementation().getInstructions()) count++;
            if (count != 2 || !candidate.getReturnType().equals("V")
                    || candidate.getParameterTypes().size() != 1
                    || !candidate.getParameterTypes().get(0).equals(OWNER) || name != null)
                throw new IllegalStateException("ambiguous outer forwarding bridge " + target);
            name = candidate.getName();
        }
        if (name == null) throw new IllegalStateException("missing outer forwarding bridge " + target);
        return name;
    }

    // For the inserted primary prefix only: branch byte offsets change, but label topology must not.
    private static String labelNormalised(String text) {
        Map<String, String> labels = new LinkedHashMap<>();
        Pattern label = Pattern.compile(":[a-zA-Z_]+_[0-9a-f]+");
        StringBuilder result = new StringBuilder();
        for (String line : text.split("\n")) {
            if (line.trim().isEmpty()) continue;
            if (line.startsWith(".method ")) labels.clear();
            if (!line.trim().startsWith("const-string")) {
                Matcher matcher = label.matcher(line);
                StringBuffer replaced = new StringBuffer();
                while (matcher.find()) {
                    String token = matcher.group();
                    if (!labels.containsKey(token)) labels.put(token, ":label_" + labels.size());
                    matcher.appendReplacement(replaced, Matcher.quoteReplacement(labels.get(token)));
                }
                matcher.appendTail(replaced);
                line = replaced.toString();
            }
            result.append(line).append('\n');
        }
        return result.toString();
    }

    private static void verifyClockPrimary(Map<String, ClassDef> classes, Map<String, ClassDef> oem) throws Exception {
        String clock = canonical(classes.get(CLOCK));
        int start = clock.indexOf(".method public setVisibility(I)V\n");
        int end = clock.indexOf(".end method", start) + ".end method".length();
        if (start < 0 || end < start || !(clock.substring(0, start) + clock.substring(end)).trim()
                .equals(canonical(oem.get(CLOCK)).trim()))
            throw new IllegalStateException("Clock OEM remainder differs beyond added setter");
        Method setter = method(classes.get(CLOCK), "setVisibility");
        int instructions = 0, superclassSetter = 0;
        for (Object raw : setter.getImplementation().getInstructions()) {
            instructions++;
            if (raw instanceof ReferenceInstruction && ((ReferenceInstruction) raw).getReference() instanceof MethodReference) {
                MethodReference ref = (MethodReference) ((ReferenceInstruction) raw).getReference();
                if (((Instruction) raw).getOpcode().name.equals("invoke-super")
                        && ref.getDefiningClass().equals("Landroid/widget/TextClock;")
                        && ref.getName().equals("setVisibility")) superclassSetter++;
            }
        }
        if (instructions != 4 || superclassSetter != 1 || calls(setter, HELPER, "resolveOemClockVisibility") != 1)
            throw new IllegalStateException("Clock setter is not the unique resolver/super bridge");
        String primary = canonical(classes.get(PLAYBAR));
        int methodStart = primary.indexOf(".method private isMediaCarShow()Z");
        int prefixStart = primary.indexOf("    iget-object v0, p0, " + PLAYBAR + "->mContext:", methodStart);
        Matcher jump = Pattern.compile("if-ne v0, v1, (:[a-z0-9_]+)").matcher(primary);
        jump.region(prefixStart, primary.indexOf(".end method", methodStart));
        if (!jump.find()) throw new IllegalStateException("primary landscape prefix missing");
        String marker = "\n    " + jump.group(1) + "\n";
        int prefixEnd = primary.indexOf(marker, jump.end());
        if (prefixEnd < 0 || !labelNormalised(primary.substring(0, prefixStart)
                + primary.substring(prefixEnd + marker.length())).equals(labelNormalised(canonical(oem.get(PLAYBAR)))))
            throw new IllegalStateException("primary OEM remainder/portrait path changed");
        String prefix = primary.substring(prefixStart, prefixEnd);
        if (!prefix.contains("Configuration;->orientation:I") || !prefix.contains("const/4 v1, 0x2")
                || !prefix.contains("->primaryShowing:I") || !prefix.contains("const/4 v2, 0x1")
                || !prefix.contains("if-ne v0, v2,") || !prefix.contains("return v1"))
            throw new IllegalStateException("primary landscape/true-only-one contract changed");
        ClassDef helper = classes.get(HELPER), owner = classes.get(OWNER);
        Method legacy = method(helper, "setAdasClockVisibility"), resolver = method(helper, "resolveOemClockVisibility");
        if (calls(legacy, HELPER, "clockOwner") != 1 || calls(legacy, "Landroid/view/View;", "getRootView") != 0
                || calls(legacy, OWNER, "recordClockRequest") != 1 || calls(legacy, OWNER, "writeClock") != 1
                || calls(resolver, HELPER, "clockOwner") != 1 || calls(resolver, OWNER, "recordClockRequest") != 1
                || calls(resolver, OWNER, "wantsClockHidden") != 1)
            throw new IllegalStateException("clock source/weak ownership wiring changed");
        String owned = canonical(owner), helperText = canonical(helper);
        for (String field : Arrays.asList("latestNormalClockVisibility:I", "latestLegacyClockVisibility:I",
                "latestOemClockVisibility:I", "latestOemWasLegacy:Z", "clockRequestSequence:J",
                "normalClockSequence:J", "legacyClockSequence:J", "clockPolicyActive:Z",
                "clockHiddenByEnhancement:Z", "clockInternalWrite:Z"))
            if (!owned.contains(field)) throw new IllegalStateException("missing clock state " + field);
        if (owned.contains("clockVisibility:I") || !helperText.contains("Ljava/util/WeakHashMap;")
                || !helperText.contains("Ljava/lang/ref/WeakReference;"))
            throw new IllegalStateException("stale snapshot/strong clock ownership");
        Method write = method(owner, "writeClock"), release = method(owner, "releaseClock");
        Method exit = method(owner, "exitClockPolicy"), detach = method(owner, "onDetachedFromWindow");
        String register = forwardingName(helper, "registerClock"), unregister = forwardingName(helper, "unregisterClock");
        if (!catchAll(write) || !catchAll(exit) || calls(write, "Landroid/view/View;", "setVisibility") != 1
                || calls(release, OWNER, "writeClock") != 1 || calls(exit, HELPER, unregister) != 2
                || calls(detach, HELPER, unregister) != 0 || calls(detach, OWNER, "exitClockPolicy") != 0
                || calls(detach, OWNER, "releaseClock") != 2
                || calls(method(owner, "disable"), OWNER, "exitClockPolicy") != 2
                || calls(method(owner, "rollback"), OWNER, "exitClockPolicy") != 2
                || calls(method(owner, "refresh"), OWNER, "updateClockPolicy") != 1
                || calls(method(owner, "install"), HELPER, register) != 1)
            throw new IllegalStateException("clock guard/release/lifecycle static contract changed");
        String resolverText = methodText(helper, "resolveOemClockVisibility");
        String releaseText = methodText(owner, "releaseClock"), exitText = methodText(owner, "exitClockPolicy");
        String acquireText = methodText(owner, "updateClockPolicy"), installText = methodText(owner, "install");
        if (!resolverText.contains("if-nez p1,") || !resolverText.contains("return p1")
                || !resolverText.contains("0x4") || !resolverText.contains("clockInternalWrite:Z")
                || !releaseText.contains("->latestNormalClockVisibility:I")
                || releaseText.contains("->latestOemClockVisibility:I")
                || !exitText.contains("->latestOemClockVisibility:I")
                || exitText.contains("->latestNormalClockVisibility:I")
                || !acquireText.contains("->getVisibility()I") || !acquireText.contains("if-nez v0,")
                || installText.indexOf("->" + register + "(") > installText.indexOf("->removeView("))
            throw new IllegalStateException("clock composition/latest-source/install-order contract changed");
        String requestText = methodText(owner, "recordClockRequest"), wantsText = methodText(owner, "wantsClockHidden");
        for (String field : Arrays.asList("latestNormalClockVisibility:I", "latestLegacyClockVisibility:I",
                "latestOemClockVisibility:I", "latestOemWasLegacy:Z", "clockRequestSequence:J",
                "normalClockSequence:J", "legacyClockSequence:J"))
            if (!requestText.contains("->" + field)) throw new IllegalStateException("untracked OEM clock source " + field);
        if (!wantsText.contains("Configuration;->orientation:I") || !wantsText.contains("->isAttachedToWindow()Z")
                || !wantsText.contains("->clockPolicyActive:Z") || !wantsText.contains("->ready:Z")
                || !wantsText.contains("->failed:Z") || !wantsText.contains("->adasNeeded()Z"))
            throw new IllegalStateException("clock hiding ownership predicate changed");
        System.out.println("CLOCK_PRIMARY_STATIC_OK setter=1 legacy=10 oemRemainders=identical sourceOrder=tracked weakOwner=true internalFinally=true gonePreserved=true permanentLatestAny=true runtimeUntested=true");
    }

    private static void verifyExtended(Map<String, ClassDef> classes) throws Exception {
        ClassDef helper = classes.get(HELPER), owner = classes.get(OWNER), speed = classes.get(SPEED);
        if (speed == null || calls(method(classes.get(CALLBACK), "run"), HELPER, "applyExtendedSnapshot") != 1
                || calls(method(classes.get(HOST), "applySkin"), HELPER, "onSkinApplied") != 1)
            throw new IllegalStateException("extended snapshot/skin seam changed");
        Method apply = method(helper, "applyExtendedSnapshot"), snapshot = method(speed, "applySnapshot");
        String packet = methodText(helper, "applyExtendedSnapshot");
        String state = methodText(speed, "applySnapshot");
        for (String marker : Arrays.asList("type_speedlimit", "type_accarrow", "accarrow_up", "accarrow_down", "extended.reject"))
            if (!packet.contains(marker)) throw new IllegalStateException("missing packet contract " + marker);
        if (calls(apply, SPEED, "applySnapshot") != 1 || calls(snapshot, "Ljava/lang/String;", "matches") != 1
                || !state.contains("sl1;c=[01u];e=[01u]") || !state.contains("->limitSpeed:I")
                || !state.contains("->camera:I") || !state.contains("->exceed:I")
                || !state.contains("->requestedVisible:Z"))
            throw new IllegalStateException("atomic/strict speed snapshot contract changed");
        Method animation = method(speed, "syncAnimation"), reload = method(speed, "reload");
        if (calls(animation, "Landroid/graphics/drawable/AnimationDrawable;", "start") != 1
                || calls(animation, "Landroid/graphics/drawable/AnimationDrawable;", "stop") != 1
                || calls(reload, "Landroid/graphics/drawable/AnimationDrawable;", "getNumberOfFrames") != 1
                || calls(reload, "Landroid/graphics/drawable/AnimationDrawable;", "getDuration") != 1
                || calls(method(speed, "onDetachedFromWindow"), SPEED, "stopAnimation") != 1
                || calls(method(owner, "disable"), SPEED, "stopAnimation") != 1
                || calls(method(owner, "rollback"), SPEED, "stopAnimation") != 1
                || calls(method(owner, "onDetachedFromWindow"), SPEED, "stopAnimation") != 1
                || calls(method(owner, "onConfigurationChanged"), OWNER, "reloadVisuals") != 1)
            throw new IllegalStateException("animation/configuration/exit lifecycle contract changed");
        String skin = methodText(owner, "reloadVisuals"), visuals = methodText(owner, "applyOwnedVisuals");
        if (!skin.contains("shouldLoadNightMode") || !skin.contains("->createConfigurationContext(")
                || !skin.contains("sr131_function_color_warning_default")
                || !visuals.contains("sr131_function_color_link_default") || !visuals.contains("nnp_off")
                || !visuals.contains("_comfort_night") || !methodText(owner, "onOemApplied").contains("getStatus"))
            throw new IllegalStateException("owned OEM state/skin source contract changed");
        if (canonical(speed).contains("Landroid/os/Handler;") || canonical(speed).contains("Ljava/util/Timer;"))
            throw new IllegalStateException("new slot invented timer/TTL");
        Method projection = method(speed, "projectVisibility");
        String speedProjection = methodText(speed, "projectVisibility");
        String arrowProjection = methodText(owner, "projectExtendedVisibility");
        String configuration = methodText(owner, "onConfigurationChanged");
        if (calls(snapshot, SPEED, "projectVisibility") != 1
                || calls(projection, SPEED, "isLandscape") != 1
                || calls(animation, SPEED, "isLandscape") != 1
                || calls(reload, SPEED, "projectVisibility") != 1
                || !methodText(speed, "isLandscape").contains("->orientation:I")
                || !speedProjection.contains("->requestedVisible:Z") || !speedProjection.contains("->limitSpeed:I")
                || calls(method(owner, "projectExtendedVisibility"), SPEED, "projectVisibility") != 1
                || !arrowProjection.contains("->orientation:I") || !arrowProjection.contains("->arrowRequestedVisible:Z")
                || !arrowProjection.contains("->arrowStatus:Ljava/lang/String;")
                || !packet.contains("->arrowRequestedVisible:Z")
                || calls(method(owner, "reloadVisuals"), OWNER, "projectExtendedVisibility") != 1)
            throw new IllegalStateException("extended landscape projection/cache contract changed");
        for (Method audit : Arrays.asList(projection, method(owner, "projectExtendedVisibility")))
            for (Object raw : audit.getImplementation().getInstructions()) {
                Instruction instruction = (Instruction) raw;
                if (instruction.getOpcode().name.startsWith("iput"))
                    throw new IllegalStateException("display projection must not overwrite snapshot fields");
            }
        int projectAt = configuration.indexOf("->projectExtendedVisibility()V");
        int configureAt = configuration.indexOf("->configureSlots()V");
        int reloadAt = configuration.indexOf("->reloadVisuals()V");
        int refreshAt = configuration.indexOf("->refresh()V");
        if (projectAt < 0 || configureAt <= projectAt || reloadAt <= configureAt || refreshAt <= reloadAt)
            throw new IllegalStateException("configuration must project/stop before layout and clock refresh");
        System.out.println("EXTENDED_ORIENTATION_STATIC_OK landscapeOnly=true requests=retained portrait=GONE animation=sameGate config=project-before-refresh runtimeUntested=true");
        System.out.println("EXTENDED_SNAPSHOT_STATIC_OK strictSl1=true unknown=distinct sameRunnable=1 arrow=real-event skin=owned animation=47x33 lifecycle=guarded runtimeUntested=true");
    }

    private static void compareOrientation(String beforeDex, String afterDex) throws Exception {
        Map<String, ClassDef> before = loadClasses(beforeDex, null), after = loadClasses(afterDex, null);
        if (before.size() != 13 || !before.keySet().equals(after.keySet()))
            throw new IllegalStateException("orientation class set changed");
        Map<String, Set<String>> allowed = new HashMap<>();
        allowed.put(HELPER, new HashSet<>(Arrays.asList("applyExtendedSnapshot")));
        allowed.put(OWNER, new HashSet<>(Arrays.asList("reloadVisuals", "onConfigurationChanged", "projectExtendedVisibility")));
        allowed.put(SPEED, new HashSet<>(Arrays.asList("<init>", "applySnapshot", "reload", "syncAnimation", "isLandscape", "projectVisibility")));
        int unchangedClasses = 0, unchangedMethods = 0;
        for (String type : before.keySet()) {
            ClassDef oldClass = before.get(type), newClass = after.get(type);
            if (!allowed.containsKey(type)) {
                if (!canonical(oldClass).equals(canonical(newClass)))
                    throw new IllegalStateException("unrelated class changed: " + type);
                unchangedClasses++;
                continue;
            }
            Set<String> oldNames = new TreeSet<>(), newNames = new TreeSet<>();
            for (Method audit : methods(oldClass)) {
                oldNames.add(audit.getName());
                if (!allowed.get(type).contains(audit.getName())) {
                    if (!methodText(oldClass, audit.getName()).equals(methodText(newClass, audit.getName())))
                        throw new IllegalStateException("unrelated method changed: " + type + audit.getName());
                    unchangedMethods++;
                }
            }
            for (Method audit : methods(newClass)) newNames.add(audit.getName());
            if (!newNames.containsAll(oldNames)) throw new IllegalStateException("old method removed");
            newNames.removeAll(oldNames);
            Set<String> expectedAdded = type.equals(OWNER) ? new TreeSet<>(Arrays.asList("projectExtendedVisibility"))
                    : type.equals(SPEED) ? new TreeSet<>(Arrays.asList("isLandscape", "projectVisibility")) : new TreeSet<>();
            if (!newNames.equals(expectedAdded)) throw new IllegalStateException("unexpected added method");
            List<String> oldFields = new ArrayList<>(), newFields = new ArrayList<>();
            for (String line : canonical(oldClass).split("\n")) if (line.startsWith(".field ")) oldFields.add(line);
            int addedField = 0;
            for (String line : canonical(newClass).split("\n")) if (line.startsWith(".field ")) {
                if (type.equals(OWNER) && line.endsWith(" arrowRequestedVisible:Z")) addedField++;
                else newFields.add(line);
            }
            if (!oldFields.equals(newFields) || addedField != (type.equals(OWNER) ? 1 : 0))
                throw new IllegalStateException("unexpected snapshot/ownership field change");
        }
        if (unchangedClasses != 10) throw new IllegalStateException("expected ten untouched classes");
        System.out.println("ORIENTATION_REMAINDER_MATCH_OK classes=13 untouchedClasses=10 unaffectedMethods=" + unchangedMethods
                + " hostPatches=unchanged clockPolicy=unchanged resources=not-recompiled");
    }

    /** Additive targets: the original eighteen-host checks remain unchanged below. */
    private static void verifyDisplayControl(Map<String, ClassDef> classes, String original) throws Exception {
        var base = loadClasses(original, new HashSet<>(Arrays.asList(CONTROL_BINDER, CONTROL_PARENT)));
        String legacyHook = "    invoke-static {p1, v4}, Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;->onLegacyDisplayRequest(Ljava/lang/Object;Z)V";
        String parentText = canonical(classes.get(CONTROL_PARENT));
        String serviceLoad = "    iget-object p1, p1, Lcom/hozonauto/systemui/service/SystemUILibService$a;->a:Lcom/hozonauto/systemui/service/SystemUILibService;";
        String controllerLoad = "    iget-object p1, p1, Lcom/hozonauto/systemui/service/SystemUILibService;->a:Lcom/hozonauto/systemui/statusbar/policy/SystemUILibControllerImpl;";
        String compact = parentText.replaceAll("\\s+", " ");
        if (calls(method(classes.get(CONTROL_PARENT), "onTransact"), "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;", "onLegacyDisplayRequest") != 1
                || !compact.contains((serviceLoad + " " + legacyHook + " nop " + controllerLoad).replaceAll("\\s+", " ").trim())
                || !labelNormalised(canonical(base.get(CONTROL_PARENT))).equals(labelNormalised(parentText.replace(legacyHook + "\n\n    nop\n", ""))))
            throw new IllegalStateException("original Binder parent differs beyond exact decoded-code6 bridge");
        if (calls(method(classes.get(SERVICE), "onCreate"), "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;", "onLegacyDisplayServiceCreated") != 1)
            throw new IllegalStateException("legacy service generation reset missing");
        if (!classes.containsKey("Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$LegacyDisplay;"))
            throw new IllegalStateException("legacy bridge closure missing");
        ClassDef child = classes.get(CONTROL_BINDER), parent = classes.get(CONTROL_PARENT);
        if (!CONTROL_PARENT.equals(child.getSuperclass()) || methods(child).size() != methods(base.get(CONTROL_BINDER)).size()+1)
            throw new IllegalStateException("control Binder class shape changed");
        String childText = canonical(child);
        String added = methodText(child, "onTransact") + ".end method";
        if (!childText.replace(added, "").replace("# virtual methods", "").trim().replaceAll("\\s+", " ").equals(
                canonical(base.get(CONTROL_BINDER)).trim().replaceAll("\\s+", " ")))
            throw new IllegalStateException("Binder child changed beyond dedicated onTransact");
        Method dispatch = method(child, "onTransact");
        List<String> ops = new ArrayList<>();
        for (Object raw : dispatch.getImplementation().getInstructions()) ops.add(((Instruction)raw).getOpcode().name);
        if (!ops.equals(Arrays.asList("const", "if-ne", "iget-object", "invoke-static", "const/4", "return", "invoke-super", "move-result", "return"))
                || calls(dispatch, CONTROL_PARENT, "onTransact") != 1
                || calls(dispatch, "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;", "onDisplayControlTransact") != 1
                || !added.contains("0x4d5701") || !added.contains("if-ne p1, v0,"))
            throw new IllegalStateException("dedicated code/old transactions super routing changed");
        if (calls(method(classes.get(SERVICE), "onDestroy"), "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;", "onDisplayControlServiceDestroyed") != 1)
            throw new IllegalStateException("control service death invalidation missing");
        for (String type : Arrays.asList("Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$DisplayControl;",
                "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$DisplayControl$Lease;",
                "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$DisplayControl$Ack;"))
            if (!classes.containsKey(type)) throw new IllegalStateException("control generated target missing: " + type);
        System.out.println("DISPLAY_CONTROL_TARGETS_OK binderChild=1 originalParent=exact-code6-hook-only serviceCreate=1 serviceDestroy=1 leaseClosure=present legacyClosure=present oldCodes=super");
    }

    private static void compareFinal(String preparedDex, String finalApk) throws Exception {
        Map<String, ClassDef> expected = loadClasses(preparedDex, null);
        if (expected.size() < 20 || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;")
                || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrVehicleAdasMapping;") || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrNamedTips;")
                || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrTsrSignView;")
                || !expected.containsKey("Lcom/hozonauto/systemui/SystemWarnTipsReceiver;")
                || !expected.containsKey("Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;") || !expected.containsKey(SPEED) || !expected.containsKey(HOST) || !expected.containsKey(CALLBACK)
                || !expected.containsKey(APPLICATION)
                || !expected.containsKey(ACC)
                || !expected.containsKey(CLOCK) || !expected.containsKey(PLAYBAR)
                || !expected.containsKey(LOGGER) || !expected.containsKey(SERVICE) || !expected.containsKey(CONTROLLER)
                || !expected.containsKey(CONTROL_BINDER) || !expected.containsKey(CONTROL_PARENT)
                || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$DisplayControl;")
                || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$LegacyDisplay;")
                || !expected.containsKey("Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer$DisplayControl$Lease;"))
            throw new IllegalStateException("unexpected prepared layout DEX");
        Map<String, ClassDef> actual = loadClasses(finalApk, expected.keySet());
        if (!actual.keySet().equals(expected.keySet()))
            throw new IllegalStateException("final layout class set differs from prepared source");
        for (String owner : new TreeSet<>(expected.keySet())) {
            if (!canonical(expected.get(owner)).equals(canonical(actual.get(owner))))
                throw new IllegalStateException("final layout instructions differ: " + owner);
            System.out.println("FINAL_LAYOUT_CLASS_MATCH " + owner);
        }
        System.out.println("FINAL_LAYOUT_MATCH_OK classes=18 source=prepared-local-dex target=final-signed-apk");
    }

    /** Compare only this diagnostic increment, never treating a local DEX as a final APK. */
    private static void compareAccObservation(String beforeDex, String afterDex) throws Exception {
        Map<String, ClassDef> before = loadClasses(beforeDex, null), after = loadClasses(afterDex, null);
        if (before.size() != 13 || !before.keySet().equals(after.keySet()))
            throw new IllegalStateException("ACC observation class set changed");
        Map<String, Set<String>> changed = new HashMap<>();
        changed.put(HELPER, new HashSet<>(Arrays.asList("drawAccText")));
        changed.put(OWNER, new HashSet<>(Arrays.asList("run")));
        changed.put(LOGGER, new HashSet<>(Arrays.asList("<clinit>")));
        Map<String, Set<String>> added = new HashMap<>();
        added.put(HELPER, new TreeSet<>(Arrays.asList("noteAccDraw")));
        added.put(OWNER, new TreeSet<>());
        added.put(LOGGER, new TreeSet<>(Arrays.asList("objectIdentity", "sampleAccDraw", "accDraw")));
        String oldBuild = null, newBuild = null;
        for (Object raw : before.get(LOGGER).getStaticFields()) {
            Field field = (Field) raw;
            if (field.getName().equals("BUILD")) oldBuild =
                    ((com.android.tools.smali.dexlib2.iface.value.StringEncodedValue) field.getInitialValue()).getValue();
        }
        for (Object raw : after.get(LOGGER).getStaticFields()) {
            Field field = (Field) raw;
            if (field.getName().equals("BUILD")) newBuild =
                    ((com.android.tools.smali.dexlib2.iface.value.StringEncodedValue) field.getInitialValue()).getValue();
        }
        if (oldBuild == null || newBuild == null) throw new IllegalStateException("missing diagnostic identity");
        int untouchedClasses = 0, untouchedMethods = 0;
        for (String type : before.keySet()) {
            ClassDef oldClass = before.get(type), newClass = after.get(type);
            if (!changed.containsKey(type)) {
                if (!canonical(oldClass).equals(canonical(newClass)))
                    throw new IllegalStateException("unrelated ACC observation class changed: " + type);
                untouchedClasses++;
                continue;
            }
            Set<String> oldNames = new TreeSet<>(), newNames = new TreeSet<>();
            for (Method audit : methods(oldClass)) {
                oldNames.add(audit.getName());
                if (changed.get(type).contains(audit.getName())) continue;
                String oldText = methodText(oldClass, audit.getName());
                if (type.equals(LOGGER) && audit.getName().equals("identity"))
                    oldText = oldText.replace("\"" + oldBuild + "\"", "\"" + newBuild + "\"");
                if (!oldText.equals(methodText(newClass, audit.getName())))
                    throw new IllegalStateException("unrelated ACC observation method changed: " + type + audit.getName());
                untouchedMethods++;
            }
            for (Method audit : methods(newClass)) newNames.add(audit.getName());
            if (!newNames.containsAll(oldNames)) throw new IllegalStateException("old ACC observation method removed");
            newNames.removeAll(oldNames);
            if (!newNames.equals(added.get(type))) throw new IllegalStateException("unexpected diagnostic method added");
            List<String> oldFields = new ArrayList<>(), newFields = new ArrayList<>();
            Set<String> extraFields = new TreeSet<>();
            for (String line : canonical(oldClass).split("\n")) if (line.startsWith(".field ")) {
                if (type.equals(LOGGER) && line.contains(" BUILD:")) line = line.replace(oldBuild, newBuild);
                oldFields.add(line);
            }
            for (String line : canonical(newClass).split("\n")) if (line.startsWith(".field ")) {
                if (type.equals(LOGGER) && line.contains(" ACC_DRAW_")) extraFields.add(line);
                else newFields.add(line);
            }
            if (!oldFields.equals(newFields) || extraFields.size() != (type.equals(LOGGER) ? 3 : 0))
                throw new IllegalStateException("unrelated diagnostic/ownership field changed");
        }
        if (untouchedClasses != 10) throw new IllegalStateException("expected ten untouched observation classes");
        System.out.println("ACC_OBSERVATION_REMAINDER_OK classes=13 untouchedClasses=10 unaffectedMethods="
                + untouchedMethods + " buildIdentity=source-marker-only hostPatches=unchanged resources=not-recompiled");
    }

    private static void verifyAccObservation(Map<String, ClassDef> classes) throws Exception {
        Method draw = method(classes.get(HELPER), "drawAccText");
        Method note = method(classes.get(HELPER), "noteAccDraw");
        Method capture = method(classes.get(LOGGER), "accDraw");
        String captureText = methodText(classes.get(LOGGER), "accDraw");
        String logger = canonical(classes.get(LOGGER));
        if (calls(draw, HELPER, "noteAccDraw") != 2 || calls(note, LOGGER, "accDraw") != 1
                || calls(capture, LOGGER, "sampleAccDraw") != 1
                || calls(method(classes.get(OWNER), "run"), LOGGER, "view") != 9
                || !methodText(classes.get(OWNER), "run").contains("\"frame.acc\"")
                || !methodText(classes.get(OWNER), "run").contains("\"frame.cc\"")
                || !catchAll(note) || !catchAll(capture)
                || !logger.contains("ACC_DRAW_SAMPLE_MS:J = 0x3e8L")
                || !logger.contains("ACC_DRAW_MAX_VIEWS:I = 0x10")
                || !logger.contains("ACC_DRAW_NEXT:Ljava/util/WeakHashMap;"))
            throw new IllegalStateException("ACC diagnostic sampling/wiring contract changed");
        Set<String> reads = new TreeSet<>(Arrays.asList("getTextSize", "getTextBounds", "getFontMetrics",
                "getTextAlign", "measureText"));
        Set<String> actualReads = new TreeSet<>();
        for (Object raw : capture.getImplementation().getInstructions()) {
            Instruction instruction = (Instruction) raw;
            if (instruction.getOpcode().name.startsWith("iput") || instruction.getOpcode().name.startsWith("sput"))
                throw new IllegalStateException("ACC capture must not write state fields");
            if (!(raw instanceof ReferenceInstruction)) continue;
            var ref = ((ReferenceInstruction) raw).getReference();
            if (!(ref instanceof MethodReference)) continue;
            MethodReference call = (MethodReference) ref;
            if (call.getDefiningClass().equals("Landroid/graphics/Paint;")) actualReads.add(call.getName());
            if (call.getDefiningClass().startsWith("Landroid/")
                    && (call.getName().startsWith("set") || call.getName().startsWith("draw")
                    || call.getName().equals("invalidate") || call.getName().equals("requestLayout")))
                throw new IllegalStateException("ACC capture mutates Android rendering state");
        }
        if (!actualReads.equals(reads) || calls(capture, "Landroid/graphics/Matrix;", "mapRect") != 1
                || captureText.indexOf("->sampleAccDraw(") >= captureText.indexOf("->getResources("))
            throw new IllegalStateException("ACC diagnostic geometry/read-only gate changed");
        for (String read : reads) if (calls(capture, "Landroid/graphics/Paint;", read) != 1)
            throw new IllegalStateException("unexpected ACC diagnostic Paint read count: " + read);
        Method sample = method(classes.get(LOGGER), "sampleAccDraw");
        if (calls(sample, "Ljava/util/WeakHashMap;", "remove") != 0
                || !methodText(classes.get(LOGGER), "sampleAccDraw").contains("\"acc.draw.capacity\""))
            throw new IllegalStateException("ACC sampling must skip capacity overflow without evicting live rate entries");
        System.out.println("ACC_DRAW_OBSERVATION_STATIC_OK branches=adapted,fallback paintReadBeforeRestore=true"
                + " sampleMs=1000 weakViewsMax=16 dedup=existing-event frame=acc,cc mutation=none runtimeUntested=true");
    }

    /** Decode one existing XML through apktool; never unpack an APK/DEX tree. */
    private static String musicXml(String apk, String entry, String framework) throws Exception {
        brut.androlib.Config config = new brut.androlib.Config();
        config.setFrameworkDirectory(framework);
        brut.androlib.meta.ApkInfo info = new brut.androlib.meta.ApkInfo();
        info.mApkFile = new brut.directory.ExtFile(apk);
        brut.androlib.res.data.ResTable table = new brut.androlib.res.data.ResTable(info, config);
        var packages = table.loadResPackagesFromApk(new File(apk), false);
        table.mMainPackage = brut.androlib.res.data.ResTable.selectPackageWithMostResSpecs(packages);
        if (table.mMainPackage.mId != 0x7f) throw new IllegalStateException("unexpected music resource package");
        for (var pkg : packages) table.registerPackage(pkg);
        var parser = new brut.androlib.res.decoder.AXmlResourceParser(table);
        var decoder = new brut.androlib.res.decoder.ResXmlPullStreamDecoder(
                parser, brut.androlib.res.ResourcesDecoder.newXmlSerializer());
        try (var zip = new java.util.zip.ZipFile(apk);
             var input = zip.getInputStream(Objects.requireNonNull(zip.getEntry(entry)));
             var output = new java.io.ByteArrayOutputStream()) {
            decoder.decode(input, output);
            return output.toString("UTF-8");
        } finally { info.mApkFile.close(); }
    }

    private static org.w3c.dom.Element musicElement(String text) throws Exception {
        var factory = javax.xml.parsers.DocumentBuilderFactory.newInstance();
        factory.setNamespaceAware(true);
        factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        return factory.newDocumentBuilder().parse(new org.xml.sax.InputSource(
                new java.io.StringReader(text))).getDocumentElement();
    }

    private static String musicElementKey(org.w3c.dom.Element element) {
        var attributes = new TreeMap<String, String>();
        var nodes = element.getAttributes();
        for (int i = 0; i < nodes.getLength(); i++) {
            var attr = nodes.item(i);
            if (!attr.getNodeName().startsWith("xmlns")) attributes.put(attr.getNodeName(), attr.getNodeValue());
        }
        StringBuilder result = new StringBuilder(element.getTagName()).append(attributes).append('[');
        for (var child = element.getFirstChild(); child != null; child = child.getNextSibling()) {
            if (child instanceof org.w3c.dom.Element) result.append(musicElementKey((org.w3c.dom.Element) child));
            else if (child.getNodeValue() != null && !child.getNodeValue().trim().isEmpty())
                throw new IllegalStateException("unexpected text in native music layout");
        }
        return result.append(']').toString();
    }

    /** The only XML delta is one native capsule in EP32's land-qualified system_icon. */
    private static void verifyMusicSource(String original, String preimage, String candidate, String framework) throws Exception {
        var before = musicElement(java.nio.file.Files.readString(java.nio.file.Path.of(preimage)));
        if (!musicElementKey(before).equals(musicElementKey(musicElement(musicXml(original, "res/cGS.xml", framework)))))
            throw new IllegalStateException("music XML preimage differs from bound OEM121");
        var after = musicElement(java.nio.file.Files.readString(java.nio.file.Path.of(candidate)));
        var capsules = after.getElementsByTagName("com.hozonauto.systemui.statusbar.media.MediaPlayBar");
        if (capsules.getLength() != 1) throw new IllegalStateException("native music capsule is missing or duplicated");
        var capsule = (org.w3c.dom.Element) capsules.item(0);
        if (capsule.getParentNode() != after) throw new IllegalStateException("music capsule must be a system_icon sibling");
        var expected = musicElement("<com.hozonauto.systemui.statusbar.media.MediaPlayBar "
                + "xmlns:android=\"http://schemas.android.com/apk/res/android\" android:id=\"@id/media_playbar\" "
                + "android:visibility=\"gone\" android:layout_width=\"wrap_content\" android:layout_height=\"wrap_content\" "
                + "android:layout_marginTop=\"@dimen/px_4\" android:layout_marginStart=\"@dimen/px_242\"/>");
        if (!musicElementKey(capsule).equals(musicElementKey(expected)))
            throw new IllegalStateException("native music node attributes differ from the reviewed 121 mapping");
        org.w3c.dom.Node previous = capsule.getPreviousSibling(), next = capsule.getNextSibling();
        while (previous != null && !(previous instanceof org.w3c.dom.Element)) previous = previous.getPreviousSibling();
        while (next != null && !(next instanceof org.w3c.dom.Element)) next = next.getNextSibling();
        if (previous == null || next == null || !previous.getNodeName().equals("com.hozonauto.systemui.statusbar.InCallView")
                || !next.getNodeName().equals("com.hozonauto.systemui.statusbar.AVASMediaView"))
            throw new IllegalStateException("music capsule changed native dynamic sibling ordering");
        after.removeChild(capsule);
        if (!musicElementKey(after).equals(musicElementKey(before)))
            throw new IllegalStateException("EP32 XML changed beyond the single capsule node");
        Set<String> owners = new HashSet<>(Arrays.asList(
                "Lcom/hozonauto/systemui/statusbar/media/MediaPlayBar;", PLAYBAR, PLAYBAR.substring(0, PLAYBAR.length()-1)+"$1;",
                "Lc/g/d/x0/l;", HOST));
        var nativeClasses = loadClasses(original, owners);
        if (!nativeClasses.keySet().equals(owners)) throw new IllegalStateException("native music ABI set changed");
        var media = nativeClasses.get("Lcom/hozonauto/systemui/statusbar/media/MediaPlayBar;");
        if (calls(method(media, "onPlayBarShowStatusChange"), "Lc/g/d/x0/l;", "d") != 1
                || calls(method(media, "onFinishInflate"), "Lcom/hozonauto/systemui/statusbar/policy/PlayBarShowController;", "getPlayBarShowStatus") != 1
                || calls(method(media, "f"), "Landroid/widget/FrameLayout;", "setVisibility") != 1)
            throw new IllegalStateException("native music callback/initial decision ABI changed");
        boolean nativeConstructor = false;
        for (Method method : methods(media)) if (method.getName().equals("<init>") && method.getParameterTypes().size() == 3)
            nativeConstructor = calls(method, "Lcom/hozonauto/systemui/Dependency;", "get") == 2
                    && calls(method, "Landroid/widget/FrameLayout;", "inflate") == 1;
        if (!nativeConstructor) throw new IllegalStateException("native music constructor/resource ABI changed");
        System.out.println("MUSIC_LAYOUT_SOURCE_OK addedNodes=1 qualifier=land nativeId=media_playbar default=GONE "
                + "marginStart=px_242 marginTop=px_4 otherNodes=identical nativeCallbacks=preserved classes=unchanged");
    }

    private static void compareNativeMusic(String original, String finalApk) throws Exception {
        Set<String> owners = new HashSet<>(Arrays.asList(
                "Lcom/hozonauto/systemui/statusbar/media/MediaPlayBar;", PLAYBAR.substring(0, PLAYBAR.length()-1)+"$1;",
                "Lc/g/d/x0/l;", "Lc/g/d/d;", "Lcom/hozonauto/systemui/Dependency;",
                "Lcom/hozonauto/systemui/statusbar/car/HzCarStatusBar;"));
        var before = loadClasses(original, owners);
        var after = loadClasses(finalApk, owners);
        for (String owner : owners) {
            if (!before.containsKey(owner) || !after.containsKey(owner)
                    || !canonical(before.get(owner)).equals(canonical(after.get(owner))))
                throw new IllegalStateException("native music class changed/missing: " + owner);
        }
        System.out.println("FINAL_NATIVE_MUSIC_MATCH_OK originalClasses=6 callbackObserverCreationPriority=identical");
    }

    private static void verifyLogcatWire(Map<String, ClassDef> classes, String build) throws Exception {
        String logging = canonical(classes.get(LOGGER));
        if (!logging.contains("\"" + build + "\"") || logging.contains("__SYSTEMUI_BUILD_ID__")
                || !logging.contains("SYSTEM_PAYLOAD_BYTES:I = 0xbb8")
                || !logging.contains("SYSTEM_FRAGMENT_BYTES:I = 0x708")
                || !logging.contains("SYSTEM_PARTS_PER_SECOND:I = 0x80")
                || !logging.contains("SYSTEM_BYTES_PER_SECOND:I = 0x40000")
                || !logging.contains("MWEnhance") || !logging.contains("encoding=backslash")
                || !logging.contains("Landroid/util/Log;->println")
                || !logging.contains("tryLock()Z") || !logging.contains("codePointAt(I)I")
                || logging.contains("Ljava/io/") || logging.contains("Ljava/nio/channels/")
                || logging.contains("Landroid/os/Environment;") || logging.contains("Ljava/lang/Thread;->start()")
                || logging.contains("/storage/") || logging.contains("systemui-adas.lock"))
            throw new IllegalStateException("MWEnhance wire/static logcat-only contract changed");
    }

    /** New descriptor/source gates augment all retained music/clock/log/extended checks. */
    private static void verifyParityAndTsr(Map<String, ClassDef> classes) throws Exception {
        String namedType = "Lcom/hozonauto/systemui/sr/SrNamedTips;";
        String iconType = "Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;";
        ClassDef named = classes.get(namedType), receiver = classes.get("Lcom/hozonauto/systemui/SystemWarnTipsReceiver;");
        ClassDef icon = classes.get(iconType), tsr = classes.get("Lcom/hozonauto/systemui/sr/SrTsrSignView;");
        if (named == null || receiver == null || icon == null || tsr == null
                || !classes.containsKey("Lcom/hozonauto/systemui/sr/SrNamedTips$Source;"))
            throw new IllegalStateException("named/TSR class closure missing");
        if (calls(method(receiver, "onReceive"), namedType, "nativeIntent") != 1
                || calls(method(receiver, "onReceive"), namedType, "bind") != 1
                || calls(method(icon, "applySkin"), namedType, "apply") != 1
                || calls(method(icon, "onConfigurationChanged"), namedType, "configuration") != 1)
            throw new IllegalStateException("named native receiver/skin/config seams changed");
        String body = methodText(named, "apply"), bind = methodText(named, "bind");
        if (!body.contains("->createPackageContext(") || !body.contains("->createConfigurationContext(")
                || !body.contains("->getIdentifier(") || !body.contains("->setImageBitmap(")
                || !bind.contains("->remove(") || !bind.contains("->setImageDrawable("))
            throw new IllegalStateException("named resolution/fallback/empty-transition changed");
        String snapshot = methodText(tsr, "applySnapshot");
        if (!snapshot.contains("tsr1;v=[u0-8]") || !snapshot.contains("->matches(")
                || !snapshot.contains("->booleanValue()Z") || !snapshot.contains("->projectVisibility()V")
                || !methodText(tsr, "projectVisibility").contains("->orientation:I")
                || !methodText(classes.get(HELPER), "applyExtendedSnapshot").contains("type_tsrprohibit")
                || !methodText(classes.get(OWNER), "projectCcOrientation").contains("CcView;->setCcSpeed(I)V"))
            throw new IllegalStateException("TSR four-field/unknown/projection or CC ABI changed");
        String visuals = methodText(classes.get(OWNER), "reloadVisuals");
        for (String name : Arrays.asList("nnp_off", "nnp_on", "nnp_stop"))
            if (!visuals.contains("\"" + name + "\"")) throw new IllegalStateException("NNP owned visual missing " + name);
        System.out.println("PARITY_TSR_LOCAL_STATIC_OK namedHosts=2 helperClosure=8 tsrEnum=0..8,unknown oldFourArg=true runtimeUntested=true");
    }

    public static void main(String[] args) throws Exception {
        if (args.length == 3 && args[0].equals("--verify-logcat-wire")) {
            verifyLogcatWire(loadClasses(args[1], null), args[2]);
            System.out.println("LOGCAT_WIRE_LOCAL_OK runtimeUntested=true");
            return;
        }
        if (args.length == 3 && args[2].equals("--compare-native-music")) {
            compareNativeMusic(args[0], args[1]);
            return;
        }
        if (args.length == 5 && args[0].equals("--decode-music-xml")) {
            java.nio.file.Files.writeString(java.nio.file.Path.of(args[3]), musicXml(args[1], args[2], args[4]));
            System.out.println("MUSIC_XML_DECODE_OK singleEntry=" + args[2]);
            return;
        }
        if (args.length == 5 && args[4].equals("--verify-music-layout")) {
            verifyMusicSource(args[0], args[1], args[2], args[3]);
            return;
        }
        if (args.length == 3 && args[2].equals("--compare-acc-observation")) {
            compareAccObservation(args[0], args[1]);
            return;
        }
        if (args.length == 3 && args[2].equals("--compare-orientation")) {
            compareOrientation(args[0], args[1]);
            return;
        }
        if (args.length == 3 && args[2].equals("--compare-final")) {
            compareFinal(args[0], args[1]);
            return;
        }
        if (args.length != 4) throw new IllegalArgumentException("Expected decoded, outputDex, build, OEM APK");
        List<String> files = Arrays.asList(
                "smali/c/f/a/c/a.smali",
                "smali_classes2/com/hozonauto/systemui/statusbar/car/StatusBarWindowView.smali",
                "smali_classes2/c/g/d/x0/s/v1.smali",
                "smali_classes2/com/hozonauto/systemui/service/SystemUILibService.smali",
                "smali_classes2/com/hozonauto/systemui/service/SystemUILibService$a.smali",
                "smali_classes2/c/g/e/a.smali",
                "smali_classes2/com/hozonauto/systemui/statusbar/policy/SystemUILibControllerImpl.smali",
                "smali_classes2/com/hozonauto/systemui/statusbar/AccView.smali",
                "smali_classes2/com/hozonauto/systemui/statusbar/Clock.smali",
                "smali_classes2/com/hozonauto/systemui/statusbar/policy/PlayBarShowControllerImpl.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrStatusBarLog.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrStatusBarViews.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrStatusBarViews$ObservedContainer.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrStatusBarViews$PrimaryObserver.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrSpeedLimitView.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrNamedTips.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrNamedTips$Source.smali",
                "smali_classes2/com/hozonauto/systemui/sr/SrTsrSignView.smali",
                "smali_classes2/com/hozonauto/systemui/SystemWarnTipsReceiver.smali",
                "smali_classes2/com/hozonauto/widget/tips/SystemWarnTipsIcon.smali");
        files = new ArrayList<>(files);
        files.add("smali_classes2/com/hozonauto/systemui/statusbar/policy/VehicleControllerImpl$5.smali");
        File[] producerFiles = new File(args[0], "smali_classes2/com/hozonauto/systemui/sr").listFiles();
        if (producerFiles == null) throw new IllegalStateException("producer directory missing");
        Arrays.sort(producerFiles);
        for (File file : producerFiles) if (file.getName().startsWith("SrVehicleAdas") && file.getName().endsWith(".smali"))
            files.add("smali_classes2/com/hozonauto/systemui/sr/" + file.getName());
        DexBuilder dex = new DexBuilder(new Opcodes(28, -1));
        SmaliBuilder assembler = new SmaliBuilder(new File(args[0]), 28);
        for (String file : files) assembler.buildFile(file, dex);
        dex.writeTo(new FileDataStore(new File(args[1])));
        var container = DexFileFactory.loadDexContainer(new File(args[1]), new Opcodes(28, -1));
        Map<String, ClassDef> classes = new HashMap<>();
        for (Object entry : container.getDexEntryNames())
            for (Object raw : container.getEntry((String) entry).getDexFile().classSection) {
                ClassDef cls = (ClassDef) raw;
                if (classes.put(cls.getType(), cls) != null) throw new IllegalStateException("duplicate class");
            }
        if (classes.size() != files.size()) throw new IllegalStateException("unexpected assembly class set");
        int ensure = 0, bridge = 0, refresh = 0, legacyClock = 0, fourArg = 0;
        int received = 0, applied = 0, controller = 0, dispatched = 0, ready = 0, boot = 0;
        int accBridge = 0, accImageSuper = 0, accLegacyDraw = 0;
        Set<String> serviceBoundaries = new TreeSet<>();
        for (ClassDef cls : classes.values()) {
            for (Object raw : methods(cls)) {
                Method method = (Method) raw;
                if (cls.getType().equals(HOST) && method.getName().equals("onAdasIconStatusChange")) {
                    if (method.getParameterTypes().size() != 4)
                        throw new IllegalStateException("ADAS protocol changed");
                    fourArg++;
                }
                if (method.getImplementation() == null) continue;
                for (Object ri : method.getImplementation().getInstructions()) {
                    if (!(ri instanceof ReferenceInstruction)) continue;
                    var reference = ((ReferenceInstruction) ri).getReference();
                    if (!(reference instanceof MethodReference)) continue;
                    MethodReference call = (MethodReference) reference;
                    if (cls.getType().equals(ACC)) {
                        if (call.getDefiningClass().equals(HELPER) && call.getName().equals("drawAccText")) {
                            if (!method.getName().equals("onDraw"))
                                throw new IllegalStateException("ACC bridge escaped onDraw");
                            accBridge++;
                        }
                        if (method.getName().equals("onDraw")) {
                            if (call.getDefiningClass().equals("Landroid/widget/ImageView;")
                                    && call.getName().equals("onDraw")
                                    && ((Instruction) ri).getOpcode().name.equals("invoke-super")) accImageSuper++;
                            if (call.getDefiningClass().equals("Landroid/graphics/Canvas;")
                                    && call.getName().equals("drawText")) accLegacyDraw++;
                        }
                    }
                    if (cls.getType().equals(APPLICATION) && method.getName().equals("attachBaseContext")
                            && call.getDefiningClass().equals(LOGGER) && call.getName().equals("boot")) boot++;
                    if (call.getDefiningClass().equals(HELPER) || call.getDefiningClass().equals(LOGGER)) {
                        boolean resolved = false;
                        for (Method target : methods(classes.get(call.getDefiningClass())))
                            resolved |= target.getName().equals(call.getName())
                                    && target.getParameterTypes().equals(call.getParameterTypes())
                                    && target.getReturnType().equals(call.getReturnType());
                        if (!resolved) throw new IllegalStateException("unresolved diagnostic/layout descriptor: " + call);
                    }
                    if (cls.getType().equals(HOST) && method.getName().equals("onFinishInflate")
                            && call.getDefiningClass().equals(HELPER) && call.getName().equals("ensure")) ensure++;
                    if (cls.getType().equals(CALLBACK) && method.getName().equals("run")) {
                        if (call.getDefiningClass().equals(HELPER)) {
                            if (call.getName().equals("setAdasClockVisibility")) bridge++;
                            if (call.getName().equals("refresh")) refresh++;
                            if (call.getName().equals("onAdasApplied")) applied++;
                            boolean found = false;
                            for (Object hm : methods(classes.get(HELPER))) {
                                Method target = (Method) hm;
                                found |= target.getName().equals(call.getName())
                                        && target.getParameterTypes().equals(call.getParameterTypes())
                                        && target.getReturnType().equals(call.getReturnType());
                            }
                            if (!found) throw new IllegalStateException("unresolved helper descriptor: " + call);
                        }
                        if (call.getDefiningClass().equals("Landroid/widget/TextClock;")
                                && call.getName().equals("setVisibility")) legacyClock++;
                    }
                    if (cls.getType().equals(HOST) && method.getName().equals("onAdasIconStatusChange")
                            && call.getDefiningClass().equals(HELPER) && call.getName().equals("onAdasReceived")) received++;
                    if (cls.getType().equals(HOST) && method.getName().equals("onAdasIconStatusChange")
                            && call.getDefiningClass().equals(HELPER) && call.getName().equals("onAdasDispatched")) dispatched++;
                    if (cls.getType().equals(HOST) && method.getName().equals("onFinishInflate")
                            && call.getDefiningClass().equals(HELPER) && call.getName().equals("onWindowReady")) ready++;
                    if (cls.getType().equals(CONTROLLER) && method.getName().equals("notifyAdasIconStatusChange")
                            && call.getDefiningClass().equals(LOGGER) && call.getName().equals("controller")) controller++;
                    if (cls.getType().equals(SERVICE) && call.getDefiningClass().equals(LOGGER)
                            && call.getName().equals("service")) serviceBoundaries.add(method.getName());
                }
            }
        }
        if (ensure != 1 || bridge != 10 || refresh != 1 || legacyClock != 0 || fourArg != 1)
            throw new IllegalStateException("layout wiring counts: "
                    + Arrays.asList(ensure, bridge, refresh, legacyClock, fourArg));
        if (accBridge != 1 || accImageSuper != 1 || accLegacyDraw != 0)
            throw new IllegalStateException("ACC draw wiring changed");
        String acc = canonical(classes.get(ACC));
        String replacement = "invoke-static {p0, p1, v0, v1}, " + HELPER + "->" + ACC_DRAW;
        String original = "invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V";
        Map<String, ClassDef> originalAcc = loadClasses(args[3], new HashSet<>(Arrays.asList(ACC, CLOCK, PLAYBAR)));
        if (!acc.contains(replacement) || !acc.replace(replacement, original).equals(canonical(originalAcc.get(ACC))))
            throw new IllegalStateException("ACC differs from OEM beyond the single draw invocation");
        verifyClockPrimary(classes, originalAcc);
        verifyDisplayControl(classes, args[3]);
        int paintRead = 0, paintWrite = 0, colorRead = 0, colorWrite = 0, textDraw = 0;
        boolean catchAll = false, ownType = false;
        Set<String> geometryFields = new HashSet<>();
        Set<Integer> geometryConstants = new HashSet<>();
        for (Method method : methods(classes.get(HELPER))) {
            if (!method.getName().equals("drawAccText")) continue;
            for (Object rawTry : method.getImplementation().getTryBlocks())
                for (Object rawHandler : ((BaseTryBlock) rawTry).getExceptionHandlers())
                    catchAll |= ((ExceptionHandler) rawHandler).getExceptionType() == null;
            for (Object rawInstruction : method.getImplementation().getInstructions()) {
                Instruction instruction = (Instruction) rawInstruction;
                if (instruction instanceof NarrowLiteralInstruction)
                    geometryConstants.add(((NarrowLiteralInstruction) instruction).getNarrowLiteral());
                if (!(instruction instanceof ReferenceInstruction)) continue;
                var ref = ((ReferenceInstruction) instruction).getReference();
                if (ref instanceof FieldReference) geometryFields.add(((FieldReference) ref).getName());
                if (ref instanceof TypeReference && instruction.getOpcode().name.equals("instance-of"))
                    ownType |= ((TypeReference) ref).getType().equals(HELPER.substring(0, HELPER.length() - 1) + "$ObservedContainer;");
                if (!(ref instanceof MethodReference)) continue;
                MethodReference call = (MethodReference) ref;
                if (call.getDefiningClass().equals("Landroid/graphics/Paint;")) {
                    if (call.getName().equals("getTextSize")) paintRead++;
                    else if (call.getName().equals("setTextSize")) paintWrite++;
                    else if (call.getName().equals("getColor")) colorRead++;
                    else if (call.getName().equals("setColor")) colorWrite++;
                    else throw new IllegalStateException("ACC bridge changed another Paint property");
                }
                if (call.getDefiningClass().equals("Landroid/graphics/Canvas;")
                        && call.getName().equals("drawText")) textDraw++;
            }
        }
        if (!ownType || !catchAll || paintRead != 1 || paintWrite != 3 || colorRead != 1 || colorWrite != 3 || textDraw != 2
                || !geometryFields.containsAll(Arrays.asList("acc", "ready", "failed", "orientation", "accColorValid", "accTextColor"))
                || !geometryConstants.containsAll(Arrays.asList(Float.floatToIntBits(54f),
                    Float.floatToIntBits(31.5f), Float.floatToIntBits(30f))))
            throw new IllegalStateException("ACC ownership/geometry/Paint restoration static contract changed");
        if (received != 1 || applied != 1 || controller != 1 || dispatched != 1 || ready != 1 || boot != 1 || !serviceBoundaries.equals(
                new TreeSet<>(Arrays.asList("onCreate", "onBind", "onUnbind", "onDestroy"))))
            throw new IllegalStateException("diagnostic boundary wiring changed");
        verifyLogcatWire(classes, args[2]);
        verifyExtended(classes);
        verifyAccObservation(classes);
        verifyParityAndTsr(classes);
        String prod = "Lcom/hozonauto/systemui/sr/SrVehicleAdasProducer;";
        String car = "Lcom/hozonauto/systemui/statusbar/policy/VehicleControllerImpl$5;";
        if (calls(method(classes.get(car), "onServiceConnected"), prod, "onCarConnected") != 1
                || calls(method(classes.get(car), "onServiceDisconnected"), prod, "onCarDisconnected") != 1
                || calls(method(classes.get(CONTROLLER), "<init>"), prod, "onControllerReady") != 1
                || calls(method(classes.get(HOST), "onAdasIconStatusChange"), prod, "guard") != 1
                || calls(method(classes.get(CALLBACK), "run"), prod, "allowRender") != 1
                || calls(method(classes.get(HELPER), "onWindowReady"), prod, "onUiReady") != 1
                || calls(method(classes.get(OWNER), "rollback"), prod, "onUiUnavailable") != 1
                || calls(method(classes.get(OWNER), "disable"), prod, "onUiUnavailable") != 1)
            throw new IllegalStateException("independent producer host/lifecycle wiring differs");
        if (calls(method(classes.get(OWNER), "refresh"), OWNER, "packStatusSlots") != 1
                || calls(method(classes.get(OWNER), "restoreLayout"), OWNER, "releaseBattery") != 1)
            throw new IllegalStateException("battery takeover/release seam missing");
        for (ClassDef cls : classes.values()) if (cls.getType().startsWith("Lcom/hozonauto/systemui/sr/SrVehicleAdas"))
            for (Method meth : methods(cls)) if (meth.getImplementation() != null)
                for (Object raw : meth.getImplementation().getInstructions()) if (raw instanceof ReferenceInstruction) {
                    var ref = ((ReferenceInstruction) raw).getReference();
                    if (ref instanceof MethodReference) {
                        MethodReference call = (MethodReference) ref;
                        if (call.getDefiningClass().startsWith("Lcom/hozonauto/multiwindow/")
                                || call.getDefiningClass().equals("Landroid/car/hardware/property/CarPropertyManager;")
                                   && call.getName().startsWith("set"))
                            throw new IllegalStateException("producer must never depend on desktop or write vehicle properties");
                        if (call.getDefiningClass().startsWith("Lcom/hozonauto/systemui/sr/SrVehicleAdas")) {
                            ClassDef ownerClass = classes.get(call.getDefiningClass());
                            boolean resolved = false;
                            if (ownerClass != null) for (Method target : methods(ownerClass))
                                resolved |= target.getName().equals(call.getName()) && target.getParameterTypes().equals(call.getParameterTypes())
                                        && target.getReturnType().equals(call.getReturnType());
                            if (!resolved) throw new IllegalStateException("unresolved independent producer method " + call);
                        }
                    }
                }
        System.out.println("INDEPENDENT_PRODUCER_ASSEMBLED_OK vehicleWrites=0 desktopDependency=0 hooks=8 batterySlot=takeover-and-release runtimeUntested=true classes=" + classes.size());

        verifyMusicSource(args[3], new File(args[0], "res/layout/system_icon.xml").getPath(),
                new File(args[0], "res/layout-land/system_icon.xml").getPath(),
                new File(new File(args[0]).getParentFile(), "work/framework").getPath());
        System.out.println("LAYOUT_ASSEMBLY_OK classes=18 ensure=1 clockBridge=10 exitRefresh=1 directLegacyClock=0 fourArg=1");
        System.out.println("ACC_TEXT_BRIDGE_STATIC_OK bridge=1 imageSuper=1 oemRemainder=identical ownership=direct-owned-acc landscapeOnly=true paintFinally=true runtimeUntested=true");
        System.out.println("DIAGNOSTIC_WIRING_OK boot=1 ready=1 received=1 dispatched=1 applied=1 controller=1 service=create,bind,unbind,destroy");
        System.out.println("DIAGNOSTIC_LOGCAT_STATIC_OK tag=MWEnhance maxLine=3000 fragment=1800 partsPerSecond=128 chargedBytesPerSecond=262144 runtimeUntested=true");
    }
}
