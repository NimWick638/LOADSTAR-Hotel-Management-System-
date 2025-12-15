# 🏨 LoadStar — Hotel Management System

A desktop Java application for seamless hotel room booking with **real-time availability checks** and double-booking prevention.

## ✨ Key Features

- **Real-time availability checks** — Prevent double bookings instantly
- **Customer booking portal** — Easy reservation flow with room selection
- **Admin dashboard** — Manage bookings, search customers, view analytics
- **Secure authentication** — User login and admin signup
- **Persistent storage** — MySQL database with complete schema

## 🛠 Tech Stack

| Component | Details |
|-----------|---------|
| **Language** | Java |
| **UI Framework** | Swing (NetBeans forms) |
| **Database** | MySQL |
| **Driver** | JDBC (MySQL Connector/J) |
| **Build Tool** | Ant |

## Note
This project was originally developed in 2023 and later uploaded to GitHub for portfolio purposes.

## 📁 Project Structure

```
LoadStar/
├── src/loadstar/
│   ├── LoadStar.java              # Main entry point
│   ├── ConnectorClasses/
│   │   └── JConnection.java       # Database connection handler
│   └── ViewClasses/               # Swing forms (UI screens)
├── build.xml                      # Ant build configuration
└── nbproject/                     # NetBeans metadata
loadstar.sql                       # Database schema & seed data
```

## 🚀 Quick Start

### Prerequisites

- **JDK 8+** — [Download](https://www.oracle.com/java/technologies/javase-downloads.html)
- **MySQL Server** — [Download](https://dev.mysql.com/downloads/mysql/)
- **MySQL Connector/J** — [Download](https://dev.mysql.com/downloads/connector/j/)
- **NetBeans IDE** (optional but recommended) — [Download](https://netbeans.apache.org/)

### 1. Set Up Database

Import the provided SQL schema:

```powershell
cd <repo-path>
mysql -u root -p < loadstar.sql
```

**Default credentials in code:**
- Host: `localhost`
- Database: `loadstar`
- User: `root`
- Password: *(empty)*

⚠️ Update these in `LoadStar/src/loadstar/ConnectorClasses/JConnection.java` if different.

### 2. Add JDBC Driver

**Option A: NetBeans**
1. Right-click project → **Properties**
2. Go to **Libraries**
3. Click **Add JAR/Folder** → select `mysql-connector-java.jar`

**Option B: Command Line**
Place the JDBC jar on your classpath when running.

### 3. Build & Run

**Using NetBeans:**
- Open project in NetBeans
- Right-click → **Run**

**Using Ant:**

```powershell
cd LoadStar
ant
ant run
```



## 📷 Screenshots

Screenshots coming soon! Add them to `docs/screenshots/`:
- `startpage.png` — Login screen
- `booking_flow.png` — Booking interface
- `admin_dashboard.png` — Admin panel

See `docs/screenshots/README.md` for instructions.

## 📋 Usage

1. **Launch** the application
2. **Login** as customer or admin
3. **Browse rooms** and check real-time availability
4. **Book** a room (system prevents conflicts)
5. **Admin panel** for managing all bookings and reservations

## 🔧 Configuration

Edit `LoadStar/src/loadstar/ConnectorClasses/JConnection.java`:

```java
con = DriverManager.getConnection(
    "jdbc:mysql://localhost/loadstar",  // URL
    "root",                             // Username
    ""                                  // Password
);
```

## 🤝 Contributing

Feel free to fork and submit pull requests for improvements!



**Author:** Nimanatha  
**Repository:** [LOADSTAR-Hotel-Management-System-](https://github.com/NimWick638/LOADSTAR-Hotel-Management-System-)

