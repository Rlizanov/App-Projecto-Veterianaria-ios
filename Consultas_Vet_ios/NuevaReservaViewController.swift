

import UIKit
import CoreData

class NuevaReservaViewController: UIViewController {

    @IBOutlet weak var txtMotivoCita: UITextField!
    @IBOutlet weak var txtNombreDueno: UITextField!
    @IBOutlet weak var txtNombreMascota: UITextField!
    
    // Referencia al contenedor de Core Data
    let contexto = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    

    @IBAction func btnGuardarTocado(_ sender: Any) {
        
        // 1. Validamos que los campos principales no estén vacíos
        guard let mascota = txtNombreMascota.text, !mascota.isEmpty,
              let dueno = txtNombreDueno.text, !dueno.isEmpty,
              let motivo = txtMotivoCita.text, !motivo.isEmpty else {
            
            print("Faltan datos por llenar")
            // Opcional: Aquí podrías mostrar una alerta al usuario pidiendo que llene todo
            return
        }
        
        // 2. Creamos la nueva entidad (INSERT) en el contexto
        let nuevaReserva = Reserva(context: self.contexto)
        
        // 3. Asignamos los valores de los TextFields a los atributos de la base de datos
        nuevaReserva.nombreMascota = mascota
        nuevaReserva.nombreDueno = dueno
        nuevaReserva.motivoCita = motivo
        nuevaReserva.atendido = false // Por defecto, una nueva cita no está atendida
        nuevaReserva.fecha = Date() // Guarda la fecha y hora actual exacta
        
        // 4. Guardamos los cambios permanentemente
        do {
            try contexto.save()
            print("¡Paciente guardado con éxito!")
            
            // 5. Regresamos a la pantalla anterior (la lista) automáticamente
            self.navigationController?.popViewController(animated: true)
            
        } catch {
            print("Error al guardar en Core Data: \(error.localizedDescription)")
        }
    }
    
}
