import Foundation
import FirebaseFirestore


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
    var fechaNacimiento: String = "" // Cambiado a String para facilitar el guardado inicial
    var peso: Double = 0
    var esterilizado: Bool = false
    
    // Datos médicos
    var alergias: String = ""
    var enfermedadesPreexistentes: String = ""
    var observaciones: String = ""
    
    // Función estrella: Convierte la clase en un diccionario para Firebase
    func generarDiccionarioParaFirebase() -> [String: Any] {
        return [
            "nombreDueno": nombreDueno,
            "telefono": telefono,
            "correo": correo,
            "direccion": direccion,
            "nombreMascota": nombreMascota,
            "especie": especie,
            "raza": raza,
            "sexo": sexo,
            "fechaNacimiento": fechaNacimiento,
            "peso": peso,
            "esterilizado": esterilizado,
            "alergias": alergias,
            "enfermedadesPreexistentes": enfermedadesPreexistentes,
            "observaciones": observaciones,
            "fechaRegistro": FieldValue.serverTimestamp() // Opcional: marca de tiempo de Firebase
        ]
    }
}
