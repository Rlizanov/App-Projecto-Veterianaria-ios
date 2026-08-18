import UIKit
import FirebaseFirestore
import FirebaseAuth // Necesario para filtrar solo los pacientes de este doctor

// Estructura ligera para recibir los datos de Firestore
struct PacienteModelo {
    let idDocumento: String
    let nombreMascota: String
    let nombreDueno: String
    let especie: String
}

class ListadoMascotasVC: UIViewController {

    @IBOutlet weak var tablaPacientes: UITableView!
    
    // Cambiamos el arreglo de Core Data por nuestro nuevo modelo
    var listaPacientes = [PacienteModelo]()
    
    // Conexión a la base de datos
    let db = Firestore.firestore()
    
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
        // 1. Obtenemos el ID del veterinario logueado
        guard let idVeterinario = Auth.auth().currentUser?.uid else { return }
        
        // 2. Buscamos en la colección "pacientes", pero SOLO los de este doctor
        db.collection("pacientes")
          .whereField("idVeterinario", isEqualTo: idVeterinario)
          .getDocuments { (querySnapshot, error) in
            
            if let error = error {
                print("Error al leer los pacientes de Firebase: \(error.localizedDescription)")
                return
            }
            
            // Limpiamos la lista para evitar duplicados al recargar
            self.listaPacientes.removeAll()
            
            // 3. Recorremos los documentos descargados
            for documento in querySnapshot!.documents {
                let datos = documento.data()
                
                // Extraemos los campos (con valores por defecto por seguridad)
                let nombreM = datos["nombreMascota"] as? String ?? "Sin nombre"
                let nombreD = datos["nombreDueno"] as? String ?? "Desconocido"
                let especie = datos["especie"] as? String ?? "No especificada"
                
                // Armamos nuestro objeto paciente
                let nuevoPaciente = PacienteModelo(idDocumento: documento.documentID,
                                                   nombreMascota: nombreM,
                                                   nombreDueno: nombreD,
                                                   especie: especie)
                
                // Lo agregamos a la tabla
                self.listaPacientes.append(nuevoPaciente)
            }
            
            // 4. Refrescamos la interfaz gráfica (siempre en el hilo principal)
            DispatchQueue.main.async {
                print("Mascotas recuperadas de Firebase: \(self.listaPacientes.count)")
                self.tablaPacientes.reloadData()
            }
        }
    }
}

extension ListadoMascotasVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaPacientes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let celda = tableView.dequeueReusableCell(withIdentifier: "celda", for: indexPath)
        let paciente = listaPacientes[indexPath.row]
        
        // Asignación de datos (Cambiamos Motivo por Especie)
        celda.textLabel?.text = paciente.nombreMascota
        celda.detailTextLabel?.text = "Dueño: \(paciente.nombreDueno) | Especie: \(paciente.especie)"
        
        // --- ESTILOS VISUALES ---
        celda.textLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        celda.textLabel?.textColor = UIColor.systemIndigo
        
        celda.detailTextLabel?.font = UIFont.systemFont(ofSize: 13)
        celda.detailTextLabel?.textColor = UIColor.darkGray
        
        celda.backgroundColor = UIColor.secondarySystemGroupedBackground
        
        return celda
    }
}
