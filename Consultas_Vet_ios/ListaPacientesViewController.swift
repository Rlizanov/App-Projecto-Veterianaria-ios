

import UIKit
import CoreData

class ListaPacientesViewController: UIViewController {

    @IBOutlet weak var tablaPacientes: UITableView!
    
    var listaPacientes = [Reserva]()
    
    // 2. Referencia al contexto de Core Data
        let contexto = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tablaPacientes.delegate = self
        tablaPacientes.dataSource = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            
            // Ejecutamos la lectura cada vez que la pantalla está a punto de aparecer
            leerPacientes()
        }
    
    func leerPacientes() {
            let solicitud: NSFetchRequest<Reserva> = Reserva.fetchRequest()
            
            do {
                // Extraemos los datos y los guardamos en nuestro arreglo
                listaPacientes = try contexto.fetch(solicitud)
                
                print("Mascotas recuperadas de Core Data: \(listaPacientes.count)")
                
                
                // Le pedimos a la tabla que se actualice visualmente
                tablaPacientes.reloadData()
            } catch {
                print("Error al leer los pacientes: \(error.localizedDescription)")
            }
        }
 

}

extension ListaPacientesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaPacientes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tablaPacientes.dequeueReusableCell(withIdentifier: "celda", for: indexPath)
        
        // Obtenemos el paciente de la fila actual
        let paciente = listaPacientes[indexPath.row]
        
        // Mostramos el nombre de la mascota y el motivo de la cita
        celda.textLabel?.text = paciente.nombreMascota
        celda.detailTextLabel?.text = "Dueño: \(paciente.nombreDueno ?? "") | Motivo: \(paciente.motivoCita ?? "")"
        
        return celda
    }
}
