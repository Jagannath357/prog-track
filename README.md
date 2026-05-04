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

<img width="1901" height="869" alt="Landing Page" src="https://github.com/user-attachments/assets/f0ce2330-fd23-46c0-abeb-743acaa7f1f0" />

### 2. User Dashboard (dashboard.jsp)
The central hub for data visualization.
*   **Purpose**: Provides an at-a-glance view of current standings and historical data.
*   **Features**:
    *   **Today's Score**: Large-format display of current day points.
    *   **Grid System**: Weekly, Monthly, and Yearly breakdown cards.
    *   **Custom Lookup**: AJAX-powered search for specific dates or months without page reloads.

<img width="1919" height="863" alt="User Dashboard" src="https://github.com/user-attachments/assets/ffa207b4-282c-4676-9305-3260a2649c59" />
<img width="1919" height="865" alt="User Dashboard" src="https://github.com/user-attachments/assets/d7c71f32-024e-4ce7-bcf9-94109cbae6da" />

### 3. Daily Progress Entry (daily_progress_entry.jsp)
The primary data-input interface.
*   **Purpose**: To record daily time investments.
*   **Features**: Dynamic dropdown fetching user-defined activities, an animated toggle form, and a "Live Progress" table showing current day entries.

<img width="1917" height="850" alt="Daily Progress Entry" src="https://github.com/user-attachments/assets/3c235661-adf7-465a-a3c5-cd9fa10abfe0" />

### 4. Activity Management (activity_entry.jsp)
Where the "Intelligent Scoring" begins.
*   **Purpose**: Allows users to define custom activities and assign weights.
*   **Features**: Input fields for "Priority (1-10)" and "Base Value." These parameters feed directly into the backend algorithm to calculate weighted performance scores.

<img width="1919" height="867" alt="Activity Management" src="https://github.com/user-attachments/assets/7f32ed66-a6a1-4505-8de4-8441802baddc" />

### 5. Global Leaderboard (leaderboard.jsp)
The competitive social layer of the app.
*   **Purpose**: Displays user rankings based on total accumulated scores.
*   **Technical Highlight**: Uses the SQL `RANK() OVER (ORDER BY SUM(total_score) DESC)` function to ensure accurate standings even when scores are tied.
*   **UI**: Custom rank badges (Crowns for #1) and a sleek table layout.

<img width="1918" height="846" alt="Global Leaderboard" src="https://github.com/user-attachments/assets/ec4b5cea-d6dd-4e4e-b5e0-79d34f8f5193" />

### 6. User Profile (profile.jsp & other-profile.jsp)
Personalized data summaries.
*   **Purpose**: Shows comprehensive user details and global standing.
*   **Features**: Displays "Global Standing" prominently, alongside user-specific metadata like College Name and Email.
*   **Redirection Logic**: Smart servlets ensure that if a user searches for themselves, they are redirected to their own editable profile, while searching for others leads to a "View-Only" profile.

## User Profile
<img width="1919" height="1079" alt="User Profile0" src="https://github.com/user-attachments/assets/b1b69da8-ad86-4618-acc3-afc16e0b0e36" />

## Other User Profile
<img width="1919" height="1079" alt="Other User Profile" src="https://github.com/user-attachments/assets/6560eb2b-8e1f-49ef-a918-430e97ac827a" />

### 7. Search Interface (search-user.jsp)
The peer-discovery tool.
*   **Purpose**: To find other developers and students on the platform.
*   **Features**: Horizontal animated user cards. If no search has been performed, it displays a friendly "Welcome" state prompting the user to explore the community.

<img width="1919" height="1079" alt="Search Interface" src="https://github.com/user-attachments/assets/1c51bd51-b461-4e00-9a28-de2c58befda4" />

<img width="1918" height="1079" alt="Search Result Interface" src="https://github.com/user-attachments/assets/7b72c136-cda9-47f3-b1d8-5c7c68cb6407" />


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

## 🔮 Future Enhancements
*   **Cloud Migration:** Shifting image storage to **Cloudinary** or **AWS S3**.
Since your **ProgTrack** project is a data-driven performance tracker for students, your future enhancements should focus on **social competition**, **automation**, and **advanced analytics**.

Here is a structured list of enhancements tailored to the current logic of your project:

---

## 🚀 Future Enhancements

*   **Gamification Engine:** Implementing a "Badges & Achievements" system to reward users for consistent daily streaks and hitting high-score milestones.
*   **AI Performance Insights:** Integrating Machine Learning to analyze historical score trends and provide personalized suggestions for improving productivity.
*   **Social Challenges:** Enabling users to create "Private Leagues" or "Duels" where friends can compete head-to-head over a specific time period.
*   **Calendar Integration:** Syncing the activity log with Google Calendar or Outlook to automatically track time spent on scheduled academic tasks.
*   **Push Notification System:** Using WebSockets (Socket.io) to send real-time alerts when a user is overtaken on the leaderboard or when a daily goal is met.
*   **Advanced Export Options:** Allowing students to export their monthly performance reports as professionally formatted PDF or Excel files for academic portfolios.
*   **Mobile Companion App:** Developing a Flutter or React Native mobile application to enable quick "on-the-go" activity entry via mobile widgets.
*   **Dark Mode Toggle:** Enhancing the UI/UX with a persistent theme switcher to allow users to toggle between the current Midnight Slate and a high-contrast Light Mode.

---

### Author
**Jagannath Padhi**  
*Java Full Stack Developer*

---

*Feel free to star ⭐ this repository if you find it helpful!*