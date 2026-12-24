const atlasRoot = document.querySelector(".atlas-main")

if (atlasRoot) {
  const grid = document.querySelector("[data-grid]")
  const empty = document.querySelector("[data-empty]")
  const loadWrap = document.querySelector(".atlas-load-wrap")
  const loadButton = document.querySelector("[data-load-more]")
  const search = document.querySelector("[data-search]")
  const categorySelect = document.querySelector("[data-category]")
  const difficultySelect = document.querySelector("[data-difficulty]")
  const resultCount = document.querySelector("[data-result-count]")
  const resultContext = document.querySelector("[data-result-context]")
  const tabs = [...document.querySelectorAll("[data-language]")]
  const scopeButtons = [...document.querySelectorAll("[data-scope]")]
  const featuredIds = {
    julia: [1, 40, 101, 176, 217, 250],
    r: [1, 13, 101, 176, 217, 321],
    python: ["histogram", "km", "volcano", "pca", "gsea", "dose-response"],
  }
  const dialog = document.querySelector("[data-dialog]")
  const toast = document.querySelector("[data-toast]")
  const batchSize = 24
  const labels = { julia: "Julia", r: "R", python: "Python" }
  const extensions = { julia: "jl", r: "r", python: "py" }
  const state = {
    language: "julia",
    data: { julia: [], r: [], python: [] },
    query: "",
    category: "all",
    difficulty: "all",
    scope: "featured",
    visible: batchSize,
    currentItem: null,
    lastTrigger: null,
  }
  let toastTimer
  let searchTimer

  const escapeHtml = (value = "") => String(value)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;")

  function showToast(message) {
    clearTimeout(toastTimer)
    toast.textContent = message
    toast.classList.add("is-show")
    toastTimer = setTimeout(() => toast.classList.remove("is-show"), 2200)
  }

  function itemKey(item) {
    return String(item.id)
  }

  function displayId(item, language = state.language) {
    if (language === "julia") return `CARD ${String(item.id).padStart(3, "0")}`
    if (language === "r") return `CARD ${String(item.id).padStart(3, "0")}`
    return `PYTHON · ${String(item.id).toUpperCase()}`
  }

  function cardVisual(item) {
    const badges = `<span class="atlas-card-id">${escapeHtml(displayId(item))}</span>${item.image ? '<span class="atlas-figure-badge">FIGURE</span>' : ""}`
    if (item.image) {
      return `<div class="atlas-card-visual">${badges}<img src="${escapeHtml(item.image)}" alt="${escapeHtml(item.title)}的图形预览" loading="lazy" decoding="async"></div>`
    }
    const snippet = String(item.code || "").split("\n").slice(0, 6).join("\n")
    return `<div class="atlas-card-visual">${badges}<pre class="atlas-code-cover" data-cover-label="${labels[state.language].toUpperCase()} / RESEARCH CODE">${escapeHtml(snippet)}</pre></div>`
  }

  function cardTemplate(item) {
    const tags = (item.tags || []).slice(0, 3).map((tag) => `<span>${escapeHtml(tag)}</span>`).join("")
    const runtime = state.language === "julia"
      ? `JL ${escapeHtml(item.jlver || "—")} · ${escapeHtml(item.runsec ?? "—")}s`
      : escapeHtml((item.packages || []).slice(0, 2).join(" · "))
    return `<article class="atlas-card">
      ${cardVisual(item)}
      <div class="atlas-card-body">
        <div class="atlas-card-meta"><span>${escapeHtml(item.category || "代码示例")}</span><span>${escapeHtml(item.difficulty || "示例")}</span></div>
        <h3>${escapeHtml(item.title)}</h3>
        ${item.english ? `<p class="atlas-card-english">${escapeHtml(item.english)}</p>` : ""}
        <p class="atlas-card-brief">${escapeHtml(item.brief)}</p>
        <div class="atlas-card-tags">${tags}</div>
        <div class="atlas-card-foot"><small>${runtime}</small><button class="atlas-card-open" type="button" data-open="${escapeHtml(itemKey(item))}" aria-label="打开${escapeHtml(item.title)}的完整代码">查看代码 →</button></div>
      </div>
    </article>`
  }

  function hasActiveFilters() {
    return Boolean(state.query.trim()) || state.category !== "all" || state.difficulty !== "all"
  }

  function featuredItems() {
    const ids = featuredIds[state.language]
    return ids.map((id) => state.data[state.language].find((item) => itemKey(item) === String(id))).filter(Boolean)
  }

  function filteredItems() {
    const query = state.query.trim().toLowerCase()
    const source = state.scope === "featured" && !hasActiveFilters() ? featuredItems() : state.data[state.language]
    return source.filter((item) => {
      if (state.category !== "all" && item.category !== state.category) return false
      if (state.difficulty !== "all" && item.difficulty !== state.difficulty) return false
      if (!query) return true
      const haystack = [item.title, item.english, item.brief, item.category, item.code, ...(item.tags || [])]
        .filter(Boolean).join(" ").toLowerCase()
      return haystack.includes(query)
    })
  }

  function render() {
    const items = filteredItems()
    const shown = items.slice(0, state.visible)
    const languageLabel = labels[state.language]
    const allItems = state.data[state.language]
    const categories = new Set(allItems.map((item) => item.category)).size
    const curated = state.scope === "featured" && !hasActiveFilters()
    scopeButtons.forEach((button) => {
      const active = button.dataset.scope === state.scope
      button.classList.toggle("is-active", active)
      button.setAttribute("aria-pressed", String(active))
    })
    document.querySelector("[data-featured-count]").textContent = featuredItems().length
    document.querySelector("[data-all-count]").textContent = allItems.length
    document.querySelector("[data-view-note]").textContent = curated
      ? "先看精选；搜索与筛选始终覆盖完整图鉴。"
      : hasActiveFilters() ? "正在检索完整库；清除条件即可返回精选。" : `完整库分批呈现，每批 ${batchSize} 张。`
    grid.innerHTML = shown.map(cardTemplate).join("")
    grid.setAttribute("aria-busy", "false")
    grid.hidden = items.length === 0
    empty.hidden = items.length !== 0
    loadWrap.hidden = items.length === 0 || shown.length >= items.length
    resultCount.textContent = curated
      ? `精选 ${items.length} 张 · 完整库 ${allItems.length} 条`
      : items.length === allItems.length ? `${items.length} 张代码卡 · 已显示 ${shown.length} 张`
        : `找到 ${items.length} 张 · 已显示 ${shown.length} 张`
    resultContext.textContent = `${languageLabel} · ${categories} 个分类`
    loadButton.innerHTML = `再探索 ${Math.min(batchSize, items.length - shown.length)} 张 <span aria-hidden="true">↓</span>`
  }

  function setOptions() {
    const items = state.data[state.language]
    const categories = [...new Set(items.map((item) => item.category).filter(Boolean))]
    const difficultyOrder = ["入门", "进阶", "实战"]
    const difficulties = [...new Set(items.map((item) => item.difficulty).filter(Boolean))]
      .sort((a, b) => difficultyOrder.indexOf(a) - difficultyOrder.indexOf(b))
    categorySelect.innerHTML = '<option value="all">全部分类</option>' + categories
      .map((value) => `<option value="${escapeHtml(value)}">${escapeHtml(value)}</option>`).join("")
    difficultySelect.innerHTML = '<option value="all">全部难度</option>' + difficulties
      .map((value) => `<option value="${escapeHtml(value)}">${escapeHtml(value)}</option>`).join("")
  }

  function setLanguage(language, { focus = false } = {}) {
    if (!labels[language]) return
    state.language = language
    state.category = "all"
    state.difficulty = "all"
    state.query = ""
    state.scope = "featured"
    state.visible = batchSize
    search.value = ""
    tabs.forEach((tab) => {
      const active = tab.dataset.language === language
      tab.classList.toggle("is-active", active)
      tab.setAttribute("aria-selected", String(active))
      tab.tabIndex = active ? 0 : -1
      if (active) {
        tab.id = `atlas-tab-${language}`
        grid.setAttribute("aria-labelledby", tab.id)
        if (focus) tab.focus()
      }
    })
    setOptions()
    render()
  }

  function detailBlock(title, content, pre = false) {
    if (!content) return ""
    return `<section class="atlas-detail-block"><h3>${escapeHtml(title)}</h3>${pre
      ? `<pre>${escapeHtml(content)}</pre>`
      : `<p>${escapeHtml(content)}</p>`}</section>`
  }

  function renderDetails(item) {
    if (state.language === "julia") {
      const list = `<section class="atlas-detail-block"><h3>RUN RECORD · 源项目记录</h3><dl class="atlas-detail-list">
        <div><dt>Julia</dt><dd>${escapeHtml(item.jlver || "—")}</dd></div>
        <div><dt>依赖</dt><dd>${escapeHtml(item.pkgver || "—")}</dd></div>
        <div><dt>耗时</dt><dd>${escapeHtml(item.runsec ?? "—")} 秒</dd></div>
      </dl></section>`
      return `${item.image ? `<img class="atlas-detail-image" src="${escapeHtml(item.image)}" alt="${escapeHtml(item.title)}的源项目配图">` : ""}
        ${list}
        ${detailBlock("OUTPUT · 输出示例", item.example, true)}
        ${detailBlock("PITFALL · 易错点", item.pitfall)}
        ${detailBlock("ENVIRONMENT · 环境说明", item.caveat)}
        ${detailBlock("R EQUIVALENT · R 对照", item.r_equiv, true)}`
    }
    const packageMatches = state.language === "r"
      ? [...item.code.matchAll(/(?:library|require)\(["']?([A-Za-z0-9._]+)["']?\)|([A-Za-z][A-Za-z0-9._]*)::/g)]
        .map((match) => match[1] || match[2])
      : (item.packages || [])
    const packages = [...new Set(packageMatches)].slice(0, 10).join(" · ") || "按卡片代码引入"
    const list = `<section class="atlas-detail-block"><h3>DEPENDENCIES · 依赖</h3><dl class="atlas-detail-list"><div><dt>包 / 库</dt><dd>${escapeHtml(packages)}</dd></div><div><dt>数据</dt><dd>虚构模拟数据 / 方法示意</dd></div></dl></section>`
    const verification = state.language === "python"
      ? "本公开脚本已在本轮独立执行并生成展示图。输出保存在当前工作目录。"
      : "本卡保留源项目代码与配图，已通过内容和资源完整性校验；本站本轮未重新执行 R 运行时，实际输出以本地 R 与包版本为准。"
    return `${item.image ? `<img class="atlas-detail-image" src="${escapeHtml(item.image)}" alt="${escapeHtml(item.title)}的图形预览">` : ""}
      ${list}${detailBlock("NOTE · 使用提示", item.example)}${detailBlock("VERIFICATION · 验证边界", verification)}`
  }

  function openCard(item, trigger) {
    state.currentItem = item
    state.lastTrigger = trigger || document.activeElement
    document.querySelector("[data-dialog-kicker]").textContent = `${labels[state.language]} · ${displayId(item)} · ${item.category || "代码示例"}`
    document.querySelector("[data-dialog-title]").textContent = item.title
    document.querySelector("[data-dialog-brief]").textContent = item.brief || ""
    document.querySelector("[data-dialog-code]").textContent = item.code || ""
    document.querySelector("[data-dialog-file]").textContent = ["julia", "r"].includes(state.language)
      ? `card-${String(item.id).padStart(3, "0")}.${extensions[state.language]}`
      : `${item.id}.${extensions[state.language]}`
    document.querySelector("[data-dialog-tags]").innerHTML = (item.tags || []).map((tag) => `<span>${escapeHtml(tag)}</span>`).join("")
    document.querySelector("[data-dialog-details]").innerHTML = renderDetails(item)
    document.body.classList.add("atlas-modal-open")
    dialog.showModal()
    dialog.querySelector("[data-dialog-close]").focus()
  }

  function closeDialog() {
    if (dialog.open) dialog.close()
  }

  async function copyCode() {
    if (!state.currentItem) return
    const text = state.currentItem.code || ""
    try {
      await navigator.clipboard.writeText(text)
    } catch (error) {
      const area = document.createElement("textarea")
      area.value = text
      area.style.position = "fixed"
      area.style.opacity = "0"
      document.body.appendChild(area)
      area.select()
      document.execCommand("copy")
      area.remove()
    }
    showToast("完整代码已复制，可以粘贴到你的编辑器中。")
    document.querySelectorAll("[data-copy]").forEach((button) => {
      const original = button.textContent
      button.textContent = "✓ 已复制"
      setTimeout(() => { button.textContent = original }, 1500)
    })
  }

  function downloadCode() {
    const item = state.currentItem
    if (!item) return
    const extension = extensions[state.language]
    const name = ["julia", "r"].includes(state.language)
      ? `${state.language}-card-${String(item.id).padStart(3, "0")}.${extension}`
      : `${state.language}-${item.id}.${extension}`
    const blob = new Blob([item.code || ""], { type: "text/plain;charset=utf-8" })
    const url = URL.createObjectURL(blob)
    const anchor = document.createElement("a")
    anchor.href = url
    anchor.download = name
    document.body.appendChild(anchor)
    anchor.click()
    anchor.remove()
    setTimeout(() => URL.revokeObjectURL(url), 1000)
    showToast(`已开始下载 ${name}`)
  }

  function openDailyCard(trigger) {
    const now = new Date()
    const start = new Date(now.getFullYear(), 0, 0)
    const day = Math.floor((now - start) / 86400000)
    const items = [
      ...state.data.julia.map((item) => ({ item, language: "julia" })),
      ...state.data.r.map((item) => ({ item, language: "r" })),
    ]
    if (!items.length) return
    const selected = items[(day - 1) % items.length]
    setLanguage(selected.language)
    openCard(selected.item, trigger)
    showToast(`今日代码卡 · ${displayId(selected.item, selected.language)}`)
  }

  grid.id = "atlas-grid"
  grid.setAttribute("role", "tabpanel")
  tabs.forEach((tab) => {
    tab.setAttribute("aria-controls", grid.id)
    tab.addEventListener("click", () => setLanguage(tab.dataset.language))
    tab.addEventListener("keydown", (event) => {
      if (!["ArrowLeft", "ArrowRight", "Home", "End"].includes(event.key)) return
      event.preventDefault()
      const current = tabs.indexOf(tab)
      const next = event.key === "Home" ? 0 : event.key === "End" ? tabs.length - 1
        : (current + (event.key === "ArrowRight" ? 1 : -1) + tabs.length) % tabs.length
      setLanguage(tabs[next].dataset.language, { focus: true })
    })
  })

  search.addEventListener("input", () => {
    clearTimeout(searchTimer)
    searchTimer = setTimeout(() => {
      state.query = search.value
      state.scope = hasActiveFilters() ? "all" : "featured"
      state.visible = batchSize
      render()
    }, 100)
  })

  categorySelect.addEventListener("change", () => {
    state.category = categorySelect.value
    state.scope = hasActiveFilters() ? "all" : "featured"
    state.visible = batchSize
    render()
  })

  difficultySelect.addEventListener("change", () => {
    state.difficulty = difficultySelect.value
    state.scope = hasActiveFilters() ? "all" : "featured"
    state.visible = batchSize
    render()
  })

  scopeButtons.forEach((button) => button.addEventListener("click", () => {
    state.scope = button.dataset.scope
    if (state.scope === "featured") {
      state.query = ""
      state.category = "all"
      state.difficulty = "all"
      search.value = ""
      categorySelect.value = "all"
      difficultySelect.value = "all"
    }
    state.visible = batchSize
    render()
  }))
  document.querySelectorAll("[data-reset]").forEach((button) => button.addEventListener("click", () => {
    setLanguage(state.language)
    search.focus()
  }))
  document.querySelectorAll("[data-daily-card]").forEach((button) => button.addEventListener("click", () => openDailyCard(button)))
  loadButton.addEventListener("click", () => {
    state.visible += batchSize
    render()
  })
  grid.addEventListener("click", (event) => {
    const button = event.target.closest("[data-open]")
    if (!button) return
    const item = state.data[state.language].find((entry) => itemKey(entry) === button.dataset.open)
    if (item) openCard(item, button)
  })

  dialog.querySelector("[data-dialog-close]").addEventListener("click", closeDialog)
  dialog.querySelectorAll("[data-copy]").forEach((button) => button.addEventListener("click", copyCode))
  dialog.querySelector("[data-download]").addEventListener("click", downloadCode)
  dialog.addEventListener("click", (event) => {
    if (event.target === dialog) closeDialog()
  })
  dialog.addEventListener("close", () => {
    document.body.classList.remove("atlas-modal-open")
    if (state.lastTrigger instanceof HTMLElement && state.lastTrigger.isConnected) state.lastTrigger.focus()
  })

  document.addEventListener("keydown", (event) => {
    const target = event.target
    const typing = target instanceof HTMLInputElement || target instanceof HTMLTextAreaElement || target instanceof HTMLSelectElement || target.isContentEditable
    if (event.key === "/" && !typing && !dialog.open) {
      event.preventDefault()
      search.focus()
      search.scrollIntoView({ behavior: "smooth", block: "center" })
    }
  })

  async function loadAtlas() {
    try {
      const entries = await Promise.all(["julia", "r", "python"].map(async (language) => {
        const response = await fetch(`/assets/code-atlas/${language}.json`)
        if (!response.ok) throw new Error(`Unable to load ${language} atlas`)
        return [language, await response.json()]
      }))
      entries.forEach(([language, items]) => { state.data[language] = items })
      setLanguage("julia")
    } catch (error) {
      grid.setAttribute("aria-busy", "false")
      grid.hidden = true
      empty.hidden = false
      empty.querySelector("h3").textContent = "图鉴暂时无法载入"
      empty.querySelector("p").textContent = "请检查网络连接后刷新页面；源码仍保留在站点静态目录中。"
      loadWrap.hidden = true
      resultCount.textContent = "载入失败"
      resultContext.textContent = ""
    }
  }

  loadAtlas()
}
