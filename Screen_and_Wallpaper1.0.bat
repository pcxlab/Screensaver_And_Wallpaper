REM ================================================================
REM Screensaver and Wallpaper
REM Developped by PCXLab
REM Version 1.0
REM Changed Path from C:\GioGoogle to C:\Windows\GioGoogle
REM ================================================================

cls
@ echo off

:CheckFolderWall
    if exist "C:\Windows\GioGoogle\Wallpaper" (
    echo Yes 
    goto CheckFolderScreen
    ) else (
    echo "Wallpaper folder - Not found"
    goto ErrorWall
    )

:CheckFolderScreen
    if exist "C:\Windows\GioGoogle\ScreenSaver" (
    echo Yes 
    goto CopyWallandScreen
    ) else (
    echo "Screensaver folder - Not found"
    goto ErrorScreen
    )

:ErrorWall
    echo "Creating Folder C:\Windows\GioGoogle\Wallpaper"
    mkdir C:\Windows\GioGoogle\Wallpaper
    goto CheckFolderScreen

:ErrorScreen
    echo "Creating Folder C:\Windows\GioGoogle\ScreenSaver"
    mkdir C:\Windows\GioGoogle\ScreenSaver
    goto CopyWallandScreen

:Present
    echo "Present"
    goto Exit

:CopyWallandScreen
    echo "Reached Copy Screensaver and Wallpaper task"
    del C:\Windows\GioGoogle\Wallpaper\*.jpg /f /q
    del C:\Windows\GioGoogle\ScreenSaver\*.jpg /f /q
    del C:\Windows\GioGoogle\ScreenSaver\*.png /f /q
    xcopy ScreenSaver C:\Windows\GioGoogle\ScreenSaver /C /R /I /Y
    xcopy Wallpaper C:\Windows\GioGoogle\Wallpaper /C /R /I /Y
    goto Exit

:Exit
    echo "Script Exited..."