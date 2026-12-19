# A server that stops cleanly: prints `ready`, runs until asked to stop,
# prints `bye` and exits 0. Needs PowerShell 7 (pwsh).
#
# `I stop` asks politely first: SIGTERM on Linux and macOS, CTRL_BREAK on
# Windows, which .NET reports as SIGQUIT. A PosixSignalRegistration handler
# runs on a thread that has no PowerShell runspace, so a script block cannot
# be the handler: it would fail the moment it ran. The handler is compiled C#
# that only sets a flag, and the script polls it.
Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;

public static class Stopper
{
    public static volatile bool Stop;
    private static PosixSignalRegistration[] registrations;

    public static void Hook()
    {
        registrations = new[]
        {
            PosixSignalRegistration.Create(PosixSignal.SIGINT, Handle),
            PosixSignalRegistration.Create(PosixSignal.SIGTERM, Handle),
            PosixSignalRegistration.Create(PosixSignal.SIGQUIT, Handle),
        };
    }

    private static void Handle(PosixSignalContext context)
    {
        context.Cancel = true;
        Stop = true;
    }
}
'@

[Stopper]::Hook()
'ready'
while (-not [Stopper]::Stop) { Start-Sleep -Milliseconds 100 }
'bye'
