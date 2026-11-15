2026-11-15：只读 inspect_inputs.py 首次 exit1，行101找不到 LF 形式的固定片段；原文件为CRLF，helper使用read_bytes().decode()保留了CR。修正仅使分析文本与原作者read_text()一样统一换行，摘要仍取原始字节。未运行候选脚本、编译、解析器、测试或设备操作；不构成候选发现。
