

import UIKit
import FirebaseAuth

class SalirVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

 
  
    @IBAction func btnCerrarSesion(_ sender: Any) {
        do {
                    // 1. Le damos la orden a Firebase de cerrar la sesión local
                    try Auth.auth().signOut()
                    
                    // 2. Destruimos el historial de pantallas y regresamos al inicio (Login)
                    self.navigationController?.popToRootViewController(animated: true)
                    
                } catch let error {
                    // 3. Usamos tu clase reutilizable si algo sale mal
                    Utilidades.mostrarAlerta(en: self,
                                             titulo: "Error al salir",
                                             mensaje: "No se pudo cerrar la sesión: \(error.localizedDescription)")
                }
            }
        }
