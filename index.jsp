<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>マルシェオンライン 開発ポータル</title>
<style>
  body { margin: 0; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, "Hiragino Kaku Gothic ProN", Meiryo, sans-serif; background: #f8fafc; color: #1f2937; line-height: 1.6; }

  /* ヘッダー */
  .site-header { padding: 12px 24px; background: #ffffff; border-bottom: 1px solid #e2e8f0; display: flex; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 20; }
  .header-left { display: flex; align-items: center; gap: 14px; }
  .site-header .title { font-size: 1.15rem; font-weight: bold; color: #0f172a; letter-spacing: 0.03em; }

  /* ハンバーガー */
  .menu-btn { width: 40px; height: 40px; padding: 10px 8px; background: none; border: none; cursor: pointer; display: flex; flex-direction: column; justify-content: space-between; border-radius: 6px; transition: background 0.2s; }
  .menu-btn:hover { background: #f1f5f9; }
  .menu-btn span { display: block; height: 2.5px; background: #0f172a; border-radius: 2px; transition: transform 0.25s, opacity 0.25s; width: 100%; }
  .menu-btn.open span:nth-child(1) { transform: translateY(7.5px) rotate(45deg); }
  .menu-btn.open span:nth-child(2) { opacity: 0; }
  .menu-btn.open span:nth-child(3) { transform: translateY(-7.5px) rotate(-45deg); }

  /* スライドメニュー */
  .menu { position: fixed; top: 0; left: -280px; width: 260px; height: 100%; box-sizing: border-box; background: #ffffff; box-shadow: 4px 0 16px rgba(15,23,42,0.1); padding: 72px 0 24px; transition: left 0.25s ease; z-index: 15; overflow-y: auto; }
  .menu.open { left: 0; }
  .menu a { display: flex; justify-content: space-between; align-items: center; padding: 14px 20px; color: #1e293b; font-size: 0.92rem; font-weight: 600; text-decoration: none; border-bottom: 1px solid #f1f5f9; }
  .menu a:hover { background: #fffbeb; color: #b45309; }
  .menu-section-spacer { height: 12px; background: #f8fafc; border-bottom: 1px solid #e2e8f0; }
  .menu-label { display: flex; justify-content: space-between; align-items: center; padding: 14px 20px; font-size: 0.82rem; font-weight: bold; color: #475569; background: #f8fafc; border-bottom: 1px solid #e2e8f0; cursor: pointer; user-select: none; }
  .menu-label::after { content: '▼'; font-size: 0.65rem; color: #64748b; transition: transform 0.2s; }
  .menu-label.active::after { transform: rotate(180deg); }
  .menu-child { display: none; background: #ffffff; }
  .menu-child.active { display: block; }
  .menu-child a { padding-left: 32px; font-weight: normal; }
  .overlay { display: none; position: fixed; inset: 0; background: rgba(15,23,42,0.35); z-index: 10; }
  .overlay.open { display: block; }

  /* メイン */
  .container { max-width: 960px; margin: 0 auto; padding: 32px 20px 60px; }

  .hero-box { background: linear-gradient(135deg, #eff6ff 0%, #f0f9ff 100%); padding: 32px 28px; border-radius: 12px; border: 1px solid #bae6fd; margin-bottom: 36px; display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 20px; }
  .hero-text h1 { margin: 0 0 8px; font-size: 1.45rem; color: #0f172a; }
  .hero-text p { margin: 0; font-size: 0.95rem; color: #334155; }
  .ec-link-btn { display: inline-block; padding: 14px 28px; background: #f59e0b; color: #ffffff; font-size: 1rem; font-weight: bold; text-decoration: none; border-radius: 8px; box-shadow: 0 2px 6px rgba(245,158,11,0.35); transition: background 0.2s, transform 0.1s; white-space: nowrap; }
  .ec-link-btn:hover { background: #d97706; transform: translateY(-1px); }

  .section-header { margin: 44px 0 16px; padding-left: 12px; border-left: 4px solid #f59e0b; }
  .section-header h2 { margin: 0; font-size: 1.15rem; color: #0f172a; }
  .section-header p { margin: 4px 0 0; font-size: 0.88rem; color: #64748b; }
  .section-header.risk { border-left-color: #ef4444; }

  /* 概要 */
  .overview-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 10px; padding: 20px 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 18px; }
  .overview-item .label { font-size: 0.8rem; font-weight: bold; color: #64748b; margin-bottom: 4px; }
  .overview-item .value { font-size: 0.95rem; color: #0f172a; }

  /* 課題カード */
  .issue-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 16px; }
  .issue-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 10px; padding: 18px 20px; display: flex; flex-direction: column; justify-content: space-between; }
  .issue-badge { align-self: flex-start; font-size: 0.75rem; font-weight: bold; color: #0369a1; background: #e0f2fe; padding: 2px 8px; border-radius: 4px; margin-bottom: 8px; }
  .issue-voice { font-size: 0.88rem; color: #475569; background: #f8fafc; padding: 10px 12px; border-radius: 6px; border-left: 3px solid #94a3b8; margin-bottom: 12px; }
  .issue-solution { font-size: 0.93rem; font-weight: bold; color: #0f172a; margin-top: auto; }
  .issue-solution span { color: #d97706; margin-right: 4px; }

  /* リスク */
  .security-badge { align-self: flex-start; font-size: 0.75rem; font-weight: bold; color: #b91c1c; background: #fee2e2; padding: 2px 8px; border-radius: 4px; margin-bottom: 8px; }
  .security-voice { font-size: 0.88rem; color: #7f1d1d; background: #fef2f2; padding: 10px 12px; border-radius: 6px; border-left: 3px solid #ef4444; margin-bottom: 12px; }
  .security-card .issue-solution span { color: #dc2626; }

  /* 技術 */
  .tech-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 10px; padding: 20px 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 18px; }
  .tech-group h4 { margin: 0 0 8px; font-size: 0.85rem; color: #64748b; }
  .tech-tags { display: flex; flex-wrap: wrap; gap: 6px; }
  .tech-tag { font-size: 0.82rem; font-weight: 600; color: #1e293b; background: #f1f5f9; padding: 4px 10px; border-radius: 6px; border: 1px solid #cbd5e1; }

  @media (max-width: 600px) {
    .hero-box { padding: 24px 20px; }
    .ec-link-btn { width: 100%; text-align: center; box-sizing: border-box; }
  }
</style>
</head>
<body>

<header class="site-header">
  <div class="header-left">
    <button class="menu-btn" id="menuBtn" aria-label="メニューを開く">
      <span></span><span></span><span></span>
    </button>
    <div class="title">マルシェオンライン 開発ポータル</div>
  </div>
</header>

<nav class="menu" id="menu">
  <a href="/marche/works/">チーム全体の進捗 <span>→</span></a>
  <a href="https://miragedecoy0217-cmd.github.io/marche-online/" target="_blank" rel="noopener">プロジェクト計画書 <span>↗</span></a>
  <a href="https://miragedecoy0217-cmd.github.io/marche-online/wbs.html" target="_blank" rel="noopener">WBS（作業分解構造） <span>↗</span></a>

  <div class="menu-section-spacer"></div>

  <div class="menu-label js-accordion-toggle">個人の進捗＆成果物</div>
  <div class="menu-child">
    <a href="/marche/Nishizono/">西園</a>
    <a href="/marche/Teramoto/">寺本</a>
    <a href="/marche/Inoue/">井上</a>
  </div>

  <div class="menu-label js-accordion-toggle">個人ページ</div>
  <div class="menu-child">
    <a href="https://infinityfree.io" target="_blank" rel="noopener">西園のページ <span>↗</span></a>
    <a href="http://172.16.1" target="_blank" rel="noopener">寺本のページ <span>↗</span></a>
    <a href="/inoue/">井上のページ</a>
  </div>
</nav>
<div class="overlay" id="overlay"></div>

<main class="container">

  <!-- ヒーロー -->
  <section class="hero-box">
    <div class="hero-text">
      <h1>マルシェオンライン ECサイト刷新プロジェクト</h1>
      <p>制作中のECサイト本体と、現場の課題・セキュリティ対策をまとめています。</p>
    </div>
    <a href="/marche-online/" class="ec-link-btn">ECサイトのトップへ →</a>
  </section>

  <!-- クライアント概要 -->
  <div class="section-header">
    <h2>クライアント背景・プロジェクト概要</h2>
  </div>
  <div class="overview-box">
    <div class="overview-item">
      <div class="label">運営会社（架空）</div>
      <div class="value">マルシェオンライン株式会社（従業員30名）</div>
    </div>
    <div class="overview-item">
      <div class="label">事業内容</div>
      <div class="value">食品・日用品を中心としたECサイト運営</div>
    </div>
    <div class="overview-item">
      <div class="label">刷新の背景</div>
      <div class="value">顧客増加により既存システム（PHP製）が限界</div>
    </div>
  </div>

  <!-- 7つの課題 -->
  <div class="section-header">
    <h2>現場の7つの課題と解決アプローチ（工夫した点）</h2>
    <p>各部署の声から課題を整理し、システムで解決しました。</p>
  </div>
  <div class="issue-grid">
    <div class="issue-card">
      <span class="issue-badge">① 在庫担当</span>
      <div class="issue-voice">「商品が増えすぎて、在庫管理がExcelではもう限界なんです…」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
    <div class="issue-card">
      <span class="issue-badge">② インフラ担当</span>
      <div class="issue-voice">「セール時にアクセスが増えると、サーバが落ちてしまうんですよね」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
    <div class="issue-card">
      <span class="issue-badge">③ 管理担当</span>
      <div class="issue-voice">「PCの画面前で長時間作業するので、事務スタッフ向けに見やすい管理画面にしてほしいです」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
    <div class="issue-card">
      <span class="issue-badge">④ 開発担当</span>
      <div class="issue-voice">「レビュー機能を付けたいって話は前からあるのに、古いシステムで実装できないんですよ」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
    <div class="issue-card">
      <span class="issue-badge">⑤ サポート担当</span>
      <div class="issue-voice">「お客様から“印刷したときに商品ページがきれいに出ない”ってよく言われるんです」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
    <div class="issue-card">
      <span class="issue-badge">⑥ マーケティング担当</span>
      <div class="issue-voice">「売上データを分析したいのに、毎朝CSVを手作業で集計してる状態です……」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
    <div class="issue-card">
      <span class="issue-badge">⑦ 営業担当</span>
      <div class="issue-voice">「決済画面の操作が複雑で、PCに不慣れなお客様が途中で離脱してしまって困っています」</div>
      <div class="issue-solution"><span>▶今後掲載します</span></div>
    </div>
  </div>


  <!-- 使用技術 -->
  <div class="section-header">
    <h2>使用技術・開発環境</h2>
  </div>
  <div class="tech-box">
    <div class="tech-group">
      <h4>サーバー / インフラ</h4>
      <div class="tech-tags">
        <span class="tech-tag">AlmaLinux</span>
        <span class="tech-tag">Apache</span>
        <span class="tech-tag">Tomcat</span>
      </div>
    </div>
    <div class="tech-group">
      <h4>データベース</h4>
      <div class="tech-tags">
        <span class="tech-tag">PostgreSQL</span>
      </div>
    </div>
    <div class="tech-group">
      <h4>フロントエンド</h4>
      <div class="tech-tags">
        <span class="tech-tag">CSS（@media print）</span>
      </div>
    </div>
    <div class="tech-group">
      <h4>セキュリティ</h4>
      <div class="tech-tags">
        <span class="tech-tag">HTTPS（SSL/TLS）</span>
      </div>
    </div>
    <div class="tech-group">
      <h4>開発管理</h4>
      <div class="tech-tags">
        <span class="tech-tag">Git / GitHub</span>
      </div>
    </div>
  今後確定したものを掲載します。
</div>

</main>

<script>
  const btn = document.getElementById("menuBtn");
  const menu = document.getElementById("menu");
  const overlay = document.getElementById("overlay");
  function toggleMenu() {
    btn.classList.toggle("open");
    menu.classList.toggle("open");
    overlay.classList.toggle("open");
  }
  btn.addEventListener("click", toggleMenu);
  overlay.addEventListener("click", toggleMenu);
  document.querySelectorAll(".js-accordion-toggle").forEach(function (toggle) {
    toggle.addEventListener("click", function () {
      toggle.classList.toggle("active");
      toggle.nextElementSibling.classList.toggle("active");
    });
  });
</script>
</body>
</html>
