# Dart Library Management System

A simple command-line Library Management System built with Dart.

This project demonstrates object-oriented programming concepts and a GitFlow-style development workflow.

## Features

- Add books
- Add users
- Borrow books
- Return books
- Track book availability
- Display books and users
- Validate invalid borrow and return operations

## Classes

### Book

Contains:

- `id`
- `title`
- `borrowed`
- `displayInfo()`

### User

Contains:

- `id`
- `name`
- `displayInfo()`

### Library

Contains:

- List of books
- List of users
- `addBook()`
- `addUser()`
- `borrowBook()`
- `returnBook()`
- `displayInfo()`

## Run the Project

```bash
dart run library_system.dart
```
