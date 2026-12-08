Attribute VB_Name = "TL_Subsol"
' Transport Local - antet doar pe prima pagina, subsol doar pe ultima pagina
' Transport Local - fejlec csak az elso oldalon, lablec csak az utolso oldalon
'
' A nyomtatas / PDF mentes egy ideiglenes masolaton tortenik:
'   1. oldal      : fejleccel, lablec-kep nelkul
'   2. ... n-1.   : fejlec nelkul, kisebb felso margoval, lablec-kep nelkul
'   utolso oldal  : fejlec nelkul, lablec-keppel
' A lapszam (pl. 2 / 5) minden oldalon megmarad. Az eredeti munkalap nem valtozik.
Option Explicit

Private mBusy As Boolean

' Ezt hivja a ThisWorkbook / Ez_a_munkafuzet modul Workbook_BeforePrint esemenye.
Public Sub TL_InainteDeTiparire(Cancel As Boolean)
    If mBusy Then Exit Sub
    If TypeName(ActiveSheet) <> "Worksheet" Then Exit Sub
    Cancel = True
    Dim r As VbMsgBoxResult
    r = MsgBox("Subsolul Transport Local apare numai pe ultima pagina." & vbCrLf & _
               "A Transport Local lablece csak az utolso oldalon jelenik meg." & vbCrLf & vbCrLf & _
               "Da / Igen  = tiparire / nyomtatas" & vbCrLf & _
               "Nu / Nem   = salvare PDF / PDF mentese", _
               vbYesNoCancel + vbQuestion, "Transport Local")
    If r = vbYes Then
        TL_Iesire False
    ElseIf r = vbNo Then
        TL_Iesire True
    End If
End Sub

' Kozvetlenul is futtathato: Alt+F8
Public Sub TL_Tiparire()
    TL_Iesire False
End Sub

Public Sub TL_SalvarePDF()
    TL_Iesire True
End Sub

Private Sub TL_Iesire(ByVal asPdf As Boolean)
    Dim src As Worksheet, wb As Workbook
    Dim s1 As Worksheet, s2 As Worksheet, s3 As Worksheet
    Dim rng As Range
    Dim firstRow As Long, lastRow As Long, firstCol As Long, lastCol As Long
    Dim r1 As Long, rL As Long, total As Long
    Dim pdfPath As Variant, baseName As String

    If TypeName(ActiveSheet) <> "Worksheet" Then Exit Sub
    Set src = ActiveSheet

    If asPdf Then
        baseName = src.Parent.Name
        If InStrRev(baseName, ".") > 0 Then baseName = Left(baseName, InStrRev(baseName, ".") - 1)
        pdfPath = Application.GetSaveAsFilename(InitialFileName:=baseName & ".pdf", _
                                                FileFilter:="PDF (*.pdf), *.pdf")
        If VarType(pdfPath) = vbBoolean Then Exit Sub
    End If

    If Len(src.PageSetup.PrintArea) > 0 Then
        Set rng = src.Range(src.PageSetup.PrintArea).Areas(1)
    Else
        Set rng = src.UsedRange
    End If
    firstRow = rng.Row: lastRow = rng.Row + rng.Rows.Count - 1
    firstCol = rng.Column: lastCol = rng.Column + rng.Columns.Count - 1

    mBusy = True
    Application.ScreenUpdating = False
    On Error GoTo Fail

    src.Copy                                  ' uj, ideiglenes munkafuzet egy masolattal
    Set wb = ActiveWorkbook
    Set s1 = wb.Worksheets(1)
    SetArea s1, firstRow, lastRow, firstCol, lastCol
    r1 = BreakAfter(s1, firstRow, lastRow, True)

    If r1 = 0 Then
        ' Egyetlen oldal: fejlec es lablec ugyanazon az oldalon.
        ReplaceTotal s1, 1
    Else
        ' A tovabbi oldalak: fejlec nelkul, kisebb felso margoval.
        src.Copy After:=s1
        Set s2 = wb.Worksheets(2)
        With s2.PageSetup
            .DifferentFirstPageHeaderFooter = False
            .LeftHeader = "": .CenterHeader = "": .RightHeader = ""
            .TopMargin = Application.InchesToPoints(0.6)
            .HeaderMargin = Application.InchesToPoints(0.3)
        End With
        SetArea s2, r1, lastRow, firstCol, lastCol
        rL = BreakAfter(s2, r1, lastRow, False)

        SetArea s1, firstRow, r1 - 1, firstCol, lastCol
        ClearFooterPicture s1

        If rL = 0 Then
            total = 2
            s2.PageSetup.FirstPageNumber = 2
            ReplaceTotal s1, total
            ReplaceTotal s2, total
        Else
            s2.Copy After:=s2                 ' az utolso oldal, lablec-keppel
            Set s3 = wb.Worksheets(3)
            SetArea s2, r1, rL - 1, firstCol, lastCol
            SetArea s3, rL, lastRow, firstCol, lastCol
            total = 1 + CountPages(s2, r1, rL - 1) + 1
            ClearFooterPicture s2
            s2.PageSetup.FirstPageNumber = 2
            s3.PageSetup.FirstPageNumber = total
            ReplaceTotal s1, total
            ReplaceTotal s2, total
            ReplaceTotal s3, total
        End If
    End If

    If asPdf Then
        wb.ExportAsFixedFormat Type:=xlTypePDF, Filename:=CStr(pdfPath), _
            Quality:=xlQualityStandard, IgnorePrintAreas:=False, OpenAfterPublish:=True
    Else
        wb.PrintOut
    End If

Cleanup:
    On Error Resume Next
    If Not wb Is Nothing Then wb.Close SaveChanges:=False
    src.Parent.Activate
    src.Activate
    Application.ScreenUpdating = True
    mBusy = False
    Exit Sub
Fail:
    MsgBox "Eroare / Hiba: " & Err.Description, vbExclamation, "Transport Local"
    Resume Cleanup
End Sub

Private Sub SetArea(ws As Worksheet, ByVal r1 As Long, ByVal r2 As Long, ByVal c1 As Long, ByVal c2 As Long)
    ws.PageSetup.PrintArea = ws.Range(ws.Cells(r1, c1), ws.Cells(r2, c2)).Address
End Sub

' A nyomtatasi terulet oldaltoreseinek sorai (fromRow, toRow] kozott.
Private Function BreakRows(ws As Worksheet, ByVal fromRow As Long, ByVal toRow As Long) As Collection
    Dim c As New Collection, i As Long, rr As Long, prevView As Long
    ws.Activate
    prevView = ActiveWindow.View
    ActiveWindow.View = xlPageBreakPreview
    For i = 1 To ws.HPageBreaks.Count
        rr = ws.HPageBreaks(i).Location.Row
        If rr > fromRow And rr <= toRow Then c.Add rr
    Next i
    ActiveWindow.View = prevView
    Set BreakRows = c
End Function

' Az elso (first=True) vagy utolso oldaltores sora; 0, ha nincs.
Private Function BreakAfter(ws As Worksheet, ByVal fromRow As Long, ByVal toRow As Long, ByVal first As Boolean) As Long
    Dim c As Collection
    Set c = BreakRows(ws, fromRow, toRow)
    If c.Count = 0 Then
        BreakAfter = 0
    ElseIf first Then
        BreakAfter = c(1)
    Else
        BreakAfter = c(c.Count)
    End If
End Function

Private Function CountPages(ws As Worksheet, ByVal fromRow As Long, ByVal toRow As Long) As Long
    CountPages = BreakRows(ws, fromRow, toRow).Count + 1
End Function

' A bal oldali lablec-kep (&G) eltavolitasa a masolatrol.
Private Sub ClearFooterPicture(ws As Worksheet)
    With ws.PageSetup
        .LeftFooter = ""
        If .DifferentFirstPageHeaderFooter Then .FirstPage.LeftFooter.Text = ""
    End With
End Sub

' "&P / &N": az osszes oldalszamot rogzitjuk, mert a masolat tobb munkalapbol all.
Private Sub ReplaceTotal(ws As Worksheet, ByVal total As Long)
    With ws.PageSetup
        .RightFooter = Replace(.RightFooter, "&N", CStr(total))
        If .DifferentFirstPageHeaderFooter Then
            .FirstPage.RightFooter.Text = Replace(.FirstPage.RightFooter.Text, "&N", CStr(total))
        End If
    End With
End Sub
