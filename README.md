# 📚 Book Hub - Library Management System

A web-based Library Management System built with **ASP.NET Core MVC** that allows students to browse, request, and track books, while librarians can manage the book inventory and handle requests.

## Features

### Student Portal
- **Browse Books** – View all available books in the library
- **Request Books** – Submit a request to borrow a book with preferred dates
- **My Books** – Track the status of your requested/borrowed books (Pending, Approved, Rejected, Returned)
- **My Profile** – View your membership details and borrowing activity

### Librarian Dashboard
- **All Books** – View and manage the complete book inventory
- **Add New Book** – Add books to the library with title, author, category, and copies
- **Edit Book** – Update details of existing books
- **Book Requests** – Review, approve, or reject student borrow requests
- **Search Books** – Search through the book inventory

### Authentication
- Student login via Roll Number
- Student registration with name, roll number, and department
- Role-based access (Student vs Librarian)

## Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | Razor Views (.cshtml), Tailwind CSS (CDN), Google Material Symbols |
| **Backend** | ASP.NET Core MVC (.NET) |
| **Data Access** | Entity Framework Core (via DataAccessLayer) |
| **Fonts** | Playfair Display, Literata, Work Sans (Google Fonts) |

## Project Structure

```
LMSWebApp/
├── LMSWebApp/                  # Main web application
│   ├── Controllers/
│   │   ├── HomeController.cs       # Landing page & privacy
│   │   ├── StudentsController.cs   # Student actions (login, register, books)
│   │   └── LibrarianController.cs  # Librarian actions (manage books, requests)
│   ├── Views/
│   │   ├── Home/                   # Landing page, Privacy
│   │   ├── Students/               # Login, Register, All Books, My Books, Request Book, Profile
│   │   ├── Librarian/              # All Books, Add/Edit Book, Book Requests, Search
│   │   └── Shared/                 # Layout files (_Layout, _StudentLayout, _LibrarianLayout)
│   ├── Models/                 # View models (LoginModel, etc.)
│   └── wwwroot/                # Static files (CSS, JS, Bootstrap)
├── DataAccessLayer/            # Data access layer
│   └── Models/                 # Entity models (Book, Students, BookRequest)
└── LMSWebApp.sln              # Solution file
```

## Getting Started

### Prerequisites
- [.NET SDK](https://dotnet.microsoft.com/download) (version compatible with the project)
- SQL Server or compatible database

### Run Locally

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd LMSWebApp
   ```

2. Restore dependencies:
   ```bash
   dotnet restore
   ```

3. Update the database connection string in `appsettings.json`

4. Run the application:
   ```bash
   dotnet run --project LMSWebApp
   ```

5. Open your browser and navigate to `https://localhost:5001` (or the URL shown in the console)

## License

This project is for educational purposes.
