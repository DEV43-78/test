<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Admin Panel | ShortEarn</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>

  <style>
    :root{
      --pri:#003973;
      --pri2:#2563eb;
      --bg:#0b1220;
      --card: rgba(255,255,255,.08);
      --stroke: rgba(255,255,255,.12);
      --text:#e5e7eb;
      --muted:#a3a3a3;
      --good:#10b981;
      --warn:#f59e0b;
      --bad:#ef4444;
      --shadow: 0 18px 50px rgba(0,0,0,.35);
    }

    *{box-sizing:border-box}
    body{
      margin:0;
      font-family: ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
      background:
        radial-gradient(1200px 600px at 15% 10%, rgba(37,99,235,.35), transparent 60%),
        radial-gradient(900px 500px at 90% 20%, rgba(16,185,129,.25), transparent 55%),
        radial-gradient(900px 500px at 70% 90%, rgba(245,158,11,.18), transparent 55%),
        linear-gradient(180deg, #070b14 0%, #0b1220 60%, #090f1b 100%);
      color:var(--text);
      padding:22px;
    }

    .container{max-width:1200px;margin:0 auto}
    .topbar{
      display:flex; gap:12px; flex-wrap:wrap;
      align-items:center; justify-content:space-between;
      margin-bottom:14px;
    }
    .title{
      display:flex; align-items:center; gap:10px;
      font-weight:800; letter-spacing:.2px;
      font-size:20px;
    }
    .pill{
      padding:6px 10px; border-radius:999px;
      background:rgba(37,99,235,.15);
      border:1px solid rgba(37,99,235,.22);
      color:#c7d2fe; font-size:12px;
    }

    .grid{
      display:grid; gap:12px;
      grid-template-columns: 1fr;
    }
    @media(min-width:980px){
      .grid{ grid-template-columns: 1.1fr 1.9fr; }
    }

    .card{
      background: var(--card);
      border: 1px solid var(--stroke);
      border-radius: 16px;
      box-shadow: var(--shadow);
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      padding:16px;
    }

    .kpis{
      display:grid; gap:10px;
      grid-template-columns: repeat(2, 1fr);
    }
    @media(min-width:700px){
      .kpis{ grid-template-columns: repeat(4, 1fr); }
    }
    .kpi{
      padding:12px;
      border-radius:14px;
      border:1px solid rgba(255,255,255,.10);
      background: rgba(255,255,255,.06);
    }
    .kpi .label{font-size:12px;color:var(--muted);margin-bottom:6px}
    .kpi .value{font-size:18px;font-weight:800}

    .row{display:flex; gap:10px; flex-wrap:wrap; align-items:center}
    .spacer{flex:1}
    .muted{color:var(--muted); font-size:12px}

    input, select, button{
      padding:10px 12px;
      border-radius: 12px;
      border:1px solid rgba(255,255,255,.14);
      background: rgba(255,255,255,.06);
      color:var(--text);
      outline:none;
      font-size:14px;
    }
    input::placeholder{color:rgba(229,231,235,.55)}
    button{
      cursor:pointer;
      border:1px solid rgba(37,99,235,.35);
      background: linear-gradient(135deg, rgba(37,99,235,.95), rgba(0,57,115,.95));
      box-shadow: 0 12px 26px rgba(37,99,235,.22);
      font-weight:700;
    }
    button.secondary{
      background: rgba(255,255,255,.06);
      border:1px solid rgba(255,255,255,.16);
      box-shadow:none;
      font-weight:600;
    }
    button.ghost{
      background: transparent;
      border:1px solid rgba(255,255,255,.18);
      box-shadow:none;
      font-weight:600;
    }
    button.danger{
      background: linear-gradient(135deg, rgba(239,68,68,.95), rgba(153,27,27,.95));
      border-color: rgba(239,68,68,.35);
      box-shadow: 0 12px 26px rgba(239,68,68,.18);
    }
    button:disabled{opacity:.55; cursor:not-allowed}

    .tabs{
      display:flex; gap:8px; flex-wrap:wrap;
      padding:6px;
      border-radius: 999px;
      background: rgba(255,255,255,.06);
      border:1px solid rgba(255,255,255,.12);
      width:max-content;
    }
    .tabs button{
      border-radius:999px;
      padding:9px 12px;
      border:1px solid transparent;
      background:transparent;
      box-shadow:none;
      color:rgba(229,231,235,.85);
    }
    .tabs button.active{
      background: linear-gradient(135deg, rgba(37,99,235,.95), rgba(0,57,115,.95));
      border-color: rgba(37,99,235,.35);
      color:#fff;
    }

    .filters{
      display:flex; gap:8px; flex-wrap:wrap;
      margin-top:10px;
    }
    .chip{
      padding:8px 10px;
      border-radius:999px;
      border:1px solid rgba(255,255,255,.14);
      background: rgba(255,255,255,.05);
      color: rgba(229,231,235,.88);
      cursor:pointer;
      user-select:none;
      font-size:13px;
    }
    .chip.active{
      border-color: rgba(37,99,235,.55);
      background: rgba(37,99,235,.18);
      color:#c7d2fe;
    }

    .tableWrap{
      overflow:auto;
      border-radius: 16px;
      border:1px solid rgba(255,255,255,.10);
      background: rgba(255,255,255,.04);
    }
    table{width:100%; border-collapse:collapse; min-width: 880px;}
    th,td{
      padding:12px 12px;
      border-bottom:1px solid rgba(255,255,255,.08);
      text-align:left;
      vertical-align: top;
      font-size:13px;
    }
    th{
      position: sticky; top:0;
      background: rgba(15,23,42,.7);
      backdrop-filter: blur(8px);
      font-weight:700;
      color: rgba(229,231,235,.9);
    }
    pre{
      margin:0;
      white-space:pre-wrap;
      word-break:break-word;
      font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
      font-size:12px;
      color: rgba(229,231,235,.92);
    }

    .tag{
      display:inline-flex; align-items:center; gap:6px;
      padding:5px 10px;
      border-radius:999px;
      font-size:12px;
      border:1px solid rgba(255,255,255,.14);
      background: rgba(255,255,255,.06);
    }
    .dot{width:8px;height:8px;border-radius:99px;display:inline-block}
    .pending .dot{background:var(--warn)}
    .done .dot{background:var(--good)}
    .cancelled .dot{background:var(--bad)}

    .rightTools{
      display:flex; gap:8px; flex-wrap:wrap; align-items:center;
    }
    .search{min-width: 240px; flex: 1}
    .mini{font-size:12px; padding:9px 10px}

    .split{
      display:grid; gap:10px;
      grid-template-columns: 1fr;
    }
    @media(min-width:980px){ .split{ grid-template-columns: 1fr; } }

    .hint{
      margin-top:8px;
      padding:10px 12px;
      border-radius: 12px;
      border:1px dashed rgba(255,255,255,.18);
      background: rgba(255,255,255,.04);
      color: rgba(229,231,235,.78);
      font-size:12px;
      line-height: 1.4;
    }
    code{background:rgba(255,255,255,.08); padding:2px 6px; border-radius:8px; border:1px solid rgba(255,255,255,.12)}
  </style>
</head>

<body>
  <div class="container">

    <div class="topbar">
      <div class="title">👨‍💼 Admin Panel <span class="pill">ShortEarn • Withdrawals</span></div>
      <div class="row">
        <span class="muted">System Total Balance:</span>
        <span style="font-weight:900;font-size:18px">₹<span id="systemBalance">0</span></span>
      </div>
    </div>

    <!-- KPIs + Search -->
    <div class="card">
      <div class="row" style="align-items:flex-start">
        <div style="flex:1; min-width:260px">
          <div class="kpis">
            <div class="kpi">
              <div class="label">Pending Requests</div>
              <div class="value" id="kpiPendingCount">0</div>
            </div>
            <div class="kpi">
              <div class="label">Pending Amount</div>
              <div class="value">₹<span id="kpiPendingAmount">0</span></div>
            </div>
            <div class="kpi">
              <div class="label">Done Amount</div>
              <div class="value">₹<span id="kpiDoneAmount">0</span></div>
            </div>
            <div class="kpi">
              <div class="label">Cancelled</div>
              <div class="value" id="kpiCancelledCount">0</div>
            </div>
          </div>

          <div class="filters">
            <div class="chip active" data-filter="pending">Pending</div>
            <div class="chip" data-filter="done">Done</div>
            <div class="chip" data-filter="cancelled">Cancelled</div>
            <div class="chip" data-filter="all">All</div>
          </div>
        </div>

        <div class="rightTools" style="flex:1; min-width:260px; justify-content:flex-end">
          <input id="searchBox" class="search" placeholder="Search (email / method / status / date / amount)"/>
          <select id="sortBy" class="mini" title="Sort">
            <option value="date_desc">Newest</option>
            <option value="date_asc">Oldest</option>
            <option value="amt_desc">Amount High</option>
            <option value="amt_asc">Amount Low</option>
          </select>
          <button id="btnExport" class="secondary mini" title="Export CSV">Export</button>
        </div>
      </div>
      <div class="muted" style="margin-top:10px">
        * Smart management: quick filters + sort + export + KPI dashboard
      </div>
    </div>

    <div class="grid">
      <!-- Left: User Balance -->
      <div class="card">
        <h3 style="margin:0 0 10px">Manage User Balance</h3>

        <div class="muted" style="margin-bottom:6px">Select User</div>
        <select id="emailDropdown" style="width:100%"></select>

        <div class="hint">
          Dropdown में keys दिखेंगी; अगर <code>users/{key}/profile/email</code> मौजूद है तो वही label दिखेगा।
        </div>

        <div style="margin-top:12px">
          <div class="row" style="justify-content:space-between">
            <div><span class="muted">User Total Available:</span> <b>₹<span id="userBalance">0</span></b></div>
            <button id="btnRefresh" class="ghost mini" title="Refresh Users">Refresh</button>
          </div>
        </div>

        <div class="row" style="margin-top:10px">
          <input id="newBalance" type="number" placeholder="Set Total Available (₹)" style="flex:1; min-width:180px;">
          <button id="btnUpdate">Update Balance</button>
        </div>

        <div class="muted" style="margin-top:8px">
          Tip: Balance update path → <code>users/{key}/withdrawals/totalavailable</code>
        </div>
      </div>

      <!-- Right: Tables -->
      <div class="card">
        <div class="row" style="justify-content:space-between; align-items:center">
          <h3 style="margin:0">Withdrawal Management</h3>

          <div class="tabs">
            <button id="btnRequests" class="active">Requests</button>
            <button id="btnHistory">History</button>
          </div>
        </div>

        <div id="sectionRequests" style="margin-top:12px">
          <div class="tableWrap">
            <table>
              <thead>
                <tr>
                  <th>Email</th>
                  <th>Method</th>
                  <th>Amount</th>
                  <th>Date</th>
                  <th>Status</th>
                  <th>Details</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody id="requestsTable"></tbody>
            </table>
          </div>
        </div>

        <div id="sectionHistory" style="margin-top:12px; display:none">
          <div class="row" style="margin-bottom:10px">
            <span class="muted">* History में Done/Cancelled दिखेगा (filter/search apply होगा)</span>
            <div class="spacer"></div>
            <button id="toggleAllInHistory" class="secondary mini" title="Include Pending in History">Include Pending</button>
          </div>

          <div class="tableWrap">
            <table>
              <thead>
                <tr>
                  <th>Email</th>
                  <th>Method</th>
                  <th>Amount</th>
                  <th>Date</th>
                  <th>Status</th>
                  <th>Details</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody id="historyTable"></tbody>
            </table>
          </div>
        </div>

      </div>
    </div>

  </div>

  <script type="module">
    import { initializeApp } from "https://www.gstatic.com/firebasejs/10.12.2/firebase-app.js";
    import { getDatabase, ref, get, set, update } from "https://www.gstatic.com/firebasejs/10.12.2/firebase-database.js";

    const firebaseConfig = {
      apiKey: "AIzaSyAt5cUIs3fCKigH0aRZvPWBKMaxkUOH1Zk",
      authDomain: "link-shortner-project-2aed0.firebaseapp.com",
      databaseURL: "https://link-shortner-project-2aed0-default-rtdb.asia-southeast1.firebasedatabase.app",
      projectId: "link-shortner-project-2aed0",
      storageBucket: "link-shortner-project-2aed0.firebasestorage.app",
      messagingSenderId: "984742490311",
      appId: "1:984742490311:web:90c0b870b690b7dd558ee2",
      measurementId: "G-P70DH8GPKC"
    };

    const app = initializeApp(firebaseConfig);
    const db = getDatabase(app);

    // UI refs
    const systemBalanceEl = document.getElementById("systemBalance");
    const emailDropdown   = document.getElementById("emailDropdown");
    const userBalanceEl   = document.getElementById("userBalance");
    const newBalanceEl    = document.getElementById("newBalance");
    const btnUpdate       = document.getElementById("btnUpdate");
    const btnRefresh      = document.getElementById("btnRefresh");

    const btnRequests     = document.getElementById("btnRequests");
    const btnHistory      = document.getElementById("btnHistory");
    const sectionRequests = document.getElementById("sectionRequests");
    const sectionHistory  = document.getElementById("sectionHistory");

    const requestsTable   = document.getElementById("requestsTable");
    const historyTable    = document.getElementById("historyTable");

    const searchBox       = document.getElementById("searchBox");
    const toggleAllInHistory = document.getElementById("toggleAllInHistory");
    const sortBy          = document.getElementById("sortBy");
    const btnExport       = document.getElementById("btnExport");

    const kpiPendingCount = document.getElementById("kpiPendingCount");
    const kpiPendingAmount= document.getElementById("kpiPendingAmount");
    const kpiDoneAmount   = document.getElementById("kpiDoneAmount");
    const kpiCancelledCount = document.getElementById("kpiCancelledCount");

    let usersMeta = {};
    let allRows   = [];
    let includePendingInHistory = false;

    // filters
    let statusFilter = "pending"; // default
    const chips = Array.from(document.querySelectorAll(".chip"));
    chips.forEach(ch => {
      ch.addEventListener("click", () => {
        chips.forEach(x => x.classList.remove("active"));
        ch.classList.add("active");
        statusFilter = ch.dataset.filter;
        renderTables();
      });
    });

    // helpers
    const safeNum = (v) => Number.isFinite(Number(v)) ? Number(v) : 0;

    const parseDate = (d) => {
      // Accept ISO, or "YYYY-MM-DD", or any Date-parsable string
      const dt = new Date(d);
      const t = dt.getTime();
      return Number.isFinite(t) ? t : 0;
    };

    const prettyDetails = (details) => {
      if (!details) return "-";
      if (typeof details === "string") return details;
      const parts = [];
      if (details.upi) parts.push(`UPI: ${details.upi}`);
      if (details.wallet) parts.push(`Wallet: ${details.wallet}`);
      if (details.accountNumber) parts.push(`A/c: ${details.accountNumber}`);
      if (details.ifsc) parts.push(`IFSC: ${details.ifsc}`);
      if (details.name) parts.push(`Name: ${details.name}`);
      if (details.note) parts.push(`Note: ${details.note}`); // optional reason/note
      return parts.length ? parts.join("\n") : JSON.stringify(details, null, 2);
    };

    const tag = (stRaw) => {
      const st = String(stRaw || "Pending");
      const key = st.toLowerCase();
      const cls = key === "done" ? "done" : key === "cancelled" ? "cancelled" : "pending";
      const label = st;
      return `<span class="tag ${cls}"><span class="dot"></span>${label}</span>`;
    };

    const showTab = (name) => {
      const req = name === "requests";
      btnRequests.classList.toggle("active", req);
      btnHistory.classList.toggle("active", !req);
      sectionRequests.style.display = req ? "block" : "none";
      sectionHistory.style.display  = req ? "none"  : "block";
    };
    btnRequests.addEventListener("click", () => showTab("requests"));
    btnHistory.addEventListener("click",  () => showTab("history"));

    async function loadUsers() {
      const snap = await get(ref(db, "users"));
      emailDropdown.innerHTML = "";
      usersMeta = {};
      let systemTotal = 0;

      if (!snap.exists()) {
        systemBalanceEl.textContent = "0";
        return;
      }

      const frag = document.createDocumentFragment();
      snap.forEach(userSnap => {
        const emailKey = userSnap.key;
        const label = userSnap.child("profile/email").val() || emailKey;
        const totalavailable = safeNum(userSnap.child("withdrawals/totalavailable").val());
        systemTotal += totalavailable;

        usersMeta[emailKey] = { label, totalavailable };

        const opt = document.createElement("option");
        opt.value = emailKey;
        opt.textContent = `${label} (₹${totalavailable})`;
        frag.appendChild(opt);
      });

      emailDropdown.appendChild(frag);
      systemBalanceEl.textContent = String(systemTotal);

      if (emailDropdown.value) setSelectedUser(emailDropdown.value);
    }

    function setSelectedUser(emailKey) {
      const meta = usersMeta[emailKey] || { totalavailable: 0 };
      userBalanceEl.textContent = String(meta.totalavailable ?? 0);
    }

    emailDropdown.addEventListener("change", () => {
      if (emailDropdown.value) setSelectedUser(emailDropdown.value);
    });

    async function updateBalance() {
      const emailKey = emailDropdown.value;
      const amount = parseFloat(newBalanceEl.value);

      if (!emailKey) return alert("Please select a user.");
      if (!Number.isFinite(amount)) return alert("Enter a valid amount.");

      await set(ref(db, `users/${emailKey}/withdrawals/totalavailable`), amount);

      if (!usersMeta[emailKey]) usersMeta[emailKey] = { label: emailKey, totalavailable: 0 };
      usersMeta[emailKey].totalavailable = amount;

      setSelectedUser(emailKey);
      newBalanceEl.value = "";
      await loadUsers();           // refresh totals + dropdown labels
      alert("Balance updated!");
    }
    btnUpdate.addEventListener("click", updateBalance);
    btnRefresh.addEventListener("click", async () => {
      btnRefresh.disabled = true;
      await loadUsers();
      await loadAllWithdrawals();
      btnRefresh.disabled = false;
    });

    async function loadAllWithdrawals() {
      const snap = await get(ref(db, "users"));
      const rows = [];
      if (snap.exists()) {
        snap.forEach(userSnap => {
          const emailKey = userSnap.key;
          const emailLabel = userSnap.child("profile/email").val() || emailKey;
          const hist = userSnap.child("withdrawals/history").val();

          if (hist) {
            Object.entries(hist).forEach(([id, entry]) => {
              rows.push({
                id,
                emailKey,
                emailLabel,
                method: entry?.method || "-",
                amount: safeNum(entry?.amount),
                date: entry?.date || "-",
                status: entry?.status || "Pending",
                details: entry?.details || null
              });
            });
          }
        });
      }

      allRows = rows;
      renderTables();
    }

    function computeKPIs(rows) {
      const pending = rows.filter(r => String(r.status).toLowerCase() === "pending");
      const done = rows.filter(r => String(r.status).toLowerCase() === "done");
      const cancelled = rows.filter(r => String(r.status).toLowerCase() === "cancelled");

      kpiPendingCount.textContent = String(pending.length);
      kpiPendingAmount.textContent = String(pending.reduce((s,r)=>s+safeNum(r.amount),0));
      kpiDoneAmount.textContent = String(done.reduce((s,r)=>s+safeNum(r.amount),0));
      kpiCancelledCount.textContent = String(cancelled.length);
    }

    function getFilteredRows() {
      const term = (searchBox.value || "").toLowerCase().trim();

      const matches = (r) =>
        (r.emailLabel||"").toLowerCase().includes(term) ||
        (r.method||"").toLowerCase().includes(term) ||
        (r.status||"").toLowerCase().includes(term) ||
        (r.date||"").toLowerCase().includes(term) ||
        String(r.amount).toLowerCase().includes(term) ||
        prettyDetails(r.details).toLowerCase().includes(term);

      let filtered = term ? allRows.filter(matches) : allRows.slice();

      // status filter chip
      if (statusFilter !== "all") {
        filtered = filtered.filter(r => String(r.status).toLowerCase() === statusFilter);
      }

      // sort
      const s = sortBy.value;
      filtered.sort((a,b) => {
        const ta = parseDate(a.date), tb = parseDate(b.date);
        if (s === "date_desc") return tb - ta;
        if (s === "date_asc") return ta - tb;
        if (s === "amt_desc") return safeNum(b.amount) - safeNum(a.amount);
        if (s === "amt_asc") return safeNum(a.amount) - safeNum(b.amount);
        return 0;
      });

      return filtered;
    }

    function renderTables() {
      // KPIs should show on all rows (not only current chip), so use allRows
      computeKPIs(allRows);

      const filtered = getFilteredRows();

      // Requests table shows only Pending (smart: regardless chip, requests is pending queue)
      const reqRows = filtered.filter(r => String(r.status).toLowerCase() === "pending");

      // History table shows done/cancelled (or include pending toggle)
      const histRows = filtered.filter(r => {
        if (includePendingInHistory) return true;
        return ["done","cancelled"].includes(String(r.status).toLowerCase());
      });

      requestsTable.innerHTML = reqRows.map(r => {
        const det = prettyDetails(r.details);
        return `
          <tr>
            <td>${escapeHtml(r.emailLabel)}</td>
            <td>${escapeHtml(r.method)}</td>
            <td><b>₹${escapeHtml(String(r.amount))}</b></td>
            <td>${escapeHtml(r.date)}</td>
            <td>${tag(r.status)}</td>
            <td><pre>${escapeHtml(det)}</pre></td>
            <td>
              <div class="row" style="gap:8px">
                <button class="mini" onclick="markDone('${escapeAttr(r.emailKey)}','${escapeAttr(r.id)}')">Mark Done</button>
                <button class="mini danger" onclick="cancelRequest('${escapeAttr(r.emailKey)}','${escapeAttr(r.id)}')">Cancel</button>
              </div>
            </td>
          </tr>
        `;
      }).join("") || `
        <tr><td colspan="7" class="muted" style="padding:16px">No pending requests found.</td></tr>
      `;

      historyTable.innerHTML = histRows.map(r => {
        const det = prettyDetails(r.details);
        const isPending = String(r.status).toLowerCase() === "pending";
        return `
          <tr>
            <td>${escapeHtml(r.emailLabel)}</td>
            <td>${escapeHtml(r.method)}</td>
            <td><b>₹${escapeHtml(String(r.amount))}</b></td>
            <td>${escapeHtml(r.date)}</td>
            <td>${tag(r.status)}</td>
            <td><pre>${escapeHtml(det)}</pre></td>
            <td>
              ${isPending
                ? `<div class="row" style="gap:8px">
                    <button class="mini" onclick="markDone('${escapeAttr(r.emailKey)}','${escapeAttr(r.id)}')">Mark Done</button>
                    <button class="mini danger" onclick="cancelRequest('${escapeAttr(r.emailKey)}','${escapeAttr(r.id)}')">Cancel</button>
                   </div>`
                : `<span class="muted">—</span>`}
            </td>
          </tr>
        `;
      }).join("") || `
        <tr><td colspan="7" class="muted" style="padding:16px">No history found.</td></tr>
      `;
    }

    // Security helpers to prevent HTML injection in table render
    function escapeHtml(str){
      return String(str ?? "")
        .replaceAll("&","&amp;")
        .replaceAll("<","&lt;")
        .replaceAll(">","&gt;")
        .replaceAll('"',"&quot;")
        .replaceAll("'","&#039;");
    }
    function escapeAttr(str){
      // for onclick string args
      return escapeHtml(str).replaceAll("\\","\\\\");
    }

    async function markDone(emailKey, id) {
      const note = prompt("Optional: Add note for this payout (Txn id / remark). Leave blank if none.");
      await update(ref(db, `users/${emailKey}/withdrawals/history/${id}`), {
        status: "Done",
        ...(note ? { details: { ...(allRows.find(x=>x.id===id && x.emailKey===emailKey)?.details || {}), note } } : {})
      });

      alert("Marked as Done!");
      await loadAllWithdrawals();
    }

    async function cancelRequest(emailKey, id) {
      const sure = confirm("Are you sure you want to cancel this request?");
      if (!sure) return;

      const reason = prompt("Optional: Cancel reason (e.g., invalid details / duplicate request).");
      await update(ref(db, `users/${emailKey}/withdrawals/history/${id}`), {
        status: "Cancelled",
        ...(reason ? { details: { ...(allRows.find(x=>x.id===id && x.emailKey===emailKey)?.details || {}), note: `Cancel: ${reason}` } } : {})
      });

      alert("Request Cancelled!");
      await loadAllWithdrawals();
    }

    window.markDone = markDone;
    window.cancelRequest = cancelRequest;

    let searchTimer;
    searchBox.addEventListener("input", () => {
      clearTimeout(searchTimer);
      searchTimer = setTimeout(renderTables, 150);
    });

    sortBy.addEventListener("change", renderTables);

    toggleAllInHistory.addEventListener("click", () => {
      includePendingInHistory = !includePendingInHistory;
      toggleAllInHistory.textContent = includePendingInHistory ? "Only Done/Cancelled" : "Include Pending";
      renderTables();
    });

    btnExport.addEventListener("click", () => {
      const rows = getFilteredRows();
      const header = ["email","method","amount","date","status","details"];
      const csv = [
        header.join(","),
        ...rows.map(r => ([
          r.emailLabel,
          r.method,
          r.amount,
          r.date,
          r.status,
          JSON.stringify(r.details ?? "")
        ]).map(v => `"${String(v).replaceAll('"','""')}"`).join(","))
      ].join("\n");

      const blob = new Blob([csv], { type: "text/csv;charset=utf-8;" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = "withdrawals_export.csv";
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
    });

    // init
    await loadUsers();
    await loadAllWithdrawals();
  </script>
</body>
</html>
