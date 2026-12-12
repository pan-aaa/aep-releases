"""Add a bounded environment observation before the original SR send gate."""
import argparse
import hashlib
from pathlib import Path
import re

OWNER = "Lcom/hozonauto/multiwindow/collection/NavCollector;->observeEnvironment(Ljava/lang/Object;Z)V"


def instrument(text):
    if OWNER in text:
        raise ValueError("Environment callback already instrumented")
    if not re.search(r"(?m)^\.class .*Lcom/hozonauto/sr/util/SrUnityHelper\$2;\s*$", text):
        raise ValueError("Unexpected callback owner")
    pattern = re.compile(
        r"(invoke-virtual \{v0\}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity\(\)Z"
        r"\s+move-result v0)(\s+iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper\$2;->this\$0:)")
    if len(pattern.findall(text)) != 1:
        raise ValueError("Expected one SR gate observation anchor")
    return pattern.sub(lambda match: match[1] + "\n\n    invoke-static {p1, v0}, " + OWNER + match[2], text, count=1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, required=True)
    parser.add_argument("--sha256", required=True)
    parser.add_argument("--output", type=Path, required=True)
    arguments = parser.parse_args()
    raw = arguments.input.read_bytes()
    if hashlib.sha256(raw).hexdigest() != arguments.sha256:
        raise ValueError("Callback input SHA mismatch")
    text = raw.decode("utf-8")
    newline = "\r\n" if "\r\n" in text else "\n"
    result = instrument(text.replace("\r\n", "\n")).replace("\n", newline).encode("utf-8")
    arguments.output.parent.mkdir(parents=True, exist_ok=True)
    with arguments.output.open("xb") as stream:
        stream.write(result)
    print(hashlib.sha256(result).hexdigest())


if __name__ == "__main__":
    main()
