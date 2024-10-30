macro package CJson.jsonmacro

import std.ast.*

/*
* Core implementation of JsonAdaptor for generic
*/
abstract class GenericAdaptor <: Adaptor & JsonAdaptor {
    protected var adaptorFactory: JsonAdaptorFactory
    
    public init(defalutValueExprStore: DefaultValueExprStore, adaptorFactory: JsonAdaptorFactory) {
        super(defalutValueExprStore)
        this.adaptorFactory = adaptorFactory
    }

    protected func getContainerIdentifier(): String {
        return thisType.getOrThrow().getTypeName()
    }

    protected func getGenericType(): TypeNode {
        return (thisType.getOrThrow() as RefType).getOrThrow().typeArguments[0]
    }
    
    protected func getGenericTypeName(): String {
        return getGenericType().getTypeName()
    }

    public func getGenericTypeAdaptor(): JsonAdaptor {
        return adaptorFactory.getAdaptor(getGenericTypeName())
    }


}