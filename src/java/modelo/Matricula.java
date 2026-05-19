package modelo;

public class Matricula {
    // ID de la relación (clave primaria de la tabla Matrículas)
    private int id;
    // Claves foráneas
    private int estudianteId;
    private int cursoId;
    // Información adicional
    private String fechaMatricula;
    private String estado; // Ej: "Activa", "Retirada"
    
    // Opcional: Para la visualización en la tabla de Matrículas (JOIN)
    private String nombreEstudiante;
    private String nombreCurso;

    // Constructores, Getters y Setters
    public Matricula() {}
    
    // Constructor completo (incluyendo nombres para la vista)
    public Matricula(int id, int estudianteId, int cursoId, String fechaMatricula, String estado, String nombreEstudiante, String nombreCurso) {
        this.id = id;
        this.estudianteId = estudianteId;
        this.cursoId = cursoId;
        this.fechaMatricula = fechaMatricula;
        this.estado = estado;
        this.nombreEstudiante = nombreEstudiante;
        this.nombreCurso = nombreCurso;
    }
    
    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getEstudianteId() { return estudianteId; }
    public void setEstudianteId(int estudianteId) { this.estudianteId = estudianteId; }
    public int getCursoId() { return cursoId; }
    public void setCursoId(int cursoId) { this.cursoId = cursoId; }
    public String getFechaMatricula() { return fechaMatricula; }
    public void setFechaMatricula(String fechaMatricula) { this.fechaMatricula = fechaMatricula; }
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
    public String getNombreEstudiante() { return nombreEstudiante; }
    public void setNombreEstudiante(String nombreEstudiante) { this.nombreEstudiante = nombreEstudiante; }
    public String getNombreCurso() { return nombreCurso; }
    public void setNombreCurso(String nombreCurso) { this.nombreCurso = nombreCurso; }
}