<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <!-- 引入Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">
    <!-- 引入Font Awesome -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css">
    <!-- 自定义CSS -->
    <style>
        .sidebar {
            height: 100vh;
            background-color: #2c3e50;
            color: white;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }
        .sidebar a {
            color: #ecf0f1;
            text-decoration: none;
            transition: all 0.3s ease;
            border-radius: 4px;
        }
        .sidebar a:hover {
            background-color: #34495e;
            color: #ffffff;
            transform: translateX(5px);
        }
        .sidebar a.active {
            background-color: #3498db;
            color: white;
        }
        .sidebar .nav-link {
            padding: 0.75rem 1rem;
            margin: 0.25rem 0.5rem;
        }
        .sidebar .fw-bold {
            color: #bdc3c7;
            text-transform: uppercase;
            font-size: 0.8rem;
            letter-spacing: 0.5px;
        }
        .content {
            min-height: 100vh;
            background-color: #f8f9fa;
            padding: 20px;
        }
    </style>