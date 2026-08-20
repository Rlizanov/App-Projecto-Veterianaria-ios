import UIKit
import FirebaseFirestore // 1. Cambiamos CoreData por Firestore
import FirebaseAuth      // 2. Importamos Auth para el ID del veterinario

class RegistrarCitaVC: UIViewController {

    @IBOutlet weak var txtMotivoCita: UITextField!
    @IBOutlet weak var txtNombreDueno: UITextField!
    @IBOutlet weak var txtNombreMascota: UITextField!

    @IBOutlet weak var datePickerCita: UIDatePicker!
    
    // Instancia de la base de datos de Firestore
    let db = Firestore.firestore()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        datePickerCita.minimumDate = Date()
    }
    
    @IBAction func btnGuardarTocado(_ sender: Any) {
        
        // 1. Validamos que los campos principales no estén vacíos
        guard let mascota = txtNombreMascota.text, !mascota.isEmpty,
              let dueno = txtNombreDueno.text, !dueno.isEmpty,
              let motivo = txtMotivoCita.text, !motivo.isEmpty else {
      
            Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "Por favor, completa todos los campos de la cita.")
            return
        }
        
        let fechaSeleccionada = datePickerCita.date
        
        // 2. Preparamos el diccionario con los datos de la cita (Igual que con los pacientes)
        var datosCita: [String: Any] = [
            "nombreMascota": mascota,
            "nombreDueno": dueno,
            "motivoCita": motivo,
            "atendido": false, // Por defecto, una nueva cita no está atendida
            "fecha": fechaSeleccionada
        ]
        
        // 3. Le inyectamos el ID del veterinario actual
        if let idVeterinario = Auth.auth().currentUser?.uid {
            datosCita["idVeterinario"] = idVeterinario
        }
        
        // 4. Creamos una nueva colección llamada "citas" y guardamos los datos
        db.collection("citas").addDocument(data: datosCita) { error in
            
            if let error = error {
                print("Error al guardar la cita en Firebase: \(error.localizedDescription)")
                Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "No se pudo registrar la cita. Revisa tu conexión.")
            } else {
                print("¡Cita guardada con éxito en Firebase!")
                Utilidades.mostrarAlerta(en: self, titulo: "Éxito", mensaje: "La cita se registró con éxito")
                
                // 5. Regresamos a la pantalla anterior (la lista) automáticamente
                self.navigationController?.popViewController(animated: true)
            }
        }
    }
}
