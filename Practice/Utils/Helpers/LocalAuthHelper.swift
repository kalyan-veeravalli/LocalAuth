import LocalAuthentication

class LocalAuthHelper {
    
    static let shared = LocalAuthHelper()
    
    private init() {}
        
    func authenticateUser(completion : @escaping (Bool) -> Void) {
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error){
            let reason = "Login using Face ID / Touch ID"
            
            context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason){success,authError in
                
                DispatchQueue.main.async {
                    completion(success)
                }
            }
        }else {
            print("Authentication not available")
            completion(false)
        }
    }

}
