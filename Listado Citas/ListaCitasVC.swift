import UIKit
import FirebaseFirestore
import FirebaseAuth

// 1. Estructura ligera para recibir los datos de las citas
struct CitaModelo {
    let idDocumento: String
    let nombreMascota: String
    let nombreDueno: String
    let motivoCita: String
    let atendido: Bool
}

class ListaCitasVC: UIViewController {

    // Asegúrate de conectar este IBOutlet a tu TableView en el Storyboard
  
    @IBOutlet weak var tablaCitas: UITableView!
    
    var listaCitas = [CitaModelo]()
    let db = Firestore.firestore()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tablaCitas.delegate = self
        tablaCitas.dataSource = self
        
        // Estilo general para la tabla
        tablaCitas.backgroundColor = UIColor.systemGroupedBackground
        tablaCitas.separatorStyle = .singleLine
    }
    
    // Usamos viewWillAppear para que se recargue cada vez que entras a la pantalla
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        leerCitas()
    }
    
    func leerCitas() {
        // 1. Obtenemos el ID del veterinario logueado
        guard let idVeterinario = Auth.auth().currentUser?.uid else { return }
        
        // 2. Buscamos en la colección "citas" SOLO las que pertenecen a este doctor
        db.collection("citas")
          .whereField("idVeterinario", isEqualTo: idVeterinario)
          .getDocuments { (querySnapshot, error) in
            
            if let error = error {
                print("Error al leer las citas de Firebase: \(error.localizedDescription)")
                return
            }
            
            self.listaCitas.removeAll()
            
            // 3. Recorremos los documentos descargados
            for documento in querySnapshot!.documents {
                let datos = documento.data()
                
                let mascota = datos["nombreMascota"] as? String ?? "Sin nombre"
                let dueno = datos["nombreDueno"] as? String ?? "Desconocido"
                let motivo = datos["motivoCita"] as? String ?? "Sin especificar"
                let estadoAtendido = datos["atendido"] as? Bool ?? false
                
                let nuevaCita = CitaModelo(idDocumento: documento.documentID,
                                           nombreMascota: mascota,
                                           nombreDueno: dueno,
                                           motivoCita: motivo,
                                           atendido: estadoAtendido)
                
                self.listaCitas.append(nuevaCita)
            }
            
            // 4. Refrescamos la interfaz gráfica en el hilo principal
            DispatchQueue.main.async {
                print("Citas recuperadas de Firebase: \(self.listaCitas.count)")
                self.tablaCitas.reloadData()
            }
        }
    }
}

// MARK: - Configuración de la Tabla
extension ListaCitasVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaCitas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        // IMPORTANTE: Asegúrate de que el Identifier de tu celda en el Storyboard sea "celdaCita"
        // y que el Style esté configurado como "Subtitle"
        let celda = tableView.dequeueReusableCell(withIdentifier: "celdaCita", for: indexPath)
        let cita = listaCitas[indexPath.row]
        
        // Asignación de datos
        celda.textLabel?.text = cita.nombreMascota
        celda.detailTextLabel?.text = "Dueño: \(cita.nombreDueno) | Motivo: \(cita.motivoCita)"
        
        // --- ESTILOS VISUALES ---
        celda.textLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        celda.textLabel?.textColor = UIColor.systemIndigo
        
        celda.detailTextLabel?.font = UIFont.systemFont(ofSize: 13)
        celda.backgroundColor = UIColor.secondarySystemGroupedBackground
        
        // Pequeño detalle visual: Cambiamos el color del subtítulo si ya fue atendido
        if cita.atendido {
            celda.detailTextLabel?.textColor = UIColor.systemGreen
            celda.detailTextLabel?.text! += " (Completada)"
        } else {
            celda.detailTextLabel?.textColor = UIColor.darkGray
        }
        
        return celda
    }
}
