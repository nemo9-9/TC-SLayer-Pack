'?????????????????????????????????????????????????????????????????????????????????????????????????????????????????
' Bitness.vbs ™SLayer — разрядность и тип PE-файла для WinScriptAdv.wdx
'   content  : x32 / x64 / ARM32 / ARM64 / IA64 / RISC-V32 / RISC-V64, иначе "PE0x" + Hex(machine); не-PE — пусто
'   content1 : PE32 / PE32+; для .NET-сборок: AnyCPU / AnyCPU32 / x86 .NET; не-PE — пусто
'?????????????????????????????????????????????????????????????????????????????????????????????????????????????????
Dim oFSO, oStream, b2, b4, ok, peOff, machine, magic, ddStart
Dim comRva, nSec, optSize, secTable, i, secBase, vSize, vAddr, rOff
Dim hdrOff, corFlags

content = ""
content1 = ""

On Error Resume Next
Set oFSO = CreateObject("Scripting.FileSystemObject")
If oFSO.FileExists(filename) Then
  Set oStream = CreateObject("ADODB.Stream")
  oStream.Type = 1
  oStream.Open
  oStream.LoadFromFile filename

  '??? 1. Сигнатура MZ
  ok = False
  oStream.Position = 0
  b2 = oStream.Read(2)
  If LenB(b2) = 2 Then
    If AscB(MidB(b2, 1, 1)) = &H4D And AscB(MidB(b2, 2, 1)) = &H5A Then ok = True
  End If

  '??? 2. Смещение PE-заголовка и сигнатура PE\0\0
  If ok Then
    ok = False
    oStream.Position = &H3C
    b4 = oStream.Read(4)
    If LenB(b4) = 4 Then
      peOff = AscB(MidB(b4, 1, 1)) + 256 * AscB(MidB(b4, 2, 1)) + 65536 * AscB(MidB(b4, 3, 1)) + 16777216 * AscB(MidB(b4, 4, 1))
      If peOff >= 0 And peOff <= 1048576 Then
        oStream.Position = peOff
        b4 = oStream.Read(4)
        If LenB(b4) = 4 Then
          If AscB(MidB(b4, 1, 1)) = &H50 And AscB(MidB(b4, 2, 1)) = &H45 And AscB(MidB(b4, 3, 1)) = 0 And AscB(MidB(b4, 4, 1)) = 0 Then ok = True
        End If
      End If
    End If
  End If

  '??? 3. Поле Machine -> content, поле Magic -> content1
  If ok Then
    oStream.Position = peOff + 4
    b2 = oStream.Read(2)
    If LenB(b2) = 2 Then
      machine = AscB(MidB(b2, 1, 1)) + 256 * AscB(MidB(b2, 2, 1))
      Select Case machine
        Case 332                       ' 0x014C
          content = "x32"
        Case 448, 450, 452, 3008       ' 0x01C0, 0x01C2, 0x01C4, 0x0BC0
          content = "ARM32"
        Case 34404                     ' 0x8664
          content = "x64"
        Case 43620                     ' 0xAA64
          content = "ARM64"
        Case 512                       ' 0x0200
          content = "IA64"
        Case 20530                     ' 0x5032
          content = "RISC-V32"
        Case 20580                     ' 0x5064
          content = "RISC-V64"
        Case Else
          content = "PE0x" & Hex(machine)
      End Select
    End If

    oStream.Position = peOff + 24
    b2 = oStream.Read(2)
    If LenB(b2) = 2 Then
      magic = AscB(MidB(b2, 1, 1)) + 256 * AscB(MidB(b2, 2, 1))
      If magic = &H10B Then
        content1 = "PE32"
        ddStart = peOff + 120
      ElseIf magic = &H20B Then
        content1 = "PE32+"
        ddStart = peOff + 136
      Else
        content1 = "PE0x" & Hex(magic)
      End If

      '??? 4. .NET-сборки: уточняем по CorFlags из CLR-заголовка
      If magic = &H10B Or magic = &H20B Then
        oStream.Position = ddStart + 112
        b4 = oStream.Read(4)
        If LenB(b4) = 4 Then
          comRva = AscB(MidB(b4, 1, 1)) + 256 * AscB(MidB(b4, 2, 1)) + 65536 * AscB(MidB(b4, 3, 1)) + 16777216 * AscB(MidB(b4, 4, 1))
          If comRva > 0 Then
            oStream.Position = peOff + 6
            b2 = oStream.Read(2)
            If LenB(b2) = 2 Then nSec = AscB(MidB(b2, 1, 1)) + 256 * AscB(MidB(b2, 2, 1))
            oStream.Position = peOff + 20
            b2 = oStream.Read(2)
            If LenB(b2) = 2 Then optSize = AscB(MidB(b2, 1, 1)) + 256 * AscB(MidB(b2, 2, 1))

            If nSec > 0 And nSec < 100 Then
              secTable = peOff + 24 + optSize
              hdrOff = -1
              For i = 0 To nSec - 1
                secBase = secTable + i * 40
                vAddr = -1
                vSize = 0
                oStream.Position = secBase + 12
                b4 = oStream.Read(4)
                If LenB(b4) = 4 Then vAddr = AscB(MidB(b4, 1, 1)) + 256 * AscB(MidB(b4, 2, 1)) + 65536 * AscB(MidB(b4, 3, 1)) + 16777216 * AscB(MidB(b4, 4, 1))
                oStream.Position = secBase + 8
                b4 = oStream.Read(4)
                If LenB(b4) = 4 Then vSize = AscB(MidB(b4, 1, 1)) + 256 * AscB(MidB(b4, 2, 1)) + 65536 * AscB(MidB(b4, 3, 1)) + 16777216 * AscB(MidB(b4, 4, 1))
                If comRva >= vAddr And comRva < vAddr + vSize Then
                  oStream.Position = secBase + 20
                  b4 = oStream.Read(4)
                  If LenB(b4) = 4 Then rOff = AscB(MidB(b4, 1, 1)) + 256 * AscB(MidB(b4, 2, 1)) + 65536 * AscB(MidB(b4, 3, 1)) + 16777216 * AscB(MidB(b4, 4, 1))
                  hdrOff = comRva - vAddr + rOff
                  Exit For
                End If
              Next

              If hdrOff >= 0 Then
                oStream.Position = hdrOff + 8
                b4 = oStream.Read(4)
                If LenB(b4) = 4 Then
                  corFlags = AscB(MidB(b4, 1, 1)) + 256 * AscB(MidB(b4, 2, 1)) + 65536 * AscB(MidB(b4, 3, 1)) + 16777216 * AscB(MidB(b4, 4, 1))
                  If (corFlags And 2) <> 0 Then
                    content1 = "x86 .NET"
                  ElseIf (corFlags And &H20000) <> 0 Then
                    content1 = "AnyCPU32"
                  Else
                    content1 = "AnyCPU"
                  End If
                End If
              Else
                content1 = content1 & " .NET"
              End If
            End If
          End If
        End If
      End If
    End If
  End If

  oStream.Close
End If
