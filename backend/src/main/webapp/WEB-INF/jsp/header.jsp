<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Ocean View Resort</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
                <style>
                    :root {
                        --ocean-teal: #00695c;
                        --ocean-blue: #0277bd;
                    }

                    .navbar {
                        background-color: var(--ocean-teal);
                    }

                    .navbar-brand {
                        font-weight: bold;
                    }

                    .sidebar {
                        min-height: calc(100vh - 56px);
                        background: #fff;
                        box-shadow: 2px 0 5px rgba(0, 0, 0, 0.05);
                    }

                    .nav-link {
                        color: #333;
                        font-weight: 500;
                        border-radius: 8px;
                        margin: 2px 0;
                    }

                    .nav-link.active {
                        background-color: #e0f2f1;
                        color: var(--ocean-teal);
                    }

                    .nav-link:hover {
                        background-color: #f1f8f7;
                        color: var(--ocean-teal);
                    }

                    .card {
                        border-radius: 12px;
                        border: none;
                        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                    }

                    @media print {
                        .no-print {
                            display: none !important;
                        }

                        .sidebar {
                            display: none !important;
                        }
                    }
                </style>
            </head>

            <body>
                <nav class="navbar navbar-expand-lg navbar-dark no-print sticky-top">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="/">OCEAN VIEW RESORT</a>
                        <div class="ms-auto d-flex align-items-center">
                            <span class="text-white me-3"><i class="bi bi-person-circle"></i>
                                <sec:authentication property="principal.username" />
                            </span>
                            <form action="/logout" method="post" class="m-0">
                                <button class="btn btn-outline-light btn-sm" type="submit">Logout</button>
                            </form>
                        </div>
                    </div>
                </nav>

                <div class="container-fluid">
                    <div class="row">
                        <nav id="sidebarMenu" class="col-md-3 col-lg-2 d-md-block sidebar collapse no-print">
                            <div class="position-sticky pt-3 px-2">
                                <ul class="nav flex-column">
                                    <li class="nav-item">
                                        <a class="nav-link ${pageContext.request.requestURI == '/' ? 'active' : ''}"
                                            href="/">
                                            <i class="bi bi-speedometer2 me-2"></i> Dashboard
                                        </a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" href="/reservations/new">
                                            <i class="bi bi-plus-circle me-2"></i> New Reservation
                                        </a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" href="/reservations/search">
                                            <i class="bi bi-search me-2"></i> Search Booking
                                        </a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" href="/billing">
                                            <i class="bi bi-receipt me-2"></i> Billing
                                        </a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" href="/help">
                                            <i class="bi bi-question-circle me-2"></i> Help
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </nav>

                        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">