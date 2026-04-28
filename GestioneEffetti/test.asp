Function GroupDgts(N) 
	N = CStr(N)	
	If Len <= 3 Then : GroupDgts = N : Exit Function : End If
	NG = ""
	For I = 0 To Len(N) 
		If I Mod 3 = 0 Then 
			NG = NG & "'" & Mid(N,I,I+3)		
		End If	
	Next	

End Function