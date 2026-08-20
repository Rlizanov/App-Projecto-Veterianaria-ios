import UIKit

class DuenoVC: UIViewController {
    
    @IBOutlet weak var nombreTextField: UITextField!
    @IBOutlet weak var telefonoTextField: UITextField!
    @IBOutlet weak var correoTextField: UITextField!
    @IBOutlet weak var direccionTextField: UITextField!
    
    var data: RegistroPacienteData = RegistroPacienteData()
    
    @IBAction func siguienteTapped(_ sender: Any) {
        guard let nombre = nombreTextField.text, !nombre.isEmpty else {
       
            Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "Ingresa el nombre del dueño:")
            return
        }
        
        data.nombreDueno = nombre
        data.telefono = telefonoTextField.text ?? ""
        data.correo = correoTextField.text ?? ""
        data.direccion = direccionTextField.text ?? ""
        
        performSegue(withIdentifier: "irMascota", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irMascota" {
            let mascotaVC = segue.destination as! MascotaVC
            mascotaVC.data = data
        }
    }
    
      
}
