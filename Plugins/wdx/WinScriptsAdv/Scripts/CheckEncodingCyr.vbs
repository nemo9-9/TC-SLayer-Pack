'··· CheckEncodingCyr.vbs @SLayer — кодировка текстового файла для WinScriptAdv.wdx
'··· content  = "Windows-1251 - CRLF (Win)"
'··· content1 = примечание (BOM / мало данных / ...)
'··· Определяет: UTF-8 (BOM/без), UTF-16 LE/BE (BOM/без), UTF-32 LE, UTF-7, Windows-1251, KOI8-R, CP866, ISO-8859-5, ASCII, Windows-1252, двоичные файлы.
'··· Автономная проверка: cscript //nologo CheckEncodingCyr.vbs <файл>

Dim F(31), koi(63), m1251(255), mKOI(255), m866(255), mISO(255)
Dim fa, kk, i, b, idx
Dim standalone, proceed
Dim stm, fileSize, size, raw, truncated
Dim arr(), enc, note, eol

' частоты русских букв, промилле (порядок: а б в ... э ю я)
fa = Split("80 15 45 17 30 85 9 16 73 12 35 44 32 67 110 28 47 55 63 25 2 9 4 15 7 4 2 19 17 6 7 20")
For i = 0 To 31 : F(i) = CLng(fa(i)) : Next

' порядок букв КОИ8 внутри каждого блока по 32 байта: юабцдефгхийклмнопярстужвьызшэщчъ
kk = Split("30 0 1 22 4 5 20 3 21 8 9 10 11 12 13 14 15 31 16 17 18 19 6 2 28 27 7 24 29 25 23 26")
For i = 0 To 31 : koi(i) = CLng(kk(i)) : koi(i + 32) = CLng(kk(i)) : Next

' карты байт -> индекс буквы (каждая кодировка кладёт алфавит по-своему)
For i = 0 To 255
    m1251(i) = -1 : mKOI(i) = -1 : m866(i) = -1 : mISO(i) = -1
Next
For i = &HC0 To &HDF : m1251(i) = i - &HC0 : mKOI(i) = koi(i - &HC0) : Next
For i = &HE0 To &HFF : m1251(i) = i - &HE0 : mKOI(i) = koi(i - &HE0) : Next
For i = &H80 To &H9F : m866(i) = i - &H80 : Next
For i = &HA0 To &HAF : m866(i) = i - &HA0 : Next
For i = &HE0 To &HEF : m866(i) = i - &HE0 + 16 : Next
For i = &HB0 To &HCF : mISO(i) = i - &HB0 : Next
For i = &HD0 To &HEF : mISO(i) = i - &HD0 : Next

' ··· Отдельный запуск: поддержка проверки из командной строки ···
' В среде плагина filename всегда задан хостом — вся эта ветка пропускается.
standalone = False : proceed = True
If IsEmpty(filename) Or filename = "" Then
    If IsObject(WScript) Then
        If WScript.Arguments.Count > 0 Then
            filename = WScript.Arguments(0)
            standalone = True
        Else
            WScript.Echo "Скрипт предназначен для запуска как колонки в WinScriptAdv (Total Commander)." & vbCrLf & _
                "Автономная проверка: cscript //nologo CheckEncodingCyr.vbs <файл>"
            WScript.Quit
        End If
    Else
        ' filename пуст, а WScript недоступен: вывести сообщение некуда, тихо завершаемся без разбора файла
        proceed = False
    End If
End If

If proceed Then

' ··· читаем до 16 КБ файла ···
Dim fso, fobj, ts, bigFile
Set fso = CreateObject("Scripting.FileSystemObject")
Set fobj = fso.GetFile(filename)
fileSize = fobj.Size
Set fobj = Nothing : Set fso = Nothing

If fileSize < 2 Then
    content = "Empty" : content1 = ""
Else

    size = fileSize : If size > 16384 Then size = 16384
    truncated = (fileSize > size)

    ' Файлы больше 2 ГБ через ADODB.Stream не читаются (32-битные размеры), а LoadFromFile к тому же грузит весь файл в память — отсюда фризы
    ' на больших видео. Для них читаем голову через FSO: потоково, из файла берётся только запрошенный кусок.
    bigFile = (fileSize > &H7FFFFFF0)
    If bigFile Then
        Set fso = CreateObject("Scripting.FileSystemObject")
        Set ts = fso.OpenTextFile(filename, 1, False, -2)
        raw = ts.Read(16384)
        ts.Close
        Set ts = Nothing : Set fso = Nothing
        size = Len(raw)
    Else
        Set stm = CreateObject("ADODB.Stream")
        stm.Type = 1 : stm.Open
        stm.LoadFromFile filename
        raw = stm.Read(size) : stm.Close
        Set stm = Nothing
    End If

    If size > 0 Then ReDim arr(size - 1)
    If bigFile Then
        For i = 1 To size : arr(i - 1) = Asc(Mid(raw, i, 1)) : Next
    Else
        For i = 1 To size : arr(i - 1) = AscB(MidB(raw, i, 1)) : Next
    End If

    enc = "" : note = ""
	
    ' ··· 0. некоторые двоичные форматы: архивы, контейнеры, медиа для исключения из обработки ···
    If size >= 8 Then
        If arr(0) = &HD0 And arr(1) = &HCF And arr(2) = &H11 And arr(3) = &HE0 _
           And arr(4) = &HA1 And arr(5) = &HB1 And arr(6) = &H1A And arr(7) = &HE1 Then
            enc = "···"   ' OLE: doc, xls, msi...
        ElseIf arr(0) = &H37 And arr(1) = &H7A And arr(2) = &HBC And arr(3) = &HAF _
               And arr(4) = &H27 And arr(5) = &H1C Then
            enc = "···"   ' 7z
        ElseIf arr(0) = &H50 And arr(1) = &H4B _
               And (arr(2) = 3 Or arr(2) = 5 Or arr(2) = 7) Then
            enc = "···"   ' zip: docx, xlsx, jar, apk...
        ElseIf arr(0) = &H52 And arr(1) = &H61 And arr(2) = &H72 And arr(3) = &H21 _
               And arr(4) = &H1A And arr(5) = 7 Then
            enc = "···"   ' RAR (v4 и v5)
        ElseIf arr(0) = &H25 And arr(1) = &H50 And arr(2) = &H44 And arr(3) = &H46 Then
            enc = "···"   ' PDF (%PDF-)
        ElseIf arr(0) = &H49 And arr(1) = &H54 And arr(2) = &H53 And arr(3) = &H46 Then
            enc = "···"   ' CHM (ITSF)
        ElseIf arr(0) = &H1F And arr(1) = &H8B Then
            enc = "···"   ' gzip
        ElseIf arr(0) = &H4D And arr(1) = &H53 And arr(2) = &H43 And arr(3) = &H46 Then
            enc = "···"   ' cab (MSCF)
        ElseIf arr(0) = &H1A And arr(1) = &H45 And arr(2) = &HDF And arr(3) = &HA3 Then
            enc = "···"   ' mkv, webm, mka (EBML)
        ElseIf arr(0) = &H52 And arr(1) = &H49 And arr(2) = &H46 And arr(3) = &H46 _
               And size >= 12 Then
            If arr(8) = &H41 And arr(9) = &H56 And arr(10) = &H49 Then
                enc = "···"   ' avi
            ElseIf arr(8) = &H57 And arr(9) = &H41 And arr(10) = &H56 And arr(11) = &H45 Then
                enc = "···"   ' wav
            ElseIf arr(8) = &H57 And arr(9) = &H45 And arr(10) = &H42 And arr(11) = &H50 Then
                enc = "···"   ' webp
            End If
        ElseIf arr(4) = &H66 And arr(5) = &H74 And arr(6) = &H79 And arr(7) = &H70 Then
            enc = "···"   ' mp4, mov, m4a (ftyp)
        ElseIf arr(0) = &H49 And arr(1) = &H44 And arr(2) = &H33 Then
            enc = "···"   ' mp3 (ID3-тег)
        ElseIf arr(0) = &HFF And (arr(1) And &HE0) = &HE0 Then
            enc = "···"   ' mp3 (поток кадров)
        ElseIf arr(0) = &H46 And arr(1) = &H4C And arr(2) = &H56 Then
            enc = "···"   ' flv
        ElseIf arr(0) = &H66 And arr(1) = &H4C And arr(2) = &H61 And arr(3) = &H43 Then
            enc = "···"   ' flac
        ElseIf arr(0) = &H4F And arr(1) = &H67 And arr(2) = &H67 And arr(3) = &H53 Then
            enc = "···"   ' ogg
        ElseIf arr(0) = &H30 And arr(1) = &H26 And arr(2) = &HB2 And arr(3) = &H75 Then
            enc = "···"   ' wma, wmv, asf
        ElseIf arr(0) = 0 And arr(1) = 0 And arr(2) = 1 And arr(3) = &HBA Then
            enc = "···"   ' mpeg (mpg, vob)
        ElseIf arr(0) = &HFF And arr(1) = &HD8 And arr(2) = &HFF Then
            enc = "···"   ' jpeg
        ElseIf arr(0) = &H89 And arr(1) = &H50 And arr(2) = &H4E And arr(3) = &H47 Then
            enc = "···"   ' png
        ElseIf arr(0) = &H47 And arr(1) = &H49 And arr(2) = &H46 And arr(3) = &H38 Then
            enc = "···"   ' gif
        ElseIf arr(0) = &H42 And arr(1) = &H4D And arr(6) = 0 And arr(7) = 0 Then
            enc = "···"   ' bmp
        End If
    End If

    ' ··· 1. BOM ···
    If size >= 4 Then
        If arr(0) = &HFF And arr(1) = &HFE And arr(2) = 0 And arr(3) = 0 Then
            enc = "UTF32LE+BOM" : note = "BOM"
        ElseIf arr(0) = &HFF And arr(1) = &HFE Then
            enc = "UTF16LE+BOM" : note = "BOM"
        ElseIf arr(0) = &HFE And arr(1) = &HFF Then
            enc = "UTF16BE+BOM" : note = "BOM"
        ElseIf arr(0) = &HEF And arr(1) = &HBB And arr(2) = &HBF Then
            enc = "UTF8+BOM" : note = "BOM"
        End If
    ElseIf size >= 3 Then
        If arr(0) = &HEF And arr(1) = &HBB And arr(2) = &HBF Then
            enc = "UTF8+BOM" : note = "BOM"
        ElseIf arr(0) = &H2B And arr(1) = &H2F And arr(2) = &H76 Then
            enc = "UTF7"
        End If
    End If

    ' ··· 2. UTF-16 без BOM (пары байтов) ···
    If enc = "" And size >= 8 Then
        Dim zLe, zBe, pLe, pBe, pairs, b0, b1
        zLe = 0 : zBe = 0 : pLe = 0 : pBe = 0
        pairs = (size \ 2) - 1
        For i = 0 To (pairs - 1) * 2 Step 2
            b0 = arr(i) : b1 = arr(i + 1)
            If b1 = 0 And b0 >= 9 And b0 < &H80 Then zLe = zLe + 1
            If b0 = 0 And b1 >= 9 And b1 < &H80 Then zBe = zBe + 1
            If b1 = 4 And b0 >= &H10 And b0 <= &H51 Then pLe = pLe + 1
            If b0 = 4 And b1 >= &H10 And b1 <= &H51 Then pBe = pBe + 1
        Next
        If pairs > 0 And (zLe + pLe) > 0.6 * pairs And (zLe + pLe) >= (zBe + pBe) Then
            enc = "UTF16LE-BOM" : note = "нет BOM"
        ElseIf pairs > 0 And (zBe + pBe) > 0.6 * pairs Then
            enc = "UTF16BE-BOM" : note = "нет BOM"
        End If
    End If

    ' ··· 3. двоичный файл (не текст) ···
    If enc = "" Then
        Dim nulCnt, ctrlCnt
        nulCnt = 0 : ctrlCnt = 0
        For i = 0 To size - 1
            b = arr(i)
            If b = 0 Then
                nulCnt = nulCnt + 1
            ElseIf b < 9 Or b = 11 Or b = 12 Or (b >= 14 And b <= 31) Then
                ctrlCnt = ctrlCnt + 1
            End If
        Next
        If (nulCnt >= 3 And nulCnt * 20 >= size) Or ctrlCnt * 10 > size Then
            enc = "···"
        End If
    End If

    ' ··· 4. чистый ASCII ···
    Dim high
    high = 0
    If enc = "" Then
        For i = 0 To size - 1
            If arr(i) >= &H80 Then high = high + 1
        Next
        If high = 0 Then enc = "ASCII"
    End If

    ' ··· 5. валидный UTF-8 (проверка до однобайтовых эвристик) ···
    If enc = "" Then
        If IsUtf8(arr, size, truncated) Then enc = "UTF8-BOM"
    End If

    ' ··· 6. однобайтовые: частотный анализ кириллицы ···
    ' Решающий признак С не средняя частота (у русского текста она 25-55 промилле и сильно зависит от словаря) и не сравнение кириллицы с
    ' латиницей (в программных файлах латиницы от ключевых слов всегда больше), а отрыв верной раскладки от второй по счёту: у правильного
    ' отображения частые байты попадают на частые буквы, у неверных С нет.
    If enc = "" Then
        Dim s1, l1, s2, l2, s3, l3, s4, l4
        s1 = 0 : l1 = 0 : s2 = 0 : l2 = 0 : s3 = 0 : l3 = 0 : s4 = 0 : l4 = 0
        For i = 0 To size - 1
            b = arr(i)
            idx = m1251(b)
            If idx >= 0 Then s1 = s1 + F(idx) : l1 = l1 + 1
            idx = mKOI(b)
            If idx >= 0 Then s2 = s2 + F(idx) : l2 = l2 + 1
            idx = m866(b)
            If idx >= 0 Then s3 = s3 + F(idx) : l3 = l3 + 1
            idx = mISO(b)
            If idx >= 0 Then s4 = s4 + F(idx) : l4 = l4 + 1
        Next

        Dim encNames, best, bestSc, secondSc, bestL, bestN, k, scArr(3)
        encNames = Array("Win1251", "KOI8R", "CP866", "ISO8859-5")
        scArr(0) = s1 : scArr(1) = s2 : scArr(2) = s3 : scArr(3) = s4
        best = -1 : bestSc = -1 : secondSc = -1
        For k = 0 To 3
            If scArr(k) > bestSc Then
                secondSc = bestSc
                bestSc = scArr(k) : best = k
            ElseIf scArr(k) > secondSc Then
                secondSc = scArr(k)
            End If
        Next
        bestL = 0 : bestN = 0
        If best >= 0 Then
            Select Case best
                Case 0 : bestL = l1
                Case 1 : bestL = l2
                Case 2 : bestL = l3
                Case Else : bestL = l4
            End Select
            bestN = bestSc / bestL
        End If
        If best < 0 Or bestL < 8 Then
            enc = "Win1252·Latin1?" : note = "кириллицы не найдено"
        Else
            enc = encNames(best)
            ' близкие счёты двух раскладок или низкаЯ средняя частота С ответ с вопросительным знаком
            If bestSc < secondSc * 1.03 Or bestN < 18 Then
                enc = enc & "?" : note = "неоднозначно"
            ElseIf bestL < 40 Then
                enc = enc & "?" : note = "мало данных (" & bestL & " букв)"
            End If
        End If
    End If


    ' ··· 7. переводы строк ···
    If InStr(enc, "UTF32") > 0 Then
        eol = "···"
    ElseIf InStr(enc, "UTF16") > 0 Then
        If InStr(enc, "LE") > 0 Then eol = EolScan(1) Else eol = EolScan(2)
    Else
        eol = EolScan(0)
    End If

    content = enc & "·" & eol
    content1 = note
End If

End If

' Результат в консоль при автономной проверке; в плагине пропускается
If standalone Then WScript.Echo content & vbCrLf & content1

' ··· функции ···
Function ChAt(i, mode)
    If mode = 1 Then
        ChAt = arr(i) + arr(i + 1) * 256
    Else
        ChAt = arr(i) * 256 + arr(i + 1)
    End If
End Function

Function EolScan(mode)
    Dim j, cCR, cLF, cCRLF, ch
    cCR = 0 : cLF = 0 : cCRLF = 0
    If mode = 0 Then
        j = 0
        Do While j < size
            If arr(j) = 13 Then
                If j + 1 < size Then
                    If arr(j + 1) = 10 Then
                        cCRLF = cCRLF + 1 : j = j + 2
                    Else
                        cCR = cCR + 1 : j = j + 1
                    End If
                Else
                    cCR = cCR + 1 : j = j + 1
                End If
            ElseIf arr(j) = 10 Then
                cLF = cLF + 1 : j = j + 1
            Else
                j = j + 1
            End If
        Loop
    Else
        j = 0
        Do While j + 1 < size
            ch = ChAt(j, mode)
            If ch = 13 Then
                If j + 3 < size Then
                    If ChAt(j + 2, mode) = 10 Then
                        cCRLF = cCRLF + 1 : j = j + 4
                    Else
                        cCR = cCR + 1 : j = j + 2
                    End If
                Else
                    cCR = cCR + 1 : j = j + 2
                End If
            ElseIf ch = 10 Then
                cLF = cLF + 1 : j = j + 2
            Else
                j = j + 2
            End If
        Loop
    End If
    If cCRLF > 0 And cLF = 0 And cCR = 0 Then
        EolScan = "CRLF·Win"
    ElseIf cCRLF > 0 Then
        EolScan = "CRLF+XX"
    ElseIf cCR > 0 Then
        EolScan = "CR·Mac"
    ElseIf cLF > 0 Then
        EolScan = "LF·Unix"
    Else
        EolScan = ""
    End If
End Function

' строгая проверка UTF-8: обрыв последовательности считается ошибкой, если прочитан весь файл (для срезанных 16 КБ — допускается)
Function IsUtf8(a, n, allowTrunc)
    Dim j, c, found
    found = False : j = 0
    Do While j < n
        c = a(j)
        If c < &H80 Then
            j = j + 1
        ElseIf c >= &HC2 And c <= &HDF Then
            If j + 1 >= n Then
                If allowTrunc Then
                    IsUtf8 = found : Exit Function
                Else
                    Exit Function
                End If
            End If
            If (a(j + 1) And &HC0) <> &H80 Then Exit Function
            found = True : j = j + 2
        ElseIf c >= &HE0 And c <= &HEF Then
            If j + 2 >= n Then
                If allowTrunc Then
                    IsUtf8 = found : Exit Function
                Else
                    Exit Function
                End If
            End If
            If (a(j + 1) And &HC0) <> &H80 Then Exit Function
            If c = &HE0 And a(j + 1) < &HA0 Then Exit Function
            If (a(j + 2) And &HC0) <> &H80 Then Exit Function
            found = True : j = j + 3
        ElseIf c >= &HF0 And c <= &HF4 Then
            If j + 3 >= n Then
                If allowTrunc Then
                    IsUtf8 = found : Exit Function
                Else
                    Exit Function
                End If
            End If
            If (a(j + 1) And &HC0) <> &H80 Then Exit Function
            If c = &HF0 And a(j + 1) < &H90 Then Exit Function
            If c = &HF4 And a(j + 1) > &H8F Then Exit Function
            If (a(j + 2) And &HC0) <> &H80 Then Exit Function
            If (a(j + 3) And &HC0) <> &H80 Then Exit Function
            found = True : j = j + 4
        Else
            Exit Function
        End If
    Loop
    IsUtf8 = found
End Function
