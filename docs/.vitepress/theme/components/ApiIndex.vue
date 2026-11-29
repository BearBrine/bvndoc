<script setup lang="ts">
// 全部类与成员：按类名 / 成员名 / 说明过滤
import { ref, computed, onMounted } from 'vue'
import { withBase } from 'vitepress'

const props = defineProps<{ version: string }>()

interface Member { n: string; k: string; a: string; s: string; c: number; st: number }
interface Cls { n: string; p: string; k: string; h: string; f: number; al: string; s: string; m: Member[] }

const data = ref<Cls[]>([])
const loading = ref(true)
const q = ref('')
const onlyCommon = ref(false)
const scope = ref<'all' | 'class' | 'member'>('all')
const LIMIT = 200

onMounted(async () => {
  const qs = new URLSearchParams(location.search).get('q')
  if (qs) q.value = qs
  const res = await fetch(withBase(`/api-index-${props.version}.json`))
  data.value = (await res.json()).sort((a: Cls, b: Cls) => b.f - a.f || a.n.localeCompare(b.n))
  loading.value = false
})

const kindLabel: Record<string, string> = { prop: '属性', method: '方法', const: '常量', ctor: '构造' }

const results = computed(() => {
  const words = q.value.trim().toLowerCase().split(/\s+/).filter(Boolean)
  const hit = (s: string) => words.every((w) => s.toLowerCase().includes(w))
  const out: { cls: Cls; classHit: boolean; members: Member[] }[] = []
  for (const c of data.value) {
    const classText = `${c.n} ${c.p} ${c.al} ${c.s}`
    const classHit = scope.value !== 'member' && (!words.length || hit(classText))
    let members: Member[] = []
    if (scope.value !== 'class' && words.length) {
      members = c.m.filter((m) => hit(`${m.n} ${m.s} ${c.n} ${c.al}`) && (!onlyCommon.value || m.c))
      // 只因为类名匹配而全部列出时，不展开成员
      if (classHit && members.length === c.m.length) members = members.filter((m) => hit(`${m.n} ${m.s}`))
    }
    if (onlyCommon.value && !c.f && !members.length) continue
    if (classHit || members.length) out.push({ cls: c, classHit, members })
  }
  return out
})
const shown = computed(() => results.value.slice(0, LIMIT))
const memberCount = computed(() => results.value.reduce((a, r) => a + r.members.length, 0))
</script>

<template>
  <div class="api-index">
    <div class="controls">
      <input v-model="q" type="search" placeholder="输入类名、方法名或中文说明，空格分隔多个关键字，例如 setBisha、霸体、HitVO" autofocus />
      <div class="opts">
        <label><input type="radio" value="all" v-model="scope" /> 全部</label>
        <label><input type="radio" value="class" v-model="scope" /> 只搜类</label>
        <label><input type="radio" value="member" v-model="scope" /> 只搜成员</label>
        <label class="sep"><input type="checkbox" v-model="onlyCommon" /> 只看常用</label>
      </div>
      <div class="status" v-if="!loading">
        {{ results.length }} 个类<span v-if="q.trim()">，{{ memberCount }} 个成员</span>匹配<span v-if="results.length > LIMIT">（只显示前 {{ LIMIT }} 个，请输入更多关键字）</span>
      </div>
      <div class="status" v-else>正在加载索引…</div>
    </div>

    <div v-for="r in shown" :key="r.cls.h" class="cls">
      <div class="cls-head">
        <a :href="withBase(r.cls.h)" class="cls-name">{{ r.cls.n }}</a>
        <span class="tag" v-if="r.cls.k === 'interface'">接口</span>
        <span class="tag tip" v-if="r.cls.f">常用</span>
        <code v-if="r.cls.al" class="alias">{{ r.cls.al }}</code>
        <span class="pkg">{{ r.cls.p || '(顶级)' }}</span>
      </div>
      <div class="cls-desc" v-if="r.cls.s">{{ r.cls.s }}</div>
      <ul v-if="r.members.length" class="members">
        <li v-for="m in r.members.slice(0, 30)" :key="m.a + m.k">
          <a :href="withBase(r.cls.h) + '#' + m.a"><code>{{ m.n }}{{ m.k === 'method' || m.k === 'ctor' ? '()' : '' }}</code></a>
          <span class="tag">{{ kindLabel[m.k] }}</span>
          <span class="tag" v-if="m.st">static</span>
          <span class="tag tip" v-if="m.c">常用</span>
          <span class="mdesc">{{ m.s }}</span>
        </li>
        <li v-if="r.members.length > 30" class="more">还有 {{ r.members.length - 30 }} 个成员，打开类页面查看</li>
      </ul>
    </div>
  </div>
</template>

<style scoped>
.controls { position: sticky; top: var(--vp-nav-height); background: var(--vp-c-bg); padding: 12px 0; z-index: 5; }
.controls input[type='search'] { width: 100%; box-sizing: border-box; padding: 10px 14px; font-size: 15px; border: 1px solid var(--vp-c-divider); border-radius: 8px; background: var(--vp-c-bg-soft); }
.controls input[type='search']:focus { outline: 2px solid var(--vp-c-brand-1); }
.opts { display: flex; flex-wrap: wrap; gap: 14px; margin-top: 8px; font-size: 14px; color: var(--vp-c-text-2); }
.opts .sep { margin-left: auto; }
.status { margin-top: 6px; font-size: 13px; color: var(--vp-c-text-3); }
.cls { padding: 12px 0; border-bottom: 1px solid var(--vp-c-divider); }
.cls-head { display: flex; flex-wrap: wrap; align-items: baseline; gap: 8px; }
.cls-name { font-weight: 600; font-size: 16px; }
.pkg { color: var(--vp-c-text-3); font-size: 12.5px; margin-left: auto; word-break: break-all; }
.alias { font-size: 13px; }
.cls-desc { color: var(--vp-c-text-2); font-size: 14px; margin-top: 2px; }
.members { list-style: none; padding: 0; margin: 6px 0 0; }
.members li { margin: 2px 0; font-size: 14px; display: flex; flex-wrap: wrap; align-items: baseline; gap: 6px; }
.mdesc { color: var(--vp-c-text-2); }
.more { color: var(--vp-c-text-3); }
.tag { font-size: 11.5px; padding: 0 7px; border-radius: 99px; background: var(--vp-c-default-soft); color: var(--vp-c-text-2); }
.tag.tip { background: var(--vp-c-tip-soft); color: var(--vp-c-tip-1); }
</style>
