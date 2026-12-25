public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoLabelDefsLabelValueDefinitionStrings: Hashable, Sendable, JSON.Coded {
        public var lang: String
        public var name: String
        public var description: String

        public init(lang: String, name: String, description: String) {
            self.lang = lang
            self.name = name
            self.description = description
        }
    }
}
