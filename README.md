# Book Verse - Library Management System

Welcome to **Book Verse**, a modern, full-featured Library Management System built with ASP.NET Core MVC. It provides a dedicated portal for students to borrow books and manage their profiles, alongside a robust dashboard for librarians to manage the library's inventory and oversee requests.

<img width="1914" height="1016" alt="Screenshot 2026-05-16 010330" src="https://github.com/user-attachments/assets/a1b1a9da-2cf6-403c-98d8-3a70578027ab" />
<img width="1919" height="1012" alt="Screenshot 2026-05-16 010356" src="https://github.com/user-attachments/assets/828ea136-0599-4fc1-96a6-fa4ac3ca7721" />
<img width="1919" height="942" alt="Screenshot 2026-05-16 010346" src="https://github.com/user-attachments/assets/c53e5588-766d-4d66-a256-b516ee1f6353" />
---

## 🌟 Key Features

- **Student Portal**: 
  - Browse available books with dynamic search and filtering.
  - Submit book borrowing requests.
  - View borrowing history and currently held books.
  - Manage personal profiles, avatars, and reading preferences.
- **Librarian Dashboard**: 
  - Manage the entire book inventory (Add, Edit, Delete books).
  - Review, approve, or reject book requests from students.
  - View system-wide book analytics.
- **Modern UI/UX**: 
  - Styled entirely with **Tailwind CSS**.
  - Fully responsive design for desktop, tablet, and mobile viewing.
  - Clean, professional typography and color schemes.

---

## 🛠️ Technologies Used

- **Backend Framework**: ASP.NET Core 8.0 MVC (C#)
- **Database Access**: Entity Framework Core
- **Database Engine**: Microsoft SQL Server (LocalDB)
- **Frontend Styling**: Tailwind CSS (via CDN)
- **Icons**: Google Material Symbols
- **Avatars**: DiceBear API

---

## 📂 Project Structure

This solution is organized into a clean, layered architecture separating the web presentation from data access:

- **`LMSWebApp/`**: The main ASP.NET Core MVC web application.
  - `Controllers/`: Handles incoming HTTP requests and routes them to views.
  - `Views/`: Razor pages (`.cshtml`) containing the HTML and Tailwind CSS UI.
  - `Models/`: ViewModels used specifically for data transfer between controllers and views.
  - `Program.cs`: The application entry point and dependency injection configuration.
  
- **`DataAccessLayer/`**: The Data Access Class Library.
  - `AppDatabase/`: Contains the `AppDbContext` for Entity Framework Core.
  - `Models/`: The core Entity models (e.g., `Books`, `Students`, `BookRequests`) that map to the database tables.
  - `Repositories/`: Implements the repository pattern to isolate database operations.
  - `IRepositories/`: Interfaces defining the repository contracts.
  - `Migrations/`: Entity Framework Core database migration files.

---

## 🚀 How to Run Locally

Follow these steps to set up and run the application on your local machine.

### Prerequisites
- [.NET 8.0 SDK](https://dotnet.microsoft.com/download) or later installed.
- [Visual Studio 2022](https://visualstudio.microsoft.com/) (recommended) or VS Code.
- SQL Server LocalDB (installed by default with Visual Studio's ASP.NET and web development workload).

### Step 1: Clone the Repository
```bash
git clone https://github.com/SaakshiJha29/Bookverse--Library-Management-System-ASP.NET-.git
cd Bookverse--Library-Management-System-ASP.NET-
```

### Step 2: Restore Dependencies
Open the solution file (`LMSWebApp.sln`) in Visual Studio and allow it to restore NuGet packages automatically, or run the following command in the terminal:
```bash
dotnet restore
```

### Step 3: Configure the Database Connection
The application uses SQL Server LocalDB by default. Ensure your `appsettings.json` (inside the `LMSWebApp` folder) has the correct connection string:
```json
"ConnectionStrings": {
  "DefaultConnection": "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=db_LibraryMSApp;Integrated security=true;TrustServerCertificate=true"
}
```

### Step 4: Apply Database Migrations
You need to create the database schema before running the app. 

**Using Visual Studio Package Manager Console (PMC):**
1. Set `LMSWebApp` as the **Startup Project**.
2. Set `DataAccessLayer` as the **Default Project** in the PMC.
3. Run the following command:
```powershell
Update-Database
```

**Using .NET CLI:**
```bash
dotnet ef database update --project DataAccessLayer --startup-project LMSWebApp
```

### Step 5: Run the Application
Press `F5` in Visual Studio or run the application via CLI:
```bash
cd LMSWebApp
dotnet run
```
The application will start, and you can navigate to the provided `https://localhost:<port>` URL in your browser.

---

## 📝 License
© 2026 Book Verse. All rights reserved. Made by Saakshi Jha.
