# Food Image Retrieval System

**Bachelor Graduation Project**
Beijing University of Chemical Technology · School of Computer Science
Author: Ren Xingyu

---

## Overview

This project is a full-stack web application for browsing, searching, and sharing food images. The system provides a searchable catalogue of approximately 1,900 labelled food images across 12 categories. Users can discover images through free-text semantic search or category browsing, build a personal favourites collection, connect with friends, share images, and chat in real time.

The semantic search feature is powered by a Python microservice that uses OpenAI embeddings to represent food image descriptions as dense vectors. At query time, the user's input is first expanded into bilingual (Chinese/English) keywords by a language model, then matched against the pre-built vector index by cosine similarity to return the most relevant results.

---

## Dataset

The food image catalogue is sourced from **Food2K**, a large-scale food recognition dataset containing 2,000 food categories. This project uses a subset of approximately 1,900 images drawn from Food2K, covering 12 broad categories. Each image is accompanied by a category label and a text description, which are used to build the vector search index.

> **Reference:** Qian, R., et al. "A Large-Scale Benchmark for Food Image Recognition. (Food2K)" — [GitHub](https://github.com/changdiyi/Food2K)

---

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Java Servlet 3.0, Apache Tomcat 7 |
| ORM | MyBatis 3.5.5 |
| Database | MySQL 8 |
| Frontend | JSP, JSTL, Vanilla JS |
| Build | Maven (tomcat7-maven-plugin) |
| Styling | Custom CSS, Font Awesome 6 |
| Search Service | Python 3, FastAPI, OpenAI Embeddings (text-embedding-3-small), GPT-4o-mini |

---

## System Architecture

```
Browser (JSP + Vanilla JS)
        │
        ▼
Java Web Application (Servlet 3.0 / Tomcat 7)
        │  MyBatis
        ▼
   MySQL 8 Database
        │
        │  HTTP (localhost:8443)
        ▼
Python Search Microservice (FastAPI)
        │  OpenAI API
        ▼
   Vector Index (embeddings.json)
```

The Java backend handles all user-facing requests. For text search, it delegates to the Python FastAPI service, which queries the pre-built vector index and returns ranked results. All other operations (auth, favourites, social, chat) are handled entirely within the Java layer.

---

## Features

### User Management
- Register and log in
- Edit profile (username, age, gender)
- Upload a custom avatar

### Image Retrieval
- **Semantic text search** — the query is expanded by GPT-4o-mini into bilingual keywords, embedded with `text-embedding-3-small`, and ranked against the index by cosine similarity; returns the top 5 most relevant results
- **Category browsing** — 12 categories: Grains, Vegetables, Bread, Soup & Porridge, BBQ, Eggs, Desserts, Bean Products, Seafood, Fried Food, Meat, Snacks
- Save images to a personal favourites collection
- Remove images from the collection

### Social
- Add friends by user ID
- Remove friends
- View shared image history per friend
- Share any image to a friend with an optional text message

### Real-Time Chat
- Inline chat panel slides in from the right — the original page remains visible
- Friends list panel shows all friends with unread badges and last message preview
- Chat panel opens to the left of the friends list when a friend is selected
- Messages polled every 3 seconds; new-message toasts appear on all pages
- Image messages display as thumbnails inline; one click saves them to favourites
- Unread counts and last-seen message ID persist in `localStorage` across page navigations

### Admin
- Admin login (separate from user login)
- View and manage all registered users
- View all images with delete capability
- Pie chart showing image distribution by category

---

## Project Structure

```
src/main/
├── java/dafei/
│   ├── mapper/       # MyBatis mapper interfaces
│   ├── pojo/         # Domain objects (Consumer, Message, friendList, …)
│   ├── service/      # Business logic layer
│   ├── util/         # SqlSessionFactory helper
│   └── web/          # Servlet controllers (31 servlets)
├── resources/
│   ├── mybatis-config.template   # copy → mybatis-config and fill credentials
│   └── com/dafei/mapper/         # MyBatis XML mapper files
└── webapp/
    ├── css/style.css        # Global stylesheet
    ├── js/global.js         # Share modal, chat panels, toast notifications
    ├── avatars/             # Uploaded user avatars
    └── *.jsp                # Page templates

python/
├── build_index.py       # One-time script: embed all image descriptions → embeddings.json
├── search_service.py    # FastAPI service (port 8443): query expansion + cosine similarity search
├── output.csv           # Image metadata (id, path, label, description)
└── requirements.txt     # Python dependencies
```

---

## Database Design

### E-R Diagram

![E-R Diagram](docs/er-diagram.png)

### Database Tables

| Table | Purpose |
|---|---|
| `Consumer` | User accounts (id, name, password, age, gender, avatar) |
| `Manager` | Admin accounts |
| `foodImageInformation` | Image records (id, path/URL, tag) |
| `ConsumerCollections` | Saved favourites (user → image) |
| `friendRelationship` | Friend pairs (friendId1, friendId2) |
| `sharedPicture` | Shared image records (relationshipId, imageId) |
| `messages` | Chat messages (senderId, receiverId, content, imageData, sentAt) |

---

## Repository Files

| File | Description |
|---|---|
| `schema.sql` | DDL for all database tables (no data) — run once to create the schema |
| `data_foodImage.sql` | 1,899 image records (path, category tags) — run after `schema.sql` to seed the image catalogue |
| `src/main/resources/mybatis-config.template` | Database connection template — copy to `mybatis-config` and fill in credentials |
| `python/search_service.py` | FastAPI search service (port 8443) — handles semantic search via OpenAI embeddings |
| `python/build_index.py` | One-time script — reads `output.csv` and generates `embeddings.json` vector index |
| `python/output.csv` | Image metadata (id, path, label, description) used to build the vector index |
| `python/requirements.txt` | Python dependencies for the search service |

---

## Getting Started

### Prerequisites
- JDK 8+
- Maven 3.x
- MySQL 8
- Python 3.9+ (for the search service)
- An OpenAI API key

### 1 — Database

Create the database, import the schema, then load the image records:

```bash
mysql -u YOUR_USERNAME -p -e "CREATE DATABASE finalProject CHARACTER SET utf8mb4;"
mysql -u YOUR_USERNAME -p finalProject < schema.sql
mysql -u YOUR_USERNAME -p finalProject < data_foodImage.sql
```

> The image files themselves (`FoodDatabase/`) are not included in the repo due to size. Place them under `src/main/webapp/FoodDatabase/` so the paths in the database resolve correctly.

Then create the MyBatis config from the template:

```bash
cp src/main/resources/mybatis-config.template src/main/resources/mybatis-config
```

Edit `src/main/resources/mybatis-config` and fill in your credentials:
```xml
<property name="url"      value="jdbc:mysql:///YOUR_DATABASE?serverTimezone=Asia/Shanghai"/>
<property name="username" value="YOUR_USERNAME"/>
<property name="password" value="YOUR_PASSWORD"/>
```

> `mybatis-config` is excluded from git (contains your password). The template is committed instead.

### 2 — Python Search Service

The semantic search feature is powered by a FastAPI service that uses OpenAI embeddings.

```bash
cd python

# Install dependencies
pip install -r requirements.txt

# Set your OpenAI API key
export OPENAI_API_KEY=sk-...

# Build the vector index (only needed once, or when output.csv changes)
python build_index.py        # generates embeddings.json (~33 MB)

# Start the search service on port 8443
python search_service.py
```

The service exposes `POST /query_chroma` on `http://localhost:8443` which the Java backend calls for every search request.

> `embeddings.json` is excluded from git (too large). Re-generate it with `build_index.py` after cloning.

### 3 — Java Web Application

```bash
mvn tomcat7:run
```

Open `http://localhost:8080/foodRetrieval` in your browser.

### Default Ports

| Service | URL |
|---|---|
| Application | http://localhost:8080/foodRetrieval |
| Login page | http://localhost:8080/foodRetrieval/loginMain.jsp |
| Admin login | http://localhost:8080/foodRetrieval/ManagermainPage.jsp |
| Search service | http://localhost:8443 |

---

## API Endpoints (Selected)

| Method | Path | Description |
|---|---|---|
| GET | `/SearchPictureServlet?query=` | Semantic text search |
| GET | `/gstByFTagServlet?tag=` | Browse by category |
| POST | `/SendMessageServlet` | Send a chat message |
| GET | `/PollMessagesServlet?friendId=&afterId=` | Poll new messages from a specific friend |
| GET | `/CheckNewMessagesServlet?afterId=` | Poll global inbox for new messages |
| GET | `/GetFriendsJsonServlet` | Friends list (JSON) |
| POST | `/addShareImageServlet` | Share an image to a friend |
| POST | `/ConsumerAvatarUploadServlet` | Upload user avatar |
| POST | `/consumerAddCollectionsServlet` | Save image to favourites |
