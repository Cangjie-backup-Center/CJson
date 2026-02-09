## v1.0.1
 -版本适配cangjie version 1.1.0
 -适配stdx

## v1.0.0
首版本，通过提供以下宏，来简化仓颉代码中 JSON 序列化和反序列化的开发：
 - 提供@JsonSerializable标记被序列化/反序列化对象
 - 提供@JsonName["alias"]定制属性的序列化键值
 - 提供@JsonIgnore标记需要被忽略的属性
 - 提供@JsonCust[ClassName]定制属性的序列换反序列化过程(ClassName <:CustJsonSerializable<T>)