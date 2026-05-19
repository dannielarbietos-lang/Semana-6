<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Sistema Académico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .error-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .error-card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card error-card">
                        <div class="card-body text-center p-5">
                            <i class="fas fa-exclamation-triangle fa-5x text-danger mb-4"></i>
                            <h1 class="h2 text-danger mb-3">¡Error!</h1>
                            
                            <% if (error != null) { %>
                                <div class="alert alert-danger mb-4">
                                    <strong>Detalles del error:</strong><br>
                                    <%= error %>
                                </div>
                            <% } else { %>
                                <div class="alert alert-danger mb-4">
                                    <strong>Ha ocurrido un error inesperado.</strong><br>
                                    Por favor, contacte al administrador del sistema.
                                </div>
                            <% } %>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                                <a class="nav-link" href="${pageContext.request.contextPath}/inicio">
                                    <i class="fas fa-home me-2"></i>Volver al Inicio
                                </a>
                                <button onclick="history.back()" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left me-2"></i>Regresar
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>