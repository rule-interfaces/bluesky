#if Generator
    import Bluesky_Lexicon_Command
    import Command
    import OpenAPI_Interface_Command
    import Process
    import Process_Current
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
                    Command.write(error: "Error: \(error)")
                    Process.Exit.normal(1)
                }
            }
            await OpenAPI.Generator.Command.main()
        #else
            print("Run with --traits Generator.")
        #endif
    }
}
