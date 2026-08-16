import UIKit

class MascotaVC: UIViewController {
    
    @IBOutlet weak var nombreTextField: UITextField!
    @IBOutlet weak var especieTextField: UITextField!
    @IBOutlet weak var razaTextField: UITextField!
    @IBOutlet weak var sexoTextField: UITextField!
    @IBOutlet weak var fechaNacimientoTextField: UITextField!
    @IBOutlet weak var pesoTextField: UITextField!
    @IBOutlet weak var esterilizadoSwitch: UISwitch!
    
    var data: RegistroPacienteData!
    
    @IBAction func siguienteTapped(_ sender: Any) {
        guard let nombre = nombreTextField.text, !nombre.isEmpty else {
            mostrarAlerta("Ingresa el nombre de la mascota")
            return
        }
        
        data.nombreMascota = nombre
        data.especie = especieTextField.text ?? ""
        data.raza = razaTextField.text ?? ""
        data.sexo = sexoTextField.text ?? ""
        data.peso = Double(pesoTextField.text ?? "") ?? 0
        //data.esterilizado = esterilizadoSwitch?.isOn ?? false
        data.esterilizado = esterilizadoSwitch.isOn  // sin el "?" ahora
        
        if let parent = self.parent?.parent as? RegistroMascotaContainerVC {
            parent.goToNextPage()
        }
    }
    
    @IBAction func atrasTapped(_ sender: Any) {
        if let parent = self.parent?.parent as? RegistroMascotaContainerVC {
            parent.goToPreviousPage()
        }
    }
    
    func mostrarAlerta(_ mensaje: String) {
        let alert = UIAlertController(title: "Falta información", message: mensaje, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
