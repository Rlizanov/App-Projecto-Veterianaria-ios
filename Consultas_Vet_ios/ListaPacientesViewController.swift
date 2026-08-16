import UIKit
import CoreData

class ListaPacientesViewController: UIViewController {

    @IBOutlet weak var tablaPacientes: UITableView!
    
    var listaPacientes = [Reserva]()
    
    let contexto = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tablaPacientes.delegate = self
        tablaPacientes.dataSource = self
        
        // Estilo general para la tabla
        tablaPacientes.backgroundColor = UIColor.systemGroupedBackground
        tablaPacientes.separatorStyle = .singleLine
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        leerPacientes()
    }
    
    func leerPacientes() {
        let solicitud: NSFetchRequest<Reserva> = Reserva.fetchRequest()
        
        do {
            listaPacientes = try contexto.fetch(solicitud)
            print("Mascotas recuperadas de Core Data: \(listaPacientes.count)")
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
        // Usamos la celda por defecto con identificador "celda"
        let celda = tableView.dequeueReusableCell(withIdentifier: "celda", for: indexPath)
        
        let paciente = listaPacientes[indexPath.row]
        
        // Asignación de datos
        celda.textLabel?.text = paciente.nombreMascota ?? "Sin nombre"
        celda.detailTextLabel?.text = "Dueño: \(paciente.nombreDueno ?? "No registrado") | Motivo: \(paciente.motivoCita ?? "Ninguno")"
        
        // --- ESTILOS VISUALES ---
        // 1. Título principal (Nombre de la Mascota) destacado
        celda.textLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        celda.textLabel?.textColor = UIColor.systemIndigo
        
        // 2. Subtítulo (Dueño y Motivo) sutil y legible
        celda.detailTextLabel?.font = UIFont.systemFont(ofSize: 13)
        celda.detailTextLabel?.textColor = UIColor.darkGray
        
        // 3. Fondo limpio para la celda
        celda.backgroundColor = UIColor.secondarySystemGroupedBackground
        
        return celda
    }
}
