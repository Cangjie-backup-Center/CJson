package CJson.test

import std.convert.*
import std.time.DateTime
 
import CJson.jsonmacro.*
import CJson.serialization.*

class CustInt64Serializer <: CustJsonSerializable<Int64> {
    public static func fromJson(json: String): Int64 {
        var value = Int64.tryParse(json) ?? 0
        return value * 100
    }

    public static func toJsonValue(value: Int64): JsonValue {
        return JsonInt(value/100)
    }
}

class CustDateTimeSerializer <: CustJsonSerializable<DateTime> {
    public static func fromJson(json: String): DateTime {
        let value = DateTime.parse(json.trimLeft("\"").trimRight("\""))
        return value.addYears(-1)
    }

    public static func toJsonValue(value: DateTime): JsonValue {
        return  JsonString(value.addYears(1).toString())
    }
}
