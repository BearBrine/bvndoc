# 一次性工具：给 api-src 存根里还没有注释的成员补上 ASDoc 注释。
# 已经有注释的成员不会被改动。用法：python scripts/tools/add-docs.py <docs.py 路径>
# docs.py 里定义 DOCS = { '相对 api-src/3.3 的文件路径': { '成员键': '注释正文' } }
# 成员键：方法/属性名；getter 写 'get name'；构造函数写类名。
import re
import sys
import runpy
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', '..', 'api-src', '3.3')


def to_block(body, indent):
    lines = body.strip('\n').split('\n')
    out = [indent + '/**']
    in_listing = False
    for l in lines:
        if '<listing' in l:
            out.append(indent + ' * ' + l.strip())
            in_listing = True
            continue
        if '</listing>' in l:
            in_listing = False
            out.append(indent + ' * ' + l.strip())
            continue
        if in_listing:
            out.append(l)  # listing 内容保持原样，不加星号
        else:
            out.append((indent + ' * ' + l.strip()).rstrip() if l.strip() else indent + ' * ')
    out.append(indent + ' */')
    return '\n'.join(out) + '\n'


def apply(path, members):
    full = os.path.join(ROOT, path)
    src = open(full, encoding='utf8').read()
    added = []
    for key, body in members.items():
        parts = key.split(' ')
        if len(parts) == 2:
            pat = r'^([ \t]*)((?:public|override|static|\s)*function\s+' + parts[0] + r'\s+' + parts[1] + r'\s*\()'
        else:
            pat = r'^([ \t]*)((?:public|override|static|\s)*(?:function|var|const)\s+' + parts[0] + r'\b)'
        m = re.search(pat, src, re.M)
        if not m:
            print('  未找到', path, key)
            continue
        before = src[:m.start()].rstrip()
        if before.endswith('*/'):
            print('  已有注释，跳过', key)
            continue
        indent = m.group(1)
        src = src[:m.start()] + to_block(body, indent) + src[m.start():]
        added.append(key)
    open(full, 'w', encoding='utf8').write(src)
    print(path, '新增', len(added))


DOCS = runpy.run_path(sys.argv[1])['DOCS']
for p, mem in DOCS.items():
    apply(p, mem)
