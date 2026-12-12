"""Create a guarded, version-local OEM callback diagnostic patch without editing its input."""
import argparse
import hashlib
from pathlib import Path
import re
import sys

OWNER = "Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->oemEvent(ILandroid/car/hardware/CarPropertyValue;I)V"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def replace_once(text, pattern, replacement, label):
    matches = list(re.finditer(pattern, text, flags=re.MULTILINE))
    require(len(matches) == 1, "Expected one " + label + " anchor; found " + str(len(matches)))
    updated, count = re.subn(pattern, replacement, text, count=1, flags=re.MULTILINE)
    require(count == 1, "Expected one " + label + " anchor; found " + str(count))
    return updated


def call(stage, object_register, detail_register, suffix):
    start = ":try_start_oem_" + suffix
    end = ":try_end_oem_" + suffix
    catch = ":catch_oem_" + suffix
    after = ":after_oem_" + suffix
    lines = [start,
             "    const/4 v1, 0x" + format(stage, "x"),
             "    const/4 v2, 0x" + format(detail_register, "x") if isinstance(detail_register, int)
             else "    move v2, " + detail_register,
             "    invoke-static {v1, " + object_register + ", v2}, " + OWNER,
             end,
             ".catch Ljava/lang/Throwable; {" + start + " .. " + end + "} " + catch,
             "    goto " + after,
             catch,
             "    move-exception v2",
             after]
    return "\n".join(lines) + "\n"


def instrument(source):
    newline = "\r\n" if "\r\n" in source else "\n"
    text = source.replace("\r\n", "\n")
    require(re.search(r"(?m)^\.class [^\n]*\bLcom/hozonauto/adas/IntelligenceDrivingManager\$4;\s*$", text)
            is not None, "Unexpected OEM callback class")
    starts = list(re.finditer(r"(?m)^\.method public onChangeEvent\(Landroid/car/hardware/CarPropertyValue;\)V\s*$", text))
    require(len(starts) == 1, "Expected exactly one OEM property callback")
    start = starts[0].start()
    end_match = re.search(r"(?m)^\.end method\s*$", text[starts[0].end():])
    require(end_match is not None, "OEM property callback end is missing")
    end = starts[0].end() + end_match.end()
    method = text[start:end]
    require("TurnDiagnostics;->oemEvent(" not in method, "OEM callback already instrumented")
    require(":try_start_oem_" not in method and ".catch" not in method,
            "OEM callback exception structure is not supported")
    registers = re.search(r"(?m)^\s*\.(locals|registers)\s+(\d+)\s*$", method)
    require(registers is not None, "OEM callback register declaration is missing")
    declared_count = int(registers.group(2))
    local_count = declared_count if registers.group(1) == "locals" else declared_count - 2
    require(local_count == 6, "OEM callback requires the verified six-local register frame")
    instructions = "\n".join(line.split("#", 1)[0] for line in method.splitlines()
                             if not line.lstrip().startswith("."))
    require(not any(int(register) >= local_count for register in re.findall(r"\bv(\d+)\b", instructions)),
            "OEM callback uses parameter aliases through v registers")
    trace_register = "v" + str(local_count)
    method = replace_once(method,
        r"(?m)^(\s*\.(?:locals|registers)\s+)(\d+)(\s*)$",
        lambda match: match.group(1) + str(int(match.group(2)) + 1) + match.group(3),
        "OEM callback register reserve")

    method = replace_once(method,
        r"(invoke-virtual \{v0, v1\}, Ljava/util/HashMap;->containsKey\(Ljava/lang/Object;\)Z\n\n    move-result v0\n)",
        lambda match: match.group(1) + call(1, "p1", "v0", "map"), "property-map decision")
    method = replace_once(method,
        r"(invoke-virtual \{v0, p1\}, Lcom/hozonauto/adas/IntelliValueStorage;->isValueChange\(Landroid/car/hardware/CarPropertyValue;\)Z\n\n    move-result v0\n)",
        lambda match: match.group(1) + call(2, "p1", "v0", "change"), "value-change decision")
    method = replace_once(method,
        r"(if-gez v2, :cond_[0-9a-z]+\n\n)(    return-void\n)",
        lambda match: match.group(1) + call(3, "p1", 1, "rate") + match.group(2),
        "OEM rate-limit rejection")
    method = replace_once(method,
        r"(invoke-direct \{v0, v1, p1\}, Lcom/hozonauto/adas/IntelligenceDrivingManager\$IntelliRunnable;-><init>\(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;\)V\n)",
        lambda match: match.group(1) + "    move-object " + trace_register + ", p1\n",
        "property preservation")
    method = replace_once(method,
        r"(invoke-interface \{p1, v0\}, Ljava/util/concurrent/ExecutorService;->execute\(Ljava/lang/Runnable;\)V\n)",
        lambda match: call(4, trace_register, 1, "executor_attempt") + "    " + match.group(1)
            + call(5, trace_register, 1, "executor_return"),
        "executor return")
    return (text[:start] + method + text[end:]).replace("\n", newline)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--expected-sha256", required=True)
    arguments = parser.parse_args()
    data = arguments.input.read_bytes()
    require(hashlib.sha256(data).hexdigest() == arguments.expected_sha256,
            "OEM callback input SHA256 differs from the accepted version")
    result = instrument(data.decode("utf-8"))
    require(not arguments.output.exists(), "Refusing to overwrite output: " + str(arguments.output))
    arguments.output.parent.mkdir(parents=True, exist_ok=True)
    with arguments.output.open("xb") as output:
        output.write(result.encode("utf-8"))
    print("OEM callback instrumentation written: " + str(arguments.output))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError) as failure:
        print(str(failure), file=sys.stderr)
        sys.exit(1)
