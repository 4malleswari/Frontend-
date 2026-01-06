import Foundation

struct ServiceApi {
    
    static let baseURL = "http://localhost/smartroom/"
    
    
    static let Login = baseURL+"login.php"
    
    static let Signup = baseURL+"create_account.php"
    
    static let paintrequest = baseURL+"paint_request.php"
    
    static let paintDesigns = baseURL+"paint_designs.php"
    
    static let getdesigns=baseURL+"get_designs.php"
    
    static let interiorrequest=baseURL+"interior_request.php"
    
    static let interiordesigns=baseURL+"interior_design.php"
    
    static let productlinks=baseURL+"product_links.php"
    
    static let editprofile=baseURL+"edit_profile.php"
    
    static let changepassword=baseURL+"change_password.php"
    
    static let getprofile=baseURL+"get_profile.php"

}
