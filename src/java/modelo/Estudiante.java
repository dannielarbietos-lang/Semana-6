package modelo;

public class Estudiante {
    private int id;
    private String nombre;
    private String apellido;
    private String email;
    private String codigo; // Código único de estudiante
    private String fechaNacimiento; // Simplificado como String

    // Constructores
    public Estudiante() {}
    public Estudiante(int id, String nombre, String apellido, String email, String codigo, String fechaNacimiento) {
        this.id = id;
        this.nombre = nombre;
        this.apellido = apellido;
        this.email = email;
        this.codigo = codigo;
        this.fechaNacimiento = fechaNacimiento;
    }
    
    // Constructor para inserción (sin ID)
    public Estudiante(String nombre, String apellido, String email, String codigo, String fechaNacimiento) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.email = email;
        this.codigo = codigo;
        this.fechaNacimiento = fechaNacimiento;
    }

    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getApellido() { return apellido; }
    public void setApellido(String apellido) { this.apellido = apellido; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getCodigo() { return codigo; }
    public void setCodigo(String codigo) { this.codigo = codigo; }
    public String getFechaNacimiento() { return fechaNacimiento; }
    public void setFechaNacimiento(String fechaNacimiento) { this.fechaNacimiento = fechaNacimiento; }
}