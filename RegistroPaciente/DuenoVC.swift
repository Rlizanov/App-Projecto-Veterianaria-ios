import UIKit

class DuenoVC: UIViewController {
    
    @IBOutlet weak var nombreTextField: UITextField!
    @IBOutlet weak var telefonoTextField: UITextField!
    @IBOutlet weak var correoTextField: UITextField!
    @IBOutlet weak var direccionTextField: UITextField!
    
    var data: RegistroPacienteData!
    
    @IBAction func siguienteTapped(_ sender: Any) {
        guard let nombre = nombreTextField.text, !nombre.isEmpty else {
            mostrarAlerta("Ingresa el nombre del dueño")
            return
        }
        
        data.nombreDueno = nombre
        data.telefono = telefonoTextField.text ?? ""
        data.correo = correoTextField.text ?? ""
        data.direccion = direccionTextField.text ?? ""
        
        if let parent = self.parent?.parent as? RegistroMascotaContainerVC {
            parent.goToNextPage()
        }
    }
    
    func mostrarAlerta(_ mensaje: String) {
        let alert = UIAlertController(title: "Falta información", message: mensaje, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
