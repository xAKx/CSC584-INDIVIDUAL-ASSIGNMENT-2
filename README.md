# CSC584 – Individual Assignment 2: Profile Management System

**NAME: CHE AKMAL DANIAL BIN CHE ARMAN**

**STUDENT ID: 2026129405**

**GROUP: CS2404C**

This project extends the Personal Web Profile into a database-backed profile
management system. It uses an HTML form, a JavaBean, a Java Servlet, JSP pages,
JDBC, and Apache Derby to create and manage student profiles.

## Features

- Create profiles with required-field, email, and field-length validation
- Display a saved profile and browse all profiles
- Search profiles by student ID or name
- Edit and delete profiles
- Responsive styling shared across the pages

## Technologies Used

| Technology | Purpose |
|---|---|
| HTML5 and CSS | Profile form and page styling |
| Java Servlet | `ProfileServlet` handles form submission, database operations, and search requests |
| JavaBean | `ProfileBean` stores the six profile fields |
| JDBC | Prepared statements run parameterized SQL for profile operations |
| JSP | Display profile details, directory rows, and search results |
| Apache Derby | Stores profile records in `StudentProfilesDB` |
| GlassFish 4.1.1 | Java web application server |
| NetBeans 8.2 | Project IDE |

## Application Structure

The web application follows MVC:

- **Model:** `ProfileBean` represents a profile.
- **View:** JSP pages display saved profiles, edit forms, and search results.
- **Controller:** `ProfileServlet` handles requests and JDBC.

## Database Setup and Running

1. Start the Java DB
2. Create `StudentProfilesDB` with the `app` user and `app` password. The
   application connects to
   `jdbc:derby://localhost:1527/StudentProfilesDB;create=true`.
3. Run [`database.sql`](database.sql) against `StudentProfilesDB` to create the
   `Profile` table.
4. Open the project in NetBeans, select GlassFish 4.1.1 as the server, and run
   the web application.
5. Use **Browse profiles** to view, search by student ID or name, edit, or
   delete records.

The `Profile` table contains `studentID`, `name`, `programme`, `email`,
`hobbies`, and `introduction`. The schema and field lengths are defined in
[`database.sql`](database.sql).

## Project Structure

```
├── database.sql                # StudentProfilesDB schema
├── web/
│   ├── index.html              # New profile form
│   ├── profile.jsp             # Saved profile display
│   ├── viewProfiles.jsp        # Directory, quick search, and profile actions
│   ├── editProfile.jsp         # Edit form
│   ├── CSS/style.css           # Shared page styling
│   └── WEB-INF/
│       ├── web.xml
│       └── glassfish-web.xml
├── src/java/com/pwp/
│   ├── controller/ProfileServlet.java  # Controller and JDBC operations
│   ├── model/ProfileBean.java           # Profile JavaBean
│   └── util/DBConnection.java           # Database connection
├── nbproject/
├── SCREENSHOT OUTPUT/          # Application screenshots
├── build.xml
└── README.md
```

## Screenshots

<p>
  <img src="SCREENSHOT%20OUTPUT/INDEX%20PAGE.png" width="48%" alt="Profile form page" />
  <img src="SCREENSHOT%20OUTPUT/FILLED%20FORM%20OUTPUT.png" width="48%" alt="Completed profile form" />
</p>
<p>
  <img src="SCREENSHOT%20OUTPUT/PROFILE%20LIST.png" width="48%" alt="Profile directory" />
  <img src="SCREENSHOT%20OUTPUT/EDIT%20PROFILE.png" width="48%" alt="Edit profile page" />
</p>

## Author

Developed by [@xAKx](https://github.com/xAKx)
