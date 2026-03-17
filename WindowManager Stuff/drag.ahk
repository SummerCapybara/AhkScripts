#SingleInstance Force
SetTitleMatchMode(2)
CoordMode("Mouse", "Screen")

targetTitle := "A"


!LButton:: {
    hwnd := WinExist("A")
    if !WinActive(targetTitle)
        return

    WinGetPos(&WindowX, &WindowY, &WindowWidth, &WindowHeight, "ahk_id" hwnd)
    MouseGetPos(&StartX, &startY)

    if (StartX < WindowX || StartX > WindowX + WindowWidth || startY < WindowY || startY > WindowY + WindowHeight)
        return

    offsetX := StartX - WindowX
    offsetY := startY - WindowY

    while GetKeyState("LButton", "P") && GetKeyState("Alt", "P") {
        MouseGetPos(&x, &y)
        
        DllCall("SetWindowPos"
            , "Ptr", hwnd
            , "Ptr", 0
            , "Int", x - offsetX
            , "Int", y - offsetY
            , "Int", 0
            , "Int", 0
            , "UInt", 0x0001 | 0x0004) ; SWP_NOSIZE | SWP_NOZORDER

        Sleep 1
    }
}


!RButton:: {

	top := false
	bottom := false
	left := false
	right := false

	hwnd := WinExist("A")
	if !WinActive(targetTitle)
		return

	WinGetPos(&WindowX,&WindowY, &WindowWidth, &WindowHeight, "ahk_id" hwnd)
	MouseGetPos(&StartX, &startY)

	if (StartX < WindowX || StartX > WindowX + WindowWidth || startY < WindowY || startY > WindowY + WindowHeight)
        return

	localposX := StartX - WindowX
	localposY := startY - WindowY

	if (localposX >= WindowWidth / 2) {
		right := true
		left := false
	}
	else {
		left := true
		right := false
	}
	if (localposY <= WindowHeight / 2) {
		top := true
		bottom := false
	}
	else {
		bottom := true
		top := false
	}
	OrigWindow := {X: WindowX, Y: WindowY}
	while GetKeyState("RButton", "P") && GetKeyState("Alt", "P") {

		MouseGetPos(&x, &y)
		NewWidth := WindowWidth
		NewHeight := WindowHeight
		
		dx := StartX - x
		dy := StartY - y
		if right {
			NewWidth := WindowWidth - dx
		}
		if left {			
			NewWidth := WindowWidth + dx
			WindowX := OrigWindow.X + (-dx)
		}
		if bottom {
			NewHeight := WindowHeight - dy
		}
		if top {
			NewHeight := WindowHeight + dy
			WindowY := OrigWindow.Y + (-dy)
		}

		DllCall("SetWindowPos"
			, "Ptr", hwnd
			, "Ptr", 0
			, "Int", WindowX
			, "Int", WindowY
			, "Int", NewWidth
			, "Int", NewHeight
			, "UInt", 0x0004 | 0x0020) ; SWP_NOZORDER | SWP_NOREDRAW

		Sleep 16
	}
}