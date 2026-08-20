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
            Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "Ingresa el nombre de la mascota")
            return
        }
        
        data.nombreMascota = nombre
        data.especie = especieTextField.text ?? ""
        data.raza = razaTextField.text ?? ""
        data.sexo = sexoTextField.text ?? ""
        // Añadimos la captura de la fecha
        data.fechaNacimiento = fechaNacimientoTextField.text ?? ""
        data.peso = Double(pesoTextField.text ?? "") ?? 0
        data.esterilizado = esterilizadoSwitch.isOn
        
        performSegue(withIdentifier: "irDatosMedicos", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irDatosMedicos" {
            let medicosVC = segue.destination as! DatosMedicosVC
            medicosVC.data = data
        }
    }
    

}
