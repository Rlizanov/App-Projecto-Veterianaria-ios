
import UIKit
import FirebaseFirestore
import FirebaseAuth

class RegistroUsuariosVC: UIViewController {

    @IBOutlet weak var txtRepetirPassword: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtCmvp: UITextField!
    @IBOutlet weak var txtTelefono: UITextField!
    @IBOutlet weak var txtNombres: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        txtPassword.isSecureTextEntry = true
        txtRepetirPassword.isSecureTextEntry = true
    }
    

    @IBAction func btnRegistrarUsuario(_ sender: Any) {
        // 1. Validamos que ningún campo esté vacío
        guard let nombres = txtNombres.text, !nombres.isEmpty,
            let telefono = txtTelefono.text, !telefono.isEmpty,
                      let cmvp = txtCmvp.text, !cmvp.isEmpty,
                      let email = txtEmail.text, !email.isEmpty,
                      let password = txtPassword.text, !password.isEmpty,
                      let repetirPassword = txtRepetirPassword.text, !repetirPassword.isEmpty else {
                    print("Error: Todos los campos son obligatorios.")
                    return
                }
                
                // 2. Validamos las contraseñas
                if password != repetirPassword {
                    print("Error: Las contraseñas no coinciden.")
                    return
                }
                if password.count < 6 {
                    print("Error: La contraseña debe tener mínimo 6 caracteres.")
                    return
                }
                
                // 3. Creamos el usuario en Firebase Auth
                Auth.auth().createUser(withEmail: email, password: password) { resultadoAuth, error in
                    
                    if let error = error {
                        print("Error en Auth: \(error.localizedDescription)")
                        return
                    }
                    
                    // Obtenemos el ID único que Firebase le asignó a este usuario
                    guard let idUsuario = resultadoAuth?.user.uid else { return }
                    
                    // 4. Guardamos los datos extra en Firestore
                    let db = Firestore.firestore()
                    
                    // Creamos el documento JSON a guardar
                    let datosVeterinario: [String: Any] = [
                        "nombres": nombres,
                        "telefono": telefono,
                        "cmvp": cmvp,
                        "email": email,
                        "rol": "Veterinario"
                    ]
                    
                    // Guardamos en la colección "usuarios" asignándole su mismo ID
                    db.collection("usuarios").document(idUsuario).setData(datosVeterinario) { errorFirestore in
                        if let errorFirestore = errorFirestore {
                            print("Error en Firestore: \(errorFirestore.localizedDescription)")
                            Utilidades.mostrarAlerta(en: self, titulo: "Error", mensaje: "No se guardaron los datos: \(errorFirestore.localizedDescription)")
                        } else {
                            print("¡Éxito! Veterinario registrado correctamente en la nube.")
                            Utilidades.mostrarAlerta(en: self, titulo: "¡Éxito!", mensaje: "Veterinario registrado correctamente en la nube.")
                            
                            // Regresamos a la pantalla de Login automáticamente
                            self.navigationController?.popViewController(animated: true)
                        }
                    }
                }
            }
        }
