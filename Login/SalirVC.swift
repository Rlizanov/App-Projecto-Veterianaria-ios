

import UIKit
import FirebaseAuth
import FirebaseFirestore

class SalirVC: UIViewController {

    @IBOutlet weak var txtTelefono: UITextField!
    @IBOutlet weak var txtNumColegiatura: UITextField!
    @IBOutlet weak var txtCorreoElectronico: UITextField!
    @IBOutlet weak var txtNombreCompleto: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        cargarDatosPerfil()
       
    }
    
    func cargarDatosPerfil() {
            // 1. Obtenemos el ID del doctor que tiene la sesión activa actualmente
            guard let idUsuario = Auth.auth().currentUser?.uid else { return }
            
            let db = Firestore.firestore()
            
            // 2. Vamos a la colección "usuarios" y buscamos el documento con ese ID
            db.collection("usuarios").document(idUsuario).getDocument { (documento, error) in
                
                if let error = error {
                    print("Error al cargar el perfil: \(error.localizedDescription)")
                    return
                }
                
                // 3. Si el documento existe, extraemos el JSON y lo pintamos en pantalla
                if let documento = documento, documento.exists {
                    let datos = documento.data()
                    
                    // 4. Asignamos los valores a los Text Fields
                    // Usamos as? String para asegurar que el dato es texto
                    // El "??" es un valor por defecto en caso de que el dato venga vacío
                    self.txtNombreCompleto.text = datos?["nombres"] as? String ?? "Sin nombre"
                    self.txtCorreoElectronico.text = datos?["email"] as? String ?? "Sin correo"
                    self.txtNumColegiatura.text = datos?["cmvp"] as? String ?? "-"
                    self.txtTelefono.text = datos?["telefono"] as? String ?? "-"
                }
            }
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
