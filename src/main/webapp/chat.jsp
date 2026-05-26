<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chat with ${friend.consumerName} — Food Image Retrieval System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        body { display: flex; flex-direction: column; height: 100vh; overflow: hidden; }

        .chat-container {
            display: flex;
            flex-direction: column;
            flex: 1;
            overflow: hidden;
            max-width: 800px;
            width: 100%;
            margin: 0 auto;
            padding: 0 0 0 0;
        }

        .chat-topbar {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 20px;
            background: var(--card-bg);
            border-bottom: 1px solid var(--border);
            flex-shrink: 0;
        }
        .chat-topbar .back-btn {
            color: var(--text-light);
            font-size: 18px;
            text-decoration: none;
            transition: color 0.2s;
        }
        .chat-topbar .back-btn:hover { color: var(--primary); }
        .chat-avatar {
            width: 38px; height: 38px; border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            display: flex; align-items: center; justify-content: center;
            color: white; font-weight: 700; font-size: 16px; flex-shrink: 0;
        }
        .chat-topbar-name { font-weight: 600; font-size: 15px; }
        .chat-topbar-status { font-size: 12px; color: var(--text-light); }

        .messages-area {
            flex: 1;
            overflow-y: auto;
            padding: 20px;
            display: flex;
            flex-direction: column;
            gap: 8px;
            background: var(--bg);
        }

        .msg-row { display: flex; align-items: flex-end; gap: 8px; }
        .msg-row.mine { flex-direction: row-reverse; }

        .msg-avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background: linear-gradient(135deg, #78909c, #546e7a);
            display: flex; align-items: center; justify-content: center;
            color: white; font-size: 13px; font-weight: 600; flex-shrink: 0;
            overflow: hidden;
        }
        .msg-avatar img { width: 32px; height: 32px; object-fit: cover; }
        .msg-row.mine .msg-avatar {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        }

        .msg-bubble {
            max-width: min(65%, 420px);
            min-width: 40px;
            padding: 10px 14px;
            border-radius: 18px;
            font-size: 14px;
            line-height: 1.5;
            word-break: break-word;
            white-space: pre-wrap;
        }
        .msg-bubble.is-image {
            padding: 6px;
            background: white !important;
            border: 1px solid var(--border) !important;
        }
        .msg-bubble.is-image img {
            width: 220px; height: 165px;
            object-fit: cover; border-radius: 12px; display: block;
        }
        .img-actions {
            display: flex; gap: 6px; margin-top: 6px; justify-content: flex-end;
        }
        .img-fav-btn {
            font-size: 12px; padding: 4px 10px;
            background: var(--bg); border: 1px solid var(--border);
            border-radius: 12px; color: var(--text-light);
            text-decoration: none; transition: all 0.2s;
        }
        .img-fav-btn:hover { background: #fce4ec; color: #e53935; border-color: #e53935; }
        .msg-row:not(.mine) .msg-bubble {
            background: var(--card-bg);
            border: 1px solid var(--border);
            border-bottom-left-radius: 4px;
            color: var(--text);
        }
        .msg-row.mine .msg-bubble {
            background: var(--primary);
            color: white;
            border-bottom-right-radius: 4px;
        }
        .msg-time {
            font-size: 11px;
            color: var(--text-light);
            margin-top: 3px;
            text-align: center;
            align-self: flex-end;
            flex-shrink: 0;
        }

        .date-divider {
            text-align: center;
            font-size: 12px;
            color: var(--text-light);
            margin: 8px 0;
        }

        .input-bar {
            display: flex;
            gap: 10px;
            padding: 14px 20px;
            background: var(--card-bg);
            border-top: 1px solid var(--border);
            flex-shrink: 0;
        }
        .input-bar input {
            flex: 1;
            padding: 10px 16px;
            border: 1.5px solid var(--border);
            border-radius: 24px;
            font-size: 14px;
            font-family: inherit;
            background: var(--bg);
            color: var(--text);
            outline: none;
            transition: border-color 0.2s;
        }
        .input-bar input:focus { border-color: var(--primary); }
        .send-btn {
            width: 42px; height: 42px; border-radius: 50%;
            background: var(--primary); color: white;
            border: none; cursor: pointer;
            display: flex; align-items: center; justify-content: center;
            font-size: 16px; flex-shrink: 0;
            transition: background 0.2s, transform 0.15s;
        }
        .send-btn:hover { background: var(--primary-dark); transform: scale(1.05); }
        .send-btn:active { transform: scale(0.95); }
    </style>
</head>
<body>
<%
    String consumerName = null;
    String consumerId = null;
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("consumerName".equals(cookie.getName())) consumerName = cookie.getValue();
            else if ("consumerId".equals(cookie.getName())) consumerId = cookie.getValue();
        }
    }
    if (consumerName == null || consumerId == null) { response.sendRedirect("loginMain.jsp"); return; }
    int myId = (Integer) request.getAttribute("myId");
%>

<header class="site-header">
    <div class="logo">
        <h1><a href="mainPage.jsp" style="color:white;text-decoration:none;">🍜 Food Image Retrieval System</a></h1>
    </div>
    <div class="header-right">
        <span class="welcome">Hello, <%= consumerName %></span>
    </div>
</header>

<div class="chat-container">
    <div class="chat-topbar">
        <a href="javascript:history.back()" class="back-btn"><i class="fas fa-arrow-left"></i></a>
        <div class="chat-avatar">${fn:substring(friend.consumerName, 0, 1)}</div>
        <div>
            <div class="chat-topbar-name">${friend.consumerName}</div>
            <div class="chat-topbar-status">Friend</div>
        </div>
    </div>

    <div class="messages-area" id="messagesArea">
        <div class="date-divider">— Chat history —</div>
        <c:forEach items="${history}" var="m">
            <div class="msg-row ${m.senderId == myId ? 'mine' : ''}" data-id="${m.messageId}">
                <c:choose>
                    <c:when test="${m.senderId == myId && not empty me.avatar}">
                        <div class="msg-avatar"><img src="${me.avatar}" alt="me"></div>
                    </c:when>
                    <c:when test="${m.senderId != myId && not empty friend.avatar}">
                        <div class="msg-avatar"><img src="${friend.avatar}" alt="${friend.consumerName}"></div>
                    </c:when>
                    <c:otherwise>
                        <div class="msg-avatar">${fn:substring(m.senderName, 0, 1)}</div>
                    </c:otherwise>
                </c:choose>
                <c:choose>
                    <c:when test="${not empty m.imageData}">
                        <div class="msg-bubble is-image">
                            <img src="${m.imageData}" alt="shared image">
                            <div class="img-actions">
                                <a href="/foodRetrieval/consumerAddCollectionsServlet?imageId=${m.imageRef}&consumerId=<%= consumerId %>"
                                   class="img-fav-btn"><i class="fas fa-heart"></i> Save</a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="msg-bubble">${m.content}</div>
                    </c:otherwise>
                </c:choose>
                <div class="msg-time">${m.sentAt}</div>
            </div>
        </c:forEach>
    </div>

    <div class="input-bar">
        <input type="text" id="msgInput" placeholder="Type a message..." autocomplete="off" maxlength="500">
        <button class="send-btn" onclick="sendMessage()"><i class="fas fa-paper-plane"></i></button>
    </div>
</div>

<script>
var myId       = <%= myId %>;
var friendId   = ${friend.consumerId};
var myAvatar   = '${me.avatar}';
var lastId     = 0;

// find the largest message id already on page
document.querySelectorAll('.msg-row[data-id]').forEach(function(el) {
    var id = parseInt(el.getAttribute('data-id'));
    if (id > lastId) lastId = id;
});

function scrollBottom() {
    var area = document.getElementById('messagesArea');
    area.scrollTop = area.scrollHeight;
}
scrollBottom();

function appendMessage(m) {
    var area = document.getElementById('messagesArea');
    var mine = m.senderId === myId;
    var row  = document.createElement('div');
    row.className = 'msg-row' + (mine ? ' mine' : '');
    row.setAttribute('data-id', m.messageId);
    var avatarHtml;
    if (mine && myAvatar) {
        avatarHtml = '<div class="msg-avatar"><img src="' + myAvatar + '" alt="me"></div>';
    } else {
        avatarHtml = '<div class="msg-avatar">' + (m.senderName ? m.senderName[0] : '?') + '</div>';
    }
    var bubbleHtml;
    if (m.imageData) {
        bubbleHtml = '<div class="msg-bubble is-image">' +
            '<img src="' + m.imageData + '" alt="shared image">' +
            '<div class="img-actions"><a href="/foodRetrieval/consumerAddCollectionsServlet?imageId=' + m.imageRef + '&consumerId=<%= consumerId %>" class="img-fav-btn"><i class="fas fa-heart"></i> Save</a></div>' +
            '</div>';
    } else {
        bubbleHtml = '<div class="msg-bubble">' + escapeHtml(m.content) + '</div>';
    }
    row.innerHTML = avatarHtml + bubbleHtml + '<div class="msg-time">' + m.sentAt + '</div>';
    area.appendChild(row);
    if (m.messageId > lastId) lastId = m.messageId;
    scrollBottom();
}

function escapeHtml(s) {
    return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')
            .replace(/"/g,'&quot;').replace(/'/g,'&#39;');
}

function sendMessage() {
    var input = document.getElementById('msgInput');
    var content = input.value.trim();
    if (!content) return;
    input.value = '';

    var params = new URLSearchParams();
    params.append('friendId', friendId);
    params.append('content', content);
    fetch('/foodRetrieval/SendMessageServlet', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    }).then(function(r) { if (r.ok) poll(); });
}

document.getElementById('msgInput').addEventListener('keydown', function(e) {
    if (e.key === 'Enter' && !e.shiftKey) { e.preventDefault(); sendMessage(); }
});

function poll() {
    fetch('/foodRetrieval/PollMessagesServlet?friendId=' + friendId + '&afterId=' + lastId)
      .then(function(r) { return r.json(); })
      .then(function(msgs) { msgs.forEach(appendMessage); })
      .catch(function(){});
}

setInterval(poll, 3000);
</script>
<script src="js/global.js"></script>
</body>
</html>
