'··· FileDescription.vbs @SLayer — скрипт для WinScriptAdv.wdx
'··· Описание/версия/продукт из ресурса VERSIONINFO.
'··· Главное правило: файл без ресурса версии не разбирается вовсе — признак даёт GetFileVersion (тот же API, что использует Проводник).
'··· В файле может быть несколько ресурсов VERSION (языки, идентификаторы): собираются ВСЕ, значение берётся из первого непустого кандидата.

Dim fso, sh, fld, item, its, i, colName, ext, tmp
Dim d, d1, d2, blob, isPlug

d = "" : d1 = "" : d2 = ""

Set fso = CreateObject("Scripting.FileSystemObject")
ext = LCase(fso.GetExtensionName(filename))
isPlug = InStr("|wcx|wdx|wfx|wlx|wcx64|wdx64|wfx64|wlx64|plg64|sfx|ax|", "|" & ext & "|") > 0

If isPlug Or InStr("|exe|dll|sys|ocx|cpl|scr|mui|drv|", "|" & ext & "|") > 0 Then

  ' ··· Шаг 1. Проводник: только для системных типов ···
  If Not isPlug Then
    Set sh = CreateObject("Shell.Application")
    Set fld = sh.NameSpace(fso.GetParentFolderName(filename))
    If Not fld Is Nothing Then
      Set item = fld.ParseName(fso.GetFileName(filename))
      If Not item Is Nothing Then
        d  = ST(item.ExtendedProperty("FileDescription"))
        d1 = ST(item.ExtendedProperty("FileVersion"))
        d2 = ST(item.ExtendedProperty("ProductName"))
        ' Запасной перебор колонок — только если ExtendedProperty не дал ничего и в файле есть ресурс версии (иначе искать нечего)
        If d = "" And d1 = "" And d2 = "" Then
          On Error Resume Next
          d1 = ST(fso.GetFileVersion(filename))
          On Error GoTo 0
          If d1 <> "" Then
            Set its = fld.Items
            For i = 0 To 500
              colName = ST(fld.GetDetailsOf(its, i))
              If colName = "" Then
                If ST(fld.GetDetailsOf(its, i + 1)) = "" And ST(fld.GetDetailsOf(its, i + 2)) = "" Then Exit For
              Else
                Select Case colName
                  Case "Описание файла", "File description"
                    tmp = ST(fld.GetDetailsOf(item, i)) : If tmp <> "" Then d = tmp
                  Case "Версия файла", "File version"
                    tmp = ST(fld.GetDetailsOf(item, i)) : If tmp <> "" Then d1 = tmp
                  Case "Имя продукта", "Product name"
                    tmp = ST(fld.GetDetailsOf(item, i)) : If tmp <> "" Then d2 = tmp
                End Select
                If d <> "" And d1 <> "" And d2 <> "" Then Exit For
              End If
            Next
          End If
        End If
      End If
    End If
  Else
    ' ··· Плагины TC: только версия через API ···
    On Error Resume Next
    d1 = ST(fso.GetFileVersion(filename))
    On Error GoTo 0
  End If

  ' ··· Шаг 3. Разбор ресурса, только если есть что искать ···
  If d = "" Or d2 = "" Then
    If isPlug Or d1 <> "" Then
      If isPlug Then
        blob = VerBlob(filename, 8388608)   ' плагины: до 8 МБ
      Else
        blob = VerBlob(filename, 4194304)   ' системные типы: до 4 МБ
      End If
      If Len(blob) > 0 Then
        If d = "" Then d = ST(GVI2(blob, "FileDescription"))
        If d2 = "" Then d2 = ST(GVI2(blob, "ProductName"))
      End If
    End If
  End If

  If d = "" Then
    Select Case ext
      Case "wcx", "wcx64" : d = "плагин-архиватор"
      Case "wdx", "wdx64" : d = "контентный плагин"
      Case "wlx", "wlx64" : d = "плагин просмотра"
      Case "wfx", "wfx64" : d = "файловый плагин"
      Case Else           : d = "···"
    End Select
  End If

End If

content = d : content1 = d1 : content2 = d2

' ··· вспомогательные функции ···

Function ST(v)
  ST = ""
  If IsNull(v) Then Exit Function
  ST = Trim("" & v)
End Function

' Чтение cnt байтов со смещения pos в строку "1 символ = 1 байт"
Function BinToStr(st, pos, cnt)
  Dim bin, cv
  BinToStr = ""
  If cnt < 1 Then Exit Function
  On Error Resume Next
  Err.Clear
  st.Position = pos
  bin = st.Read(cnt)
  If Err.Number <> 0 Or Not IsArray(bin) Then
    Err.Clear
    Exit Function
  End If
  If LenB(bin) = 0 Then Exit Function
  Set cv = CreateObject("ADODB.Stream")
  cv.Type = 1
  cv.Open
  cv.Write bin
  cv.Position = 0
  cv.Type = 2
  cv.Charset = "iso-8859-1"
  BinToStr = cv.ReadText
  cv.Close
  Err.Clear
  On Error GoTo 0
End Function

' Разбор заголовков PE: смещение секции ресурсов в файле, её RVA, размер из каталога ресурсов и физический размер секции
Function RsrcInfo(hdr, fSize, ByRef resPtr, ByRef resRVA, ByRef resSize, ByRef secRaw)
  Dim pe, nsec, optSize, optOff, magic, dirBase, i, b
  Dim vSize, vAddr, rawPtr
  RsrcInfo = False : resPtr = 0 : resRVA = 0 : resSize = 0 : secRaw = 0
  On Error Resume Next
  pe = Dwd(hdr, 60)                    ' e_lfanew
  If pe > 0 And pe < 16000 Then
    If Mid(hdr, pe + 1, 4) = "PE" & Chr(0) & Chr(0) Then
      nsec = Wd(hdr, pe + 6)           ' NumberOfSections
      If nsec > 0 And nsec <= 96 Then
        optSize = Wd(hdr, pe + 20)     ' SizeOfOptionalHeader
        optOff = pe + 24
        magic = Wd(hdr, optOff)
        If magic = &H20B Then dirBase = optOff + 112 Else dirBase = optOff + 96
        If dirBase + 24 <= optOff + optSize Then
          resRVA = Dwd(hdr, dirBase + 16)   ' каталог #2 (ресурсы): RVA
          resSize = Dwd(hdr, dirBase + 20)
          If resRVA > 0 And resSize > 0 Then
            For i = 0 To nsec - 1
              b = optOff + optSize + i * 40
              If b + 40 <= Len(hdr) Then
                vSize = Dwd(hdr, b + 8) : vAddr = Dwd(hdr, b + 12) : rawPtr = Dwd(hdr, b + 20)
                If vAddr >= 0 And vSize >= 0 And rawPtr > 0 And rawPtr < fSize Then
                  If vAddr <= resRVA And resRVA < vAddr + vSize Then
                    resPtr = rawPtr + (resRVA - vAddr)
                    secRaw = Dwd(hdr, b + 16)       ' SizeOfRawData секции
                    If secRaw < resSize Then secRaw = resSize
                    RsrcInfo = True
                    Exit For
                  End If
                End If
              End If
            Next
          End If
        End If
      End If
    End If
  End If
  On Error GoTo 0
End Function

' Обход дерева ресурсов: собираются ВСЕ данные типа 16 (RT_VERSION) — на случай нескольких идентификаторов или языков,
' когда первый блок не содержит описания, а последующие содержат. Блоки склеиваются с сохранением выравнивания на 4 байта,
' чтобы заголовки внутри каждого оставались корректными для разбора. Все счетчики ограничены; суммарный объём — не более 2 МБ.
Function WalkResource(st, secOff, resRVA, resSize)
  Dim dir0, dir1, dir2, deBuf, tCnt, i, tName, tOffVal, idOff, idCnt, j, idOffVal
  Dim langOff, langCnt, k, langOffVal, dataRVA, dataSize, dataOff
  Dim acc, accLen, blob
  WalkResource = ""
  acc = "" : accLen = 0
  On Error Resume Next
  dir0 = BinToStr(st, secOff, 2064)          ' заголовок + до 256 записей
  If Len(dir0) < 16 Then Exit Function
  tCnt = Wd(dir0, 12) + Wd(dir0, 14)
  If tCnt < 1 Or tCnt > 256 Then Exit Function
  For i = 0 To tCnt - 1
    tName = Dwd(dir0, 16 + i * 8)            ' знаковое чтение: < 0 = ссылка на имя
    tOffVal = Dwd(dir0, 20 + i * 8)
    If tName = 16 And tOffVal < 0 Then       ' тип VERSION, смещение на поддерево
      idOff = tOffVal And &H7FFFFFFF
      If idOff > 0 And idOff < resSize Then
        dir1 = BinToStr(st, secOff + idOff, 2064)
        idCnt = Wd(dir1, 12) + Wd(dir1, 14)
        If idCnt >= 1 And idCnt <= 256 Then
          For j = 0 To idCnt - 1
            idOffVal = Dwd(dir1, 20 + j * 8)
            If idOffVal < 0 Then
              langOff = idOffVal And &H7FFFFFFF
              If langOff > 0 And langOff < resSize Then
                dir2 = BinToStr(st, secOff + langOff, 2064)
                langCnt = Wd(dir2, 12) + Wd(dir2, 14)
                If langCnt >= 1 And langCnt <= 256 Then
                  For k = 0 To langCnt - 1
                    langOffVal = Dwd(dir2, 20 + k * 8)
                    If langOffVal >= 0 And langOffVal < resSize Then
                      deBuf = BinToStr(st, secOff + langOffVal, 16)   ' лист: RVA+размер данных
                      If Len(deBuf) = 16 Then
                        dataRVA = Dwd(deBuf, 0)
                        dataSize = Dwd(deBuf, 4)
                        If dataRVA >= resRVA And dataSize > 0 And dataSize <= 1048576 Then
                          dataOff = dataRVA - resRVA
                          If dataOff >= 0 And dataOff < resSize And accLen < 2097152 Then
                            blob = BinToStr(st, secOff + dataOff, dataSize)
                            If Len(blob) > 0 Then
                              ' выравнивание накопителя и блоба до кратности 4
                              Do While accLen Mod 4 <> 0
                                acc = acc & Chr(0) : accLen = accLen + 1
                              Loop
                              Do While Len(blob) Mod 4 <> 0
                                blob = blob & Chr(0)
                              Loop
                              acc = acc & blob
                              accLen = accLen + Len(blob)
                            End If
                          End If
                        End If
                      End If
                    End If
                  Next
                End If
              End If
            End If
          Next
        End If
      End If
    End If
  Next
  WalkResource = acc
  On Error GoTo 0
End Function

' Блоб пригоден для разбора: содержит сигнатуру корневого блока
Function ValidBlob(b)
  ValidBlob = False
  If Len(b) < 64 Then Exit Function
  If InStr(1, b, W("VS_VERSION_INFO"), vbBinaryCompare) = 0 Then Exit Function
  ValidBlob = True
End Function

' Извлечение блока VERSIONINFO. fullCap — максимальный размер файла, при котором допустим полный скан, если заголовки PE не разобрались.
' 1) PE-заголовки -> .rsrc -> дерево (все ресурсы VERSION) -> данные.
' 2) если в собранном нет ключей описания/продукта — догоняем поиском сигнатуры внутри секции ресурсов и подклеиваем.
' 3) полный скан — только при неразобранных заголовках: плагины до 8 МБ, системные типы до 4 МБ (их VerBlob и так вызывается только при
'    найденной версии, то есть при живом ресурсе).
Function VerBlob(p, fullCap)
  Dim st, hdr, resPtr, resRVA, resSize, secRaw, blob, sec
  VerBlob = ""
  On Error Resume Next
  Err.Clear
  Set st = CreateObject("ADODB.Stream")
  st.Type = 1
  st.Open
  st.LoadFromFile p
  If Err.Number <> 0 Then
    Err.Clear
    Exit Function
  End If
  blob = ""
  hdr = BinToStr(st, 0, 16384)
  If Len(hdr) > 24 Then
    If RsrcInfo(hdr, st.Size, resPtr, resRVA, resSize, secRaw) Then
      blob = WalkResource(st, resPtr, resRVA, resSize)
      If Not ValidBlob(blob) Then blob = ""
      If InStr(1, blob, W("FileDescription"), vbTextCompare) = 0 Or _
         InStr(1, blob, W("ProductName"), vbTextCompare) = 0 Then
        sec = ScanFallback(st, resPtr, secRaw)
        If Len(sec) > 0 Then
          Do While Len(blob) Mod 4 <> 0
            blob = blob & Chr(0)
          Loop
          blob = blob & sec
        End If
      End If
    ElseIf st.Size <= fullCap Then
      blob = ScanFallback(st, 0, st.Size)
    End If
  End If
  st.Close
  VerBlob = blob
  Err.Clear
  On Error GoTo 0
End Function

' Бинарный поиск корневого блока VS_VERSION_INFO в диапазоне [fromOff, fromOff + maxLen). Каждый кандидат проверяется:
' wType = 0, размер в разумных пределах (не менее 40 — миниатюрный ресурс тоже валиден), начало блока выровнено на 4 байта.
' Куски перекрываются на 32 байта, чтобы сигнатура не разрезалась на стыке.
Function ScanFallback(st, fromOff, maxLen)
  Dim sig, chunkSize, overlap, pos, limit, buf, p, st0, wt, wlen, cand, moved
  ScanFallback = ""
  sig = W("VS_VERSION_INFO")
  chunkSize = 1048576
  overlap = 32
  ' потолок синхронизирован с fullCap для плагинов: сигнатура может лежать и за пределами 4 МБ (случай PEViewer — блок на 4,61 МБ)
  If maxLen > 8388608 Then maxLen = 8388608
  pos = fromOff
  If pos < 0 Then pos = 0
  limit = pos + maxLen
  If limit > st.Size Then limit = st.Size
  Do While pos < limit
    buf = BinToStr(st, pos, chunkSize)
    If Len(buf) = 0 Then Exit Do
    p = InStr(1, buf, sig, vbBinaryCompare)
    Do While p > 0
      st0 = pos + p - 1            ' абсолютное смещение сигнатуры
      If st0 >= fromOff + 6 And (st0 - 6) Mod 4 = 0 Then
        wt = Wd(buf, p - 3)        ' wType корневого блока = 0
        wlen = Wd(buf, p - 7)      ' wLength всего блока
        If wt = 0 And wlen >= 40 And wlen <= 65536 Then
          cand = BinToStr(st, st0 - 6, wlen)
          If Len(cand) = wlen Then
            ScanFallback = cand
            Exit Function
          End If
        End If
      End If
      p = InStr(p + 1, buf, sig, vbBinaryCompare)
    Loop
    moved = Len(buf) - overlap
    If moved < 1 Then Exit Do
    pos = pos + moved
  Loop
End Function

' Строка в UTF-16LE-виде: "abc" -> "a\0b\0c\0"
Function W(t)
  Dim i, r
  r = ""
  For i = 1 To Len(t)
    r = r & Mid(t, i, 1) & Chr(0)
  Next
  W = r
End Function

' WORD (2 байта, little-endian) по нулевому смещению i0
Function Wd(s, i0)
  Wd = 0
  On Error Resume Next
  If i0 >= 0 And i0 + 1 <= Len(s) - 1 Then
    Wd = Asc(Mid(s, i0 + 1, 1)) + 256 * Asc(Mid(s, i0 + 2, 1))
  End If
  On Error GoTo 0
End Function

' DWORD (4 байта, little-endian) по нулевому смещению i0.
' Значение приводится к знаковому 32-битному виду, чтобы битовые операции VBScript не переполнялись на значениях со старшим битом.
Function Dwd(s, i0)
  Dwd = 0
  On Error Resume Next
  Dwd = Wd(s, i0) + Wd(s, i0 + 2) * 65536
  If Dwd >= 2147483648 Then Dwd = Dwd - 4294967296
  On Error GoTo 0
End Function

' Значение ключа в блобе(ах) VERSIONINFO. Перебираются ВСЕ кандидаты, поиск ключа регистронезависимый.
' Заголовок блока String (6 байт) у разных линкеров лежит по-разному: у MSVC 4-выровнен сам заголовок
' (ключ тогда на смещении 2 mod 4), у других — 4-выровнен ключ, а заголовок на 2 mod 4. Принимаются обе раскладки.
' Второй проход — резерв на случай, если линкер записал wType=0 у текстового блока:
' значение принимается только целиком печатное, чтобы не схватить случайное совпадение ключа в данных программы.
Function GVI2(txt, key)
  Dim p, st0, wt, wvl, res
  GVI2 = ""

  ' ··· UTF-16LE, wType = 1, обе раскладки заголовка ···
  p = InStr(1, txt, W(key), vbTextCompare)
  Do While p > 0
    st0 = p - 1
    If st0 >= 6 Then
      wt = Wd(txt, st0 - 2)
      wvl = Wd(txt, st0 - 4)
      If wt = 1 And wvl >= 1 And wvl <= 4096 And ((st0 - 6) Mod 4 = 0 Or st0 Mod 4 = 0) Then
        res = ExtractU16(txt, p, Len(key), wvl)
        If res <> "" Then
          GVI2 = res
          Exit Function
        End If
      End If
    End If
    p = InStr(p + 1, txt, W(key), vbTextCompare)
  Loop

  ' ··· UTF-16LE, резерв: wType = 0 или 1 без привязки к выравниванию ···
  p = InStr(1, txt, W(key), vbTextCompare)
  Do While p > 0
    st0 = p - 1
    If st0 >= 6 Then
      wt = Wd(txt, st0 - 2)
      wvl = Wd(txt, st0 - 4)
      If (wt = 0 Or wt = 1) And wvl >= 1 And wvl <= 4096 Then
        res = ExtractU16(txt, p, Len(key), wvl)
        If res <> "" And Clean(res) Then
          GVI2 = res
          Exit Function
        End If
      End If
    End If
    p = InStr(p + 1, txt, W(key), vbTextCompare)
  Loop

  ' ··· ANSI, wType = 1, обе раскладки заголовка ···
  p = InStr(1, txt, key, vbTextCompare)
  Do While p > 0
    st0 = p - 1
    If st0 >= 6 Then
      wt = Wd(txt, st0 - 2)
      wvl = Wd(txt, st0 - 4)
      If wt = 1 And wvl >= 1 And wvl <= 4096 And ((st0 - 6) Mod 4 = 0 Or st0 Mod 4 = 0) Then
        res = ExtractANS(txt, p, Len(key), wvl)
        If res <> "" Then
          If HasHi(res) Then res = CP1251(res)
          GVI2 = res
          Exit Function
        End If
      End If
    End If
    p = InStr(p + 1, txt, key, vbTextCompare)
  Loop

  ' ··· ANSI, резерв: wType = 0 или 1, значение проверяется на печатность ···
  p = InStr(1, txt, key, vbTextCompare)
  Do While p > 0
    st0 = p - 1
    If st0 >= 6 Then
      wt = Wd(txt, st0 - 2)
      wvl = Wd(txt, st0 - 4)
      If (wt = 0 Or wt = 1) And wvl >= 1 And wvl <= 4096 Then
        res = ExtractANS(txt, p, Len(key), wvl)
        If res <> "" And Clean(res) Then
          If HasHi(res) Then res = CP1251(res)
          GVI2 = res
          Exit Function
        End If
      End If
    End If
    p = InStr(p + 1, txt, key, vbTextCompare)
  Loop
End Function

' Строка состоит только из печатных символов (плюс табуляция и переводы строк)
Function Clean(s)
  Dim i, c
  Clean = True
  For i = 1 To Len(s)
    c = AscW(Mid(s, i, 1))
    If c < 32 And c <> 9 And c <> 10 And c <> 13 Then
      Clean = False
      Exit Function
    End If
  Next
End Function

' Значение после ключа в UTF-16LE: пропуск терминатора ключа и выравнивающих нулей, чтение до wvl слов или нулевого терминатора
Function ExtractU16(txt, keyPos, keyLen, wvl)
  Dim i, c1, c2, code, cnt, res
  ExtractU16 = ""
  res = ""
  i = keyPos + keyLen * 2
  Do While i + 1 <= Len(txt) And (i - (keyPos + keyLen * 2)) <= wvl * 2 + 8
    If Asc(Mid(txt, i, 1)) + 256 * Asc(Mid(txt, i + 1, 1)) <> 0 Then Exit Do
    i = i + 2
  Loop
  cnt = 0
  Do While i + 1 <= Len(txt) And cnt < wvl
    c1 = Asc(Mid(txt, i, 1)) : c2 = Asc(Mid(txt, i + 1, 1))
    code = c1 + c2 * 256
    If code = 0 Then Exit Do
    res = res & ChrW(code)
    i = i + 2 : cnt = cnt + 1
  Loop
  ExtractU16 = res
End Function

' Значение после ключа в ANSI: пропуск терминатора ключа и выравнивающих нулей, чтение до wvl байтов или нулевого терминатора
Function ExtractANS(txt, keyPos, keyLen, wvl)
  Dim i, c1, cnt, res
  ExtractANS = ""
  res = ""
  i = keyPos + keyLen
  Do While i <= Len(txt) And Mid(txt, i, 1) = Chr(0) And (i - (keyPos + keyLen)) <= wvl * 2 + 8
    i = i + 1
  Loop
  cnt = 0
  Do While i <= Len(txt) And cnt < wvl
    c1 = Asc(Mid(txt, i, 1))
    If c1 = 0 Then Exit Do
    res = res & Chr(c1)
    i = i + 1 : cnt = cnt + 1
  Loop
  ExtractANS = res
End Function

' Есть ли в строке байты выше 127
Function HasHi(t)
  Dim i
  HasHi = False
  For i = 1 To Len(t)
    If Asc(Mid(t, i, 1)) > 127 Then
      HasHi = True
      Exit Function
    End If
  Next
End Function

' Перекодировка строки байтов из windows-1251 в Unicode
Function CP1251(raw)
  Dim st
  CP1251 = raw
  On Error Resume Next
  Set st = CreateObject("ADODB.Stream")
  st.Type = 2
  st.Charset = "iso-8859-1"
  st.Open
  st.WriteText raw
  st.Position = 0
  st.Charset = "windows-1251"
  CP1251 = st.ReadText
  st.Close
  On Error GoTo 0
End Function
