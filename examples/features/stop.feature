Feature: stopping a server cleanly, the same on every OS

  # `I stop` asks politely (SIGTERM; CTRL_BREAK on Windows), waits
  # `stop_grace_secs`, then kills. A server that handles that request prints
  # its last line and exits 0. The three servers in examples/servers each do,
  # and each comments the platform detail it handles. They are started with
  # the argv form, so no shell is involved and the same rows run everywhere.

  Background:
    Given I use "servers" exec

  Scenario Outline: <server> leaves a final buffer and a readable exit
    Given I start the "server" process running "<program>" with arguments:
      | argument |
      | <script> |
    # pwsh compiles its signal handler before it prints `ready`, which takes
    # a few seconds. It runs a script file, so a Windows machine whose
    # execution policy is Restricted refuses it; the CI images do not.
    And I expect the next assertion to pass within "30" seconds
    And the "server" process output contains "ready"
    When I stop the "server" process
    Then the "server" process should have exited with code 0
    # contains, not equals: PowerShell ends its lines with \r\n.
    And the "server" process output contains "bye"
    When extract "(\w+)\s*$" from the "server" process output as "lastWord"
    Then variable "lastWord" should be equal to "bye"

    Examples:
      | server     | program | script     |
      | node       | node    | server.js  |
      | Python     | python3 | server.py  |
      | PowerShell | pwsh    | server.ps1 |
