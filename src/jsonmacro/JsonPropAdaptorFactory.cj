macro package CJson.jsonmacro

import std.collection.HashMap

/*
* The factory for json adaptors
*/
class JsonPropAdaptorFactory {
    private let map: HashMap<String, String> = HashMap()
    private static const separator = ":"
    private var adaptorCount: Int8 = 0
    
    /*
    * Registers the adaptor by propName
    * @param propName the propName
    * @param adaptor the adaptor to register
    */
    public func registrer(propName: String, serializer: String) {
        this.adaptorCount += 1
        map.put(propName, serializer)
    } 

    /*
    * Tests if the adaptor by propName exists
    * @param propName the propName
    * @return Bool true if eixsts
    */  
    public func hasAdaptor(propName: String): Bool {
        return map.contains(propName)
    }

    /*
    * Gets the count of adaptor
    * @return Int8 the adaptor count
    */ 
    public func getAdaptorCount(): Int8 {
        return this.adaptorCount
    }

    /*
    * Gets the json adaptor by identifier
    * @param identifier the identifier
    * @return String the adaptor name for given propName
    */
    public func getAdaptor(propName: String): String {
        return map.get(propName)
        .getOrThrow({  => AdaptorMissingException("No adaptor registered for ${propName}") })
    }
}