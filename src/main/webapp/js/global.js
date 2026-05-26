/* global.js — share modal, message toasts, friends panel + chat panel */
(function () {
    'use strict';

    /* ── inject CSS ─────────────────────────────────────────────────── */
    var style = document.createElement('style');
    style.textContent = `
    /* page content shrinks as panels open */
    body { transition: margin-right 0.28s cubic-bezier(.4,0,.2,1); }

    /* ── share modal ── */
    #share-overlay {
        display:none;position:fixed;inset:0;background:rgba(0,0,0,.45);
        z-index:1100;align-items:center;justify-content:center;
    }
    #share-overlay.open { display:flex; }
    #share-modal {
        background:#fff;border-radius:16px;width:360px;max-width:92vw;
        box-shadow:0 20px 60px rgba(0,0,0,.25);overflow:hidden;
        animation:g-slideUp .22s ease;
    }
    @keyframes g-slideUp { from{transform:translateY(20px);opacity:0} to{transform:translateY(0);opacity:1} }
    #share-modal .sm-head {
        display:flex;align-items:center;justify-content:space-between;
        padding:16px 20px;border-bottom:1px solid #eee;font-weight:600;font-size:15px;
    }
    #share-modal .sm-close {
        background:none;border:none;font-size:20px;cursor:pointer;color:#999;line-height:1;
    }
    #share-modal .sm-close:hover { color:#333; }
    #share-modal .sm-preview { padding:12px 20px;border-bottom:1px solid #eee; }
    #share-modal .sm-preview img { width:100%;max-height:140px;object-fit:cover;border-radius:10px; }
    #share-modal .sm-msg { padding:12px 20px;border-bottom:1px solid #eee; }
    #share-modal .sm-msg input {
        width:100%;box-sizing:border-box;padding:9px 13px;
        border:1.5px solid #ddd;border-radius:8px;font-size:13px;font-family:inherit;outline:none;
    }
    #share-modal .sm-msg input:focus { border-color:var(--primary,#e8703a); }
    #share-modal .sm-friends { max-height:240px;overflow-y:auto; }
    #share-modal .sm-friend-row {
        display:flex;align-items:center;gap:12px;padding:11px 20px;
        border-bottom:1px solid #f5f5f5;
    }
    #share-modal .sm-friend-avatar {
        width:34px;height:34px;border-radius:50%;
        background:linear-gradient(135deg,var(--primary,#e8703a),#c0540a);
        color:#fff;display:flex;align-items:center;justify-content:center;
        font-weight:700;font-size:14px;flex-shrink:0;
    }
    #share-modal .sm-friend-name { font-size:14px;flex:1; }
    #share-modal .sm-send-btn {
        background:var(--primary,#e8703a);color:#fff;border:none;
        border-radius:20px;padding:5px 14px;font-size:13px;cursor:pointer;
    }
    #share-modal .sm-send-btn:hover { opacity:.85; }
    #share-modal .sm-empty { padding:24px;text-align:center;color:#aaa;font-size:13px; }

    /* ── toasts ── */
    #toast-container {
        position:fixed;bottom:24px;z-index:2000;
        display:flex;flex-direction:column;gap:10px;pointer-events:none;
        /* keep toasts left of any open panels */
        right:24px;transition:right 0.28s cubic-bezier(.4,0,.2,1);
    }
    .g-toast {
        background:#fff;border-radius:12px;padding:14px 18px;
        box-shadow:0 8px 32px rgba(0,0,0,.18);max-width:280px;
        border-left:4px solid var(--primary,#e8703a);
        display:flex;align-items:center;gap:12px;pointer-events:auto;
        animation:g-toastIn .25s ease;cursor:pointer;
    }
    .g-toast.hide { animation:g-toastOut .3s ease forwards; }
    @keyframes g-toastIn  { from{transform:translateX(100%);opacity:0} to{transform:none;opacity:1} }
    @keyframes g-toastOut { to{transform:translateX(120%);opacity:0} }
    .g-toast-avatar {
        width:36px;height:36px;border-radius:50%;flex-shrink:0;
        background:linear-gradient(135deg,var(--primary,#e8703a),#c0540a);
        color:#fff;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:15px;
    }
    .g-toast-body { flex:1;min-width:0; }
    .g-toast-name { font-weight:600;font-size:13px;margin-bottom:2px; }
    .g-toast-text { font-size:12px;color:#777;white-space:nowrap;overflow:hidden;text-overflow:ellipsis; }

    /* ── friends panel (right edge) ── */
    #friends-panel {
        position:fixed;top:0;right:0;width:200px;height:100vh;
        background:#fff;border-left:1px solid #e0e0e0;
        box-shadow:-3px 0 18px rgba(0,0,0,.09);
        display:flex;flex-direction:column;z-index:901;
        transform:translateX(200px);
        transition:transform 0.28s cubic-bezier(.4,0,.2,1);
        overflow:hidden;
    }
    #friends-panel.open { transform:translateX(0); }
    #fp-head {
        padding:0 14px;height:54px;border-bottom:1px solid #eee;
        display:flex;align-items:center;justify-content:space-between;
        font-weight:700;font-size:14px;flex-shrink:0;
    }
    #fp-close {
        background:none;border:none;font-size:20px;cursor:pointer;
        color:#bbb;line-height:1;
    }
    #fp-close:hover { color:#555; }
    #fp-list { flex:1;overflow-y:auto; }
    .fp-row {
        display:flex;align-items:center;gap:8px;padding:10px 14px;
        border-bottom:1px solid #f5f5f5;cursor:pointer;
        transition:background .15s;
    }
    .fp-row:hover { background:#fafafa; }
    .fp-avatar {
        width:34px;height:34px;border-radius:50%;
        background:linear-gradient(135deg,var(--primary,#e8703a),#c0540a);
        color:#fff;display:flex;align-items:center;justify-content:center;
        font-weight:700;font-size:14px;flex-shrink:0;position:relative;
    }
    .fp-badge {
        position:absolute;top:-3px;right:-3px;min-width:15px;height:15px;
        border-radius:8px;background:#e53935;color:#fff;font-size:9px;font-weight:700;
        display:flex;align-items:center;justify-content:center;border:2px solid #fff;padding:0 2px;
    }
    .fp-info { flex:1;min-width:0; }
    .fp-name { font-weight:600;font-size:13px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis; }
    .fp-last { font-size:11px;color:#999;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin-top:1px; }
    .fp-chat-dot {
        width:8px;height:8px;border-radius:50%;
        background:var(--primary,#e8703a);flex-shrink:0;opacity:0;
        transition:opacity .2s;
    }
    .fp-row:hover .fp-chat-dot { opacity:1; }
    .fp-row.active-chat .fp-chat-dot { opacity:1;background:#2e7d32; }
    .fp-shared-btn {
        font-size:15px;text-decoration:none;flex-shrink:0;
        padding:3px 5px;border-radius:6px;color:#aaa;
        transition:color .15s,background .15s;
    }
    .fp-shared-btn:hover { color:var(--primary,#e8703a);background:#f5f5f5; }
    #fp-footer {
        padding:10px 14px;border-top:1px solid #eee;flex-shrink:0;
    }
    #fp-add-btn {
        display:block;text-align:center;padding:8px;border-radius:8px;
        background:var(--primary,#e8703a);color:#fff;text-decoration:none;
        font-size:13px;font-weight:600;transition:opacity .15s;
    }
    #fp-add-btn:hover { opacity:.85; }

    /* ── chat panel (sits left of friends panel) ── */
    #chat-panel {
        position:fixed;top:0;right:200px;width:320px;height:100vh;
        background:#fff;border-left:1px solid #e0e0e0;
        box-shadow:-3px 0 18px rgba(0,0,0,.07);
        display:flex;flex-direction:column;z-index:900;
        transform:translateX(520px);   /* 320(self) + 200(friends) = fully off-screen */
        transition:transform 0.28s cubic-bezier(.4,0,.2,1);
        overflow:hidden;
    }
    #chat-panel.open { transform:translateX(0); }
    #cp-head {
        padding:0 14px;height:54px;border-bottom:1px solid #eee;
        display:flex;align-items:center;gap:10px;flex-shrink:0;
    }
    #cp-back {
        background:none;border:none;cursor:pointer;
        color:var(--primary,#e8703a);font-size:18px;padding:0;line-height:1;
    }
    #cp-back:hover { opacity:.7; }
    #cp-title { font-weight:700;font-size:14px;flex:1;white-space:nowrap;overflow:hidden;text-overflow:ellipsis; }
    #fc-messages {
        flex:1;overflow-y:auto;padding:10px 12px;
        display:flex;flex-direction:column;gap:5px;background:#f7f7f7;
    }
    .fc-row { display:flex;align-items:flex-end;gap:5px; }
    .fc-row.mine { flex-direction:row-reverse; }
    .fc-bubble {
        max-width:195px;padding:7px 11px;
        border-radius:15px;font-size:13px;line-height:1.45;
        word-break:break-word;white-space:pre-wrap;
    }
    .fc-row:not(.mine) .fc-bubble {
        background:#fff;border:1px solid #eee;border-bottom-left-radius:3px;color:#333;
    }
    .fc-row.mine .fc-bubble {
        background:var(--primary,#e8703a);color:#fff;border-bottom-right-radius:3px;
    }
    .fc-bubble.is-image {
        padding:4px !important;background:#fff !important;border:1px solid #eee !important;
    }
    .fc-bubble.is-image img {
        width:155px;height:115px;object-fit:cover;border-radius:8px;display:block;
    }
    .fc-save-btn {
        font-size:11px;padding:2px 8px;margin-top:4px;
        background:#f5f5f5;border:1px solid #ddd;border-radius:10px;
        color:#666;text-decoration:none;display:inline-block;transition:all .15s;
    }
    .fc-save-btn:hover { background:#fce4ec;color:#e53935;border-color:#e53935; }
    .fc-time { font-size:10px;color:#bbb;align-self:flex-end;flex-shrink:0; }
    #fc-input-bar {
        display:flex;gap:7px;padding:9px 12px;
        background:#fff;border-top:1px solid #eee;flex-shrink:0;
    }
    #fc-input {
        flex:1;padding:7px 13px;border:1.5px solid #ddd;border-radius:18px;
        font-size:13px;font-family:inherit;outline:none;background:#f8f8f8;
    }
    #fc-input:focus { border-color:var(--primary,#e8703a);background:#fff; }
    #fc-send {
        width:32px;height:32px;border-radius:50%;
        background:var(--primary,#e8703a);color:#fff;
        border:none;cursor:pointer;display:flex;align-items:center;
        justify-content:center;font-size:13px;flex-shrink:0;
    }
    #fc-send:hover { opacity:.85; }
    `;
    document.head.appendChild(style);

    /* ── inject HTML ─────────────────────────────────────────────────── */
    document.body.insertAdjacentHTML('beforeend', `
    <div id="share-overlay">
      <div id="share-modal">
        <div class="sm-head">
          <span>Share image</span>
          <button class="sm-close" onclick="GlobalUI.closeShare()">&#x2715;</button>
        </div>
        <div class="sm-preview"><img id="sm-img" src="" alt=""></div>
        <div class="sm-msg">
          <input id="sm-msg-input" type="text" placeholder="Add a message (optional)..." maxlength="200">
        </div>
        <div class="sm-friends" id="sm-friends-list"></div>
      </div>
    </div>

    <div id="toast-container"></div>

    <div id="friends-panel">
      <div id="fp-head">
        <span>Friends</span>
        <button id="fp-close" onclick="GlobalUI.closeSidebar()">&#x2715;</button>
      </div>
      <div id="fp-list"></div>
      <div id="fp-footer">
        <a href="Consumer_inputnewFriendId.jsp" id="fp-add-btn">&#43; Add Friend</a>
      </div>
    </div>

    <div id="chat-panel">
      <div id="cp-head">
        <button id="cp-back" onclick="GlobalUI.closeChat()" title="Close chat">&#8592;</button>
        <span id="cp-title"></span>
      </div>
      <div id="fc-messages"></div>
      <div id="fc-input-bar">
        <input id="fc-input" type="text" placeholder="Type a message..." maxlength="500" autocomplete="off">
        <button id="fc-send" onclick="GlobalUI.sendChat()">&#x27A4;</button>
      </div>
    </div>
    `);

    /* ── state ───────────────────────────────────────────────────────── */
    var currentImageId = null;
    var friends        = [];
    var lastInboxId    = parseInt(localStorage.getItem('g_lastInboxId') || '0');
    var unreadCounts   = (function() {
        try { return JSON.parse(localStorage.getItem('g_unreadCounts') || '{}'); } catch(e) { return {}; }
    })();
    var friendLastMsg  = {};
    var chatFriendId   = 0;
    var chatLastId     = 0;
    var chatPollTimer  = null;
    var sidebarOpen    = false;
    var chatOpen       = false;
    var myId           = parseInt(getCookie('consumerId')) || 0;
    var myConsumerId   = getCookie('consumerId') || '';

    function getCookie(name) {
        var pairs = document.cookie.split(';');
        for (var i = 0; i < pairs.length; i++) {
            var p = pairs[i].trim().split('=');
            if (p[0] === name) return decodeURIComponent(p.slice(1).join('='));
        }
        return null;
    }

    function updateBodyMargin() {
        var w = 0;
        if (sidebarOpen) w += 200;
        if (chatOpen)    w += 320;
        document.body.style.marginRight = w ? w + 'px' : '';
        // keep toasts inside visible area
        var tc = document.getElementById('toast-container');
        if (tc) tc.style.right = (w + 24) + 'px';
    }

    /* ── friends data ────────────────────────────────────────────────── */
    function loadFriends(cb) {
        fetch('/foodRetrieval/GetFriendsJsonServlet')
            .then(function(r) { return r.json(); })
            .then(function(data) { friends = data; if (cb) cb(data); })
            .catch(function() { if (cb) cb([]); });
    }
    loadFriends(function() {}); // eager load

    /* ── public API ──────────────────────────────────────────────────── */
    window.GlobalUI = {

        /* share modal */
        openShare: function(imageId, imgSrc) {
            currentImageId = imageId;
            document.getElementById('sm-img').src = imgSrc || '';
            document.getElementById('sm-msg-input').value = '';
            var list = document.getElementById('sm-friends-list');
            list.innerHTML = '<div class="sm-empty">Loading...</div>';
            document.getElementById('share-overlay').classList.add('open');
            loadFriends(function(data) {
                if (!data.length) { list.innerHTML = '<div class="sm-empty">No friends yet</div>'; return; }
                list.innerHTML = data.map(function(f) {
                    return '<div class="sm-friend-row">' +
                        '<div class="sm-friend-avatar">' + (f.name ? f.name[0] : '?') + '</div>' +
                        '<span class="sm-friend-name">' + escHtml(f.name) + '</span>' +
                        '<button class="sm-send-btn" data-fid="' + f.friendId + '" data-fid2="' + f.friendId2 + '">Send</button>' +
                        '</div>';
                }).join('');
            });
        },

        closeShare: function() {
            document.getElementById('share-overlay').classList.remove('open');
        },

        doShare: function(friendId, myId2) {
            var msg = document.getElementById('sm-msg-input').value.trim();
            var params = new URLSearchParams();
            params.append('imageId',   currentImageId);
            params.append('friendId1', friendId);
            params.append('friendId2', myId2);
            if (msg) params.append('message', msg);
            fetch('/foodRetrieval/addShareImageServlet', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: params.toString()
            }).then(function() {
                GlobalUI.closeShare();
                showToastSuccess('Shared successfully!');
            }).catch(function() {
                GlobalUI.closeShare();
                showToastSuccess('Shared!');
            });
        },

        /* friends panel */
        openSidebar: function() {
            sidebarOpen = true;
            renderFriendsList();
            document.getElementById('friends-panel').classList.add('open');
            updateBodyMargin();
        },

        closeSidebar: function() {
            GlobalUI.closeChat();
            sidebarOpen = false;
            document.getElementById('friends-panel').classList.remove('open');
            updateBodyMargin();
        },

        /* chat panel */
        openChat: function(friendId, friendName) {
            chatFriendId = friendId;
            chatLastId   = 0;
            unreadCounts[friendId] = 0;
            localStorage.setItem('g_unreadCounts', JSON.stringify(unreadCounts));
            updateHeaderBadge();

            document.getElementById('cp-title').textContent = friendName || 'Chat';
            document.querySelector('.fp-row.active-chat') &&
                document.querySelector('.fp-row.active-chat').classList.remove('active-chat');
            var activeRow = document.querySelector('.fp-row[data-fid="' + friendId + '"]');
            if (activeRow) activeRow.classList.add('active-chat');

            // show chat panel
            chatOpen = true;
            document.getElementById('chat-panel').classList.add('open');
            updateBodyMargin();

            var area = document.getElementById('fc-messages');
            area.innerHTML = '<div style="text-align:center;color:#ccc;font-size:12px;padding:20px;">Loading…</div>';

            fetch('/foodRetrieval/PollMessagesServlet?friendId=' + friendId + '&afterId=0')
                .then(function(r) { return r.json(); })
                .then(function(msgs) {
                    area.innerHTML = '';
                    if (!msgs.length) {
                        area.innerHTML = '<div style="text-align:center;color:#ccc;font-size:12px;padding:20px;">No messages yet. Say hi!</div>';
                    }
                    msgs.forEach(function(m) {
                        appendChatMsg(m);
                        if (m.messageId > chatLastId) chatLastId = m.messageId;
                    });
                    area.scrollTop = area.scrollHeight;
                    document.getElementById('fc-input').focus();
                });

            stopChatPoll();
            chatPollTimer = setInterval(pollChat, 3000);
        },

        closeChat: function() {
            stopChatPoll();
            chatFriendId = 0;
            chatOpen = false;
            document.getElementById('chat-panel').classList.remove('open');
            var active = document.querySelector('.fp-row.active-chat');
            if (active) active.classList.remove('active-chat');
            updateBodyMargin();
        },

        sendChat: function() {
            var input   = document.getElementById('fc-input');
            var content = input.value.trim();
            if (!content || !chatFriendId) return;
            input.value = '';
            var params = new URLSearchParams();
            params.append('friendId', chatFriendId);
            params.append('content',  content);
            fetch('/foodRetrieval/SendMessageServlet', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: params.toString()
            }).then(function(r) { if (r.ok) pollChat(); });
        }
    };

    /* ── chat internals ─────────────────────────────────────────────── */
    function stopChatPoll() {
        if (chatPollTimer) { clearInterval(chatPollTimer); chatPollTimer = null; }
    }

    function pollChat() {
        if (!chatFriendId) return;
        fetch('/foodRetrieval/PollMessagesServlet?friendId=' + chatFriendId + '&afterId=' + chatLastId)
            .then(function(r) { return r.json(); })
            .then(function(msgs) {
                if (!msgs.length) return;
                var area     = document.getElementById('fc-messages');
                var atBottom = area.scrollHeight - area.scrollTop - area.clientHeight < 60;
                msgs.forEach(function(m) {
                    appendChatMsg(m);
                    if (m.messageId > chatLastId) chatLastId = m.messageId;
                });
                if (atBottom) area.scrollTop = area.scrollHeight;
            })
            .catch(function() {});
    }

    function appendChatMsg(m) {
        var area = document.getElementById('fc-messages');
        var mine = (m.senderId === myId);
        var row  = document.createElement('div');
        row.className = 'fc-row' + (mine ? ' mine' : '');
        var bubbleHtml;
        if (m.imageData) {
            bubbleHtml = '<div class="fc-bubble is-image">' +
                '<img src="' + escAttr(m.imageData) + '" alt="image">' +
                '<a href="/foodRetrieval/consumerAddCollectionsServlet?imageId=' + m.imageRef +
                    '&consumerId=' + myConsumerId + '" class="fc-save-btn">&#9829; Save</a>' +
                '</div>';
        } else {
            bubbleHtml = '<div class="fc-bubble">' + escHtml(m.content) + '</div>';
        }
        row.innerHTML = bubbleHtml + '<div class="fc-time">' + escHtml(m.sentAt || '') + '</div>';
        area.appendChild(row);
    }

    document.getElementById('fc-input').addEventListener('keydown', function(e) {
        if (e.key === 'Enter' && !e.shiftKey) { e.preventDefault(); GlobalUI.sendChat(); }
    });

    /* ── friends list render ────────────────────────────────────────── */
    function renderFriendsList() {
        loadFriends(function(data) {
            var list = document.getElementById('fp-list');
            if (!data.length) {
                list.innerHTML = '<div style="padding:20px;text-align:center;color:#aaa;font-size:12px;">No friends yet</div>';
                return;
            }
            list.innerHTML = data.map(function(f) {
                var badge = (unreadCounts[f.friendId] || 0) > 0
                    ? '<span class="fp-badge">' + unreadCounts[f.friendId] + '</span>' : '';
                var last  = friendLastMsg[f.friendId] ? escHtml(friendLastMsg[f.friendId]) : '';
                var isActive = f.friendId === chatFriendId ? ' active-chat' : '';
                var sharedUrl = '/foodRetrieval/friendShareImageServlet?friendId1=' + f.friendId +
                    '&friendId2=' + myConsumerId + '&friendName=' + encodeURIComponent(f.name || '');
                var avatarInner = f.avatar
                    ? '<img src="' + escAttr(f.avatar) + '" style="width:34px;height:34px;border-radius:50%;object-fit:cover;display:block;">'
                    : (f.name ? f.name[0] : '?');
                return '<div class="fp-row' + isActive + '" data-fid="' + f.friendId + '" data-name="' + escHtml(f.name) + '">' +
                    '<div class="fp-avatar">' + avatarInner + badge + '</div>' +
                    '<div class="fp-info">' +
                        '<div class="fp-name">' + escHtml(f.name) + '</div>' +
                        (last ? '<div class="fp-last">' + last + '</div>' : '') +
                    '</div>' +
                    '<a class="fp-shared-btn" href="' + sharedUrl + '" title="Shared Images">&#128247;</a>' +
                    '</div>';
            }).join('');
        });
    }

    /* click on a friend row opens chat (skip if clicking the shared-images link) */
    document.getElementById('fp-list').addEventListener('click', function(e) {
        if (e.target.closest('.fp-shared-btn')) return;
        var row = e.target.closest('.fp-row[data-fid]');
        if (!row) return;
        GlobalUI.openChat(parseInt(row.getAttribute('data-fid')), row.getAttribute('data-name') || 'Friend');
    });

    /* send button in share modal */
    document.getElementById('sm-friends-list').addEventListener('click', function(e) {
        var btn = e.target.closest('.sm-send-btn');
        if (!btn) return;
        GlobalUI.doShare(parseInt(btn.getAttribute('data-fid')), parseInt(btn.getAttribute('data-fid2')));
    });

    document.getElementById('share-overlay').addEventListener('click', function(e) {
        if (e.target === this) GlobalUI.closeShare();
    });

    /* ── inbox polling ──────────────────────────────────────────────── */
    function pollInbox() {
        fetch('/foodRetrieval/CheckNewMessagesServlet?afterId=' + lastInboxId)
            .then(function(r) { return r.json(); })
            .then(function(msgs) {
                msgs.forEach(function(m) {
                    if (m.messageId > lastInboxId) {
                        lastInboxId = m.messageId;
                        localStorage.setItem('g_lastInboxId', lastInboxId);
                    }
                    friendLastMsg[m.senderId] = m.imageData ? '📷 Image' : m.content;

                    var isCurrent = sidebarOpen && chatOpen && chatFriendId === m.senderId;
                    if (!isCurrent) {
                        unreadCounts[m.senderId] = (unreadCounts[m.senderId] || 0) + 1;
                        localStorage.setItem('g_unreadCounts', JSON.stringify(unreadCounts));
                        showMessageToast(m);
                    }
                });
                if (sidebarOpen && !chatOpen) renderFriendsList();
                updateHeaderBadge();
            })
            .catch(function() {});
    }

    function showMessageToast(m) {
        var text  = m.imageData ? '📷 Shared an image' : m.content;
        var toast = document.createElement('div');
        toast.className = 'g-toast';
        toast.innerHTML =
            '<div class="g-toast-avatar">' + (m.senderName ? m.senderName[0] : '?') + '</div>' +
            '<div class="g-toast-body">' +
                '<div class="g-toast-name">' + escHtml(m.senderName || '') + '</div>' +
                '<div class="g-toast-text">' + escHtml(text) + '</div>' +
            '</div>';
        toast.onclick = function() {
            if (!sidebarOpen) GlobalUI.openSidebar();
            GlobalUI.openChat(m.senderId, m.senderName || 'Friend');
            dismissToast(toast);
        };
        document.getElementById('toast-container').appendChild(toast);
        setTimeout(function() { dismissToast(toast); }, 5000);
    }

    function dismissToast(t) {
        t.classList.add('hide');
        setTimeout(function() { if (t.parentNode) t.remove(); }, 350);
    }

    function showToastSuccess(msg) {
        var toast = document.createElement('div');
        toast.className = 'g-toast';
        toast.style.borderLeftColor = '#2e7d32';
        toast.innerHTML = '<div class="g-toast-avatar" style="background:#2e7d32;">&#10003;</div>' +
            '<div class="g-toast-body"><div class="g-toast-name">' + escHtml(msg) + '</div></div>';
        document.getElementById('toast-container').appendChild(toast);
        setTimeout(function() { dismissToast(toast); }, 3000);
    }

    function updateHeaderBadge() {
        var total = Object.values(unreadCounts).reduce(function(a, b) { return a + b; }, 0);
        var btn   = document.querySelector('.header-icon-btn[href*="friendListServlet"]');
        if (!btn) return;
        var badge = btn.querySelector('.notif-badge');
        if (total > 0) {
            if (!badge) {
                badge = document.createElement('span');
                badge.className = 'notif-badge';
                badge.style.cssText = 'position:absolute;top:-4px;right:-4px;min-width:16px;height:16px;' +
                    'border-radius:8px;background:#e53935;color:#fff;font-size:10px;font-weight:700;' +
                    'display:flex;align-items:center;justify-content:center;' +
                    'border:2px solid var(--nav-bg,#1E1E2E);padding:0 3px;';
                btn.style.position = 'relative';
                btn.appendChild(badge);
            }
            badge.textContent = total > 99 ? '99+' : total;
        } else if (badge) {
            badge.remove();
        }
    }

    /* ── global click interceptors ───────────────────────────────────── */
    document.addEventListener('click', function(e) {
        var link = e.target.closest('a[href*="consumerChooseFriendServlet"]');
        if (!link) return;
        e.preventDefault();
        var m = link.getAttribute('href').match(/imageId=(\d+)/);
        if (!m) return;
        var card = link.closest('.image-card, .image-item');
        var img  = card ? card.querySelector('img') : null;
        GlobalUI.openShare(m[1], img ? img.src : '');
    });

    document.addEventListener('click', function(e) {
        var btn = e.target.closest('.header-icon-btn[href*="friendListServlet"]');
        if (!btn) return;
        e.preventDefault();
        sidebarOpen ? GlobalUI.closeSidebar() : GlobalUI.openSidebar();
    });

    document.addEventListener('click', function(e) {
        var link = e.target.closest('a[href*="ChatServlet"]');
        if (!link) return;
        e.preventDefault();
        var m = link.getAttribute('href').match(/friendId=(\d+)/);
        if (!m) return;
        var fId = parseInt(m[1]);
        var name = '';
        var f = friends.find(function(x) { return x.friendId === fId; });
        if (f) {
            name = f.name;
        } else {
            var row = link.closest('.friend-card, .fp-row');
            var nameEl = row && row.querySelector('.friend-name, .fp-name');
            if (nameEl) name = nameEl.textContent.trim();
        }
        if (!sidebarOpen) GlobalUI.openSidebar();
        GlobalUI.openChat(fId, name || 'Friend');
    });

    /* ── utils ───────────────────────────────────────────────────────── */
    function escHtml(s) {
        if (!s) return '';
        return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')
                .replace(/"/g,'&quot;').replace(/'/g,'&#39;');
    }
    function escAttr(s) {
        return s ? s.replace(/"/g,'&quot;').replace(/'/g,'&#39;') : '';
    }

    /* ── start inbox polling ─────────────────────────────────────────── */
    if (!window.location.pathname.match(/chat\.jsp|ChatServlet/)) {
        setTimeout(pollInbox, 2000);
        setInterval(pollInbox, 6000);
    }
})();
