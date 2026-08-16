import Foundation

class RegistroPacienteData {
    // Dueño
    var nombreDueno: String = ""
    var telefono: String = ""
    var correo: String = ""
    var direccion: String = ""
    
    // Mascota
    var nombreMascota: String = ""
    var especie: String = ""
    var raza: String = ""
    var sexo: String = ""
    var fechaNacimiento: Date?
    var peso: Double = 0
    var esterilizado: Bool = false
    
    // Datos médicos
    var alergias: String = ""
    var enfermedadesPreexistentes: String = ""
    var observaciones: String = ""
}
