import UIKit

// class Handelr violate single resopnsabilty princible



protocol ApiManager{
    func requestDataToAPI(from url : URL) async throws -> Data
}

protocol ParserManager{
    func parse<T: Decodable>(data : Data,into type: T.Type) throws -> T
}

protocol DBManager{
    func save<T>(object: T) async throws
}



class ApiManagerIMPL:ApiManager{
    
    func requestDataToAPI(from url : URL) async throws -> Data {
        return Data()
    }
}
class ParserManagerImpl: ParserManager{
    func parse<T: Decodable>(data: Data,into type : T.Type) throws -> T {
        return try JSONDecoder().decode(type, from: data)
    }
    
}
class DBManagerImpl: DBManager{
    func save<T>(object: T) async throws{
        print("saved to database")
    }
    
}

class Handeler{
    private let apiManager: ApiManager
    private let parser: ParserManager
    private let dbManager :DBManager
    
    init(apiManager: ApiManager, parser: ParserManager, dbManager: DBManager){
        self.apiManager = apiManager
        self.parser = parser
        self.dbManager = dbManager
    }
    
    func handle<T : Decodable>(url : URL) async throws -> T {
        let rawData = try await apiManager.requestDataToAPI(from: url)
        
        let myObject: T = try parser.parse(data: rawData, into: T.self)
        
        try await dbManager.save(object: myObject)
        
        return myObject
    }
}
// _________________________________________

//class UsserFetcher {
//    
//    func fetchUsers(onComplete: @escaping ([User]) -> Void){
//        let session = URLSession.shared
//        let url = URL(String : "")!
//        session.dataTask(with: url){
//            (data, _ , error) in
//            guard let data = data else{
//                print(error)
//                onComplete([])
//                return
//            }
//            let decoder = JsonDecoder()
//            let decoded = tru? decoder.decode([User].self, from : data)
//            onComplete(decoded ?? [])
//        }
//    }
//}
struct User : Decodable{
    let name : String
}
class UserFetcher{
    private let apiManager: ApiManager
    private let parser: ParserManager
    
    init(apiManager : ApiManager, parser: ParserManager){
        self.apiManager = apiManager
        self.parser = parser
    }
    func fetchUsers(url : URL) async throws -> [User]{
        let data = try await apiManager.requestDataToAPI(from: url)
        return try parser.parse(data: data, into: [User].self)
    }
}

//_________________________________________
//protocol GestrueProtocol{
//    func didTap()
//    func didDoubleTap()
//    func didLongPress()
//}
//
//class SuperButton : GestrueProtocol{
//    func didTap() {
//        // send tap action
//    }
//    
//    func didDoubleTap() {
//        // send  double tap action
//
//    }
//    
//    func didLongPress() {
//        // send long tap action
//
//    }
//    
//}
//
//class PoorButton : GestrueProtocol{
//    func didTap() {
//        // send tap action
//    }
//    
//    func didDoubleTap() {
//        // send  double tap action
//
//    }
//    
//    func didLongPress() {
//        // send long tap action
//
//    }
//    
//}

protocol TapGesture {
    func didTap()
}

protocol DoubleTapGesture {
    func didDoubleTap()
}

protocol LongPressGesture {
    func didLongPress()
}

class SuperButton: TapGesture, DoubleTapGesture, LongPressGesture {
    func didTap() { /* send tap action */ }
    func didDoubleTap() { /* send double tap action */ }
    func didLongPress() { /* send long tap action */ }
}

class PoorButton: TapGesture {
    func didTap() { /* send tap action */ }
}
