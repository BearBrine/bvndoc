import { readFileSync } from 'node:fs'

const { workers, ...pages } = JSON.parse(readFileSync(new URL('../site.config.json', import.meta.url), 'utf8'))

// Workers Builds 注入 WORKERS_CI；GitHub Actions 和普通本地构建沿用 Pages 路径。
export default process.env.WORKERS_CI === '1' ? workers : pages
