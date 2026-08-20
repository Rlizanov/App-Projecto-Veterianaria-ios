import UIKit
import FirebaseFirestore
import FirebaseAuth // Importamos Auth para saber qué doctor está registrando

class DatosMedicosVC: UIViewController {
    
    @IBOutlet weak var alergiasTextField: UITextField!
    @IBOutlet weak var enfermedadesTextField: UITextField!
    @IBOutlet weak var observacionesTextField: UITextField!
    
    var data: RegistroPacienteData!
    
    // Instancia de la base de datos
    let db = Firestore.firestore()
    
    @IBAction func guardarTapped(_ sender: Any) {
        // 1. Terminamos de llenar los últimos datos en la clase
        data.alergias = alergiasTextField.text ?? ""
        data.enfermedadesPreexistentes = enfermedadesTextField.text ?? ""
        data.observaciones = observacionesTextField.text ?? ""
        
        // 2. Ejecutamos la subida
        guardarPaciente(data)
    }
    
    func guardarPaciente(_ data: RegistroPacienteData) {
        
        // Obtenemos el diccionario con toda la info del dueño y la mascota
        var datosAguardar = data.generarDiccionarioParaFirebase()
        
        // Le inyectamos el ID del veterinario que tiene la sesión iniciada
        if let idVeterinario = Auth.auth().currentUser?.uid {
            datosAguardar["idVeterinario"] = idVeterinario
        }
        
        // Creamos la nueva colección "pacientes" y subimos el documento
        db.collection("pacientes").addDocument(data: datosAguardar) { error in
            
            if let error = error {
                print("Error al guardar en Firebase: \(error.localizedDescription)")
                Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "No se pudo registrar al paciente. Revisa tu conexión.")
                
            } else {
                print("¡Paciente guardado exitosamente en Firebase!")
                Utilidades.mostrarAlerta(en: self, titulo: "Exito", mensaje: "La mascota se guardo con exito")
                
                // Buscamos el Menú Principal en el historial de navegación para regresar exactamente ahí
                if let historialPantallas = self.navigationController?.viewControllers {
                    for pantalla in historialPantallas {
                        // Verifica que "MenuViewController" sea el nombre exacto de la clase de tu menú
                        if pantalla is MenuViewController {
                            self.navigationController?.popToViewController(pantalla, animated: true)
                            return
                        }
                    }
                }
                
                // Plan de respaldo por si acaso (solo retrocede una pantalla)
                self.navigationController?.popViewController(animated: true)
            }
        }
    }
}
