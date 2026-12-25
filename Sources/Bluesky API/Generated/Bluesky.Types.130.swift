import Coder_Macros
public import JSON
public import JSON_Macros

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerCreateAppPasswordAppPassword: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var password: String
        @Named("createdAt")
        public var createdAt: String
        public var privileged: Bool?

        public init(name: String, password: String, createdAt: String, privileged: Bool? = nil) {
            self.name = name
            self.password = password
            self.createdAt = createdAt
            self.privileged = privileged
        }
    }
}

extension Bluesky {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComAtprotoServerCreateInviteCodesAccountCodes: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var codes: [String]

        public init(account: String, codes: [String]) {
            self.account = account
            self.codes = codes
        }
    }
}
