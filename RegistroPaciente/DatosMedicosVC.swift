import UIKit

class DatosMedicosVC: UIViewController {
    
    @IBOutlet weak var alergiasTextField: UITextField!
    @IBOutlet weak var enfermedadesTextField: UITextField!
    @IBOutlet weak var observacionesTextField: UITextField!
    
    var data: RegistroPacienteData!
    
    @IBAction func guardarTapped(_ sender: Any) {
        data.alergias = alergiasTextField.text ?? ""
        data.enfermedadesPreexistentes = enfermedadesTextField.text ?? ""
        data.observaciones = observacionesTextField.text ?? ""
        
        guardarPaciente(data)
    }
    
    @IBAction func atrasTapped(_ sender: Any) {
        if let parent = self.parent?.parent as? RegistroMascotaContainerVC {
            parent.goToPreviousPage()
        }
    }
    
    func guardarPaciente(_ data: RegistroPacienteData) {
        // Aquí más adelante conectamos Core Data / Firebase / tu API
        print("Paciente guardado: \(data.nombreMascota), dueño: \(data.nombreDueno)")
        
        // Regresa a la pantalla anterior (ej. Home)
        self.view.window?.rootViewController?.dismiss(animated: true)
    }
}
