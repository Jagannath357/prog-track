This content is structured to showcase the technical depth and design quality of your **ProgTrack** project on GitHub.

---

# 📊 ProgTrack: Student Progress Tracker

**ProgTrack** is a high-performance web application built to help students quantify their daily activities and visualize their academic growth through data-driven insights. It features a modern **Midnight Slate & Electric Blue** Glassmorphism UI and utilizes advanced SQL logic to handle real-time rankings and performance metrics.

## 🚀 Key Features

*   **Dynamic Performance Dashboard**: Real-time visualization of daily, weekly, monthly, and yearly performance scores.
*   **Intelligent Scoring Algorithm**: Priority-based calculations that weigh activities according to their importance level.
*   **Global Leaderboard**: A competitive ranking system utilizing SQL Window Functions (`RANK()`) to determine standings dynamically.
*   **User Discovery**: A dedicated search system to find and view peer profiles.
*   **Responsive Design**: A fully mobile-responsive interface built with modern CSS techniques.

---

## 🛠️ Tech Stack

*   **Frontend**: JSP, JSTL, CSS3 (Glassmorphism), JavaScript (AJAX/Fetch API).
*   **Backend**: Java (Servlets), JDBC.
*   **Database**: MySQL 9.0.
*   **Server**: Apache Tomcat 9.0.

---

## 📂 Page Analysis & Content

### 1. Landing Page (index.jsp)
The entry point of the application designed to convert visitors into users.
*   **Purpose**: Introduces the value proposition of ProgTrack.
*   **Features**: Hero section with smooth scroll, About section detailing the project philosophy, and a feature grid highlighting Priority Scoring and Trend Analysis.
*   **UI**: High-contrast typography with Font Awesome integration.

### 2. User Dashboard (dashboard.jsp)
The central hub for data visualization.
*   **Purpose**: Provides an at-a-glance view of current standings and historical data.
*   **Features**:
    *   **Today's Score**: Large-format display of current day points.
    *   **Grid System**: Weekly, Monthly, and Yearly breakdown cards.
    *   **Custom Lookup**: AJAX-powered search for specific dates or months without page reloads.

### 3. Daily Progress Entry (daily_progress_entry.jsp)
The primary data-input interface.
*   **Purpose**: To record daily time investments.
*   **Features**: Dynamic dropdown fetching user-defined activities, an animated toggle form, and a "Live Progress" table showing current day entries.

### 4. Activity Management (activity_entry.jsp)
Where the "Intelligent Scoring" begins.
*   **Purpose**: Allows users to define custom activities and assign weights.
*   **Features**: Input fields for "Priority (1-10)" and "Base Value." These parameters feed directly into the backend algorithm to calculate weighted performance scores.

### 5. Global Leaderboard (leaderboard.jsp)
The competitive social layer of the app.
*   **Purpose**: Displays user rankings based on total accumulated scores.
*   **Technical Highlight**: Uses the SQL `RANK() OVER (ORDER BY SUM(total_score) DESC)` function to ensure accurate standings even when scores are tied.
*   **UI**: Custom rank badges (Crowns for #1) and a sleek table layout.

### 6. User Profile (profile.jsp & other-profile.jsp)
Personalized data summaries.
*   **Purpose**: Shows comprehensive user details and global standing.
*   **Features**: Displays "Global Standing" prominently, alongside user-specific metadata like College Name and Email.
*   **Redirection Logic**: Smart servlets ensure that if a user searches for themselves, they are redirected to their own editable profile, while searching for others leads to a "View-Only" profile.

### 7. Search Interface (search-user.jsp)
The peer-discovery tool.
*   **Purpose**: To find other developers and students on the platform.
*   **Features**: Horizontal animated user cards. If no search has been performed, it displays a friendly "Welcome" state prompting the user to explore the community.

---

## ⚙️ Installation & Setup

1.  **Clone the repository**: `git clone [https://github.com/yourusername/ProgTrack.git](https://github.com/yourusername/ProgTrack.git)`
2.  **Database Setup**: Import the provided SQL schema into your MySQL instance.
3.  **Library Configuration**: Ensure `jstl-1.2.jar` and `mysql-connector-j-9.6.0.jar` are in your `WEB-INF/lib` folder.
4.  **Deployment**: Run the project on **Apache Tomcat 9.0**.

---

## 🔒 Security & Optimization
*   **Session Management**: Strictly controlled access to dashboards and profiles; unauthenticated users are automatically redirected to `login.jsp`.
*   **Optimized Queries**: Minimal database overhead by performing complex ranking calculations within SQL rather than in Java memory.