# 整理 api-src 注释里的代码示例：把 <listing> 里顶格写的代码行补上 " * " 前缀，和注释其他行对齐。
# 只改 <listing> ... </listing> 之间没有星号前缀的行，其他内容不动。
# 用法：python scripts/tools/tidy-listing.py
import os
import re

ROOT = os.path.join(os.path.dirname(__file__), '..', '..', 'api-src')
changed_files = 0
changed_lines = 0
for dirpath, _, files in os.walk(ROOT):
    for name in files:
        if not name.endswith('.as'):
            continue
        p = os.path.join(dirpath, name)
        lines = open(p, encoding='utf8').read().split('\n')
        out = []
        prefix = None  # 当前 listing 的星号前缀，例如 "       * "
        n = 0
        for line in lines:
            if prefix is None:
                m = re.match(r'^(\s*\*\s?)<listing\b', line)
                if m and '</listing>' not in line:
                    prefix = m.group(1)
                    if not prefix.endswith(' '):
                        prefix += ' '
                out.append(line)
                continue
            if re.match(r'^\s*\*\s?</listing>', line) or line.strip() == '</listing>':
                if not line.lstrip().startswith('*'):
                    line = prefix + line.strip()
                    n += 1
                prefix = None
                out.append(line)
                continue
            if re.match(r'^\s*\*', line):
                out.append(line)  # 已经有星号
            else:
                out.append((prefix + line).rstrip() if line.strip() else prefix.rstrip())
                n += 1
        if n:
            open(p, 'w', encoding='utf8').write('\n'.join(out))
            changed_files += 1
            changed_lines += n
print(f'整理了 {changed_files} 个文件，{changed_lines} 行')
