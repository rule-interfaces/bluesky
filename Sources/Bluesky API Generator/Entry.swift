#if Generator
    import Bluesky_Lexicon_Command
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

extension Entry {
    static func main() async {
        #if Generator
            if CommandLine.arguments.contains("generate") {
                var lexicon = Bluesky.Lexicon.Command()
                do throws(Bluesky.Lexicon.Command.Error) {
                    try await lexicon.run()
                } catch {
                    fatalError("\(error)")
                }
            }
            await OpenAPI.Generator.Command.main()
        #else
            print("Run with --traits Generator.")
        #endif
    }
}
