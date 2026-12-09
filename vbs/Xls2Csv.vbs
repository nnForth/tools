dim oArgs
dim iIndex

iIndex = 0

set oArgs = wscript.Arguments
    while iIndex < oArgs.Count
        select case oArgs(iIndex)
            case "-i"
                iIndex = iIndex + 1
                strFile = oArgs(iIndex)
            case "-o"
                iIndex = iIndex + 1
                strOutFile = oArgs(iIndex)
        end select
        iIndex = iIndex + 1
    wend

'wscript.Echo strFile

'The service manager is always the starting point
'If there is no office running then an office is started up
Set objServiceManager= WScript.CreateObject("com.sun.star.ServiceManager")

'Create the CoreReflection service that is later used to create structs
Set objCoreReflection= objServiceManager.createInstance("com.sun.star.reflection.CoreReflection")

'Create the Desktop
Set objDesktop= objServiceManager.createInstance("com.sun.star.frame.Desktop")

'Open a new empty writer document
Dim noargs()	
Dim args	
Dim props(1)
Dim oprops(0)

Set newProp = objServiceManager.Bridge_GetStruct("com.sun.star.beans.PropertyValue")
newProp.Name = "Hidden"
newProp.Value = True
Set oprops(0)=newProp
Set args = objServiceManager.Bridge_GetValueObject
args.InitInOutParam "[]com.sun.star.beans.PropertyValue", oprops

'Set objDocument= objDesktop.loadComponentFromURL("private:factory/scalc", "file:///C/home/Downloads/2010-06-05/acc1.xls", 0, args)
Set objDocument= objDesktop.loadComponentFromURL("file:///"&Replace(strFile,"\","/"), "_blank",0, args)

Set newProp1 = objServiceManager.Bridge_GetStruct("com.sun.star.beans.PropertyValue")
newProp1.Name = "FilterName"
newProp1.Value = "Text - txt - csv (StarCalc)"

Set newProp2 = objServiceManager.Bridge_GetStruct("com.sun.star.beans.PropertyValue")
newProp2.Name = "FilterOptions"
newProp2.Value = "44,34,34,1"

Set props(0) = newProp1
Set props(1) = newProp2

Set args = objServiceManager.Bridge_GetValueObject
args.InitInOutParam "[]com.sun.star.beans.PropertyValue", props

objDocument.storeToURL "file:///"&Replace(stroutFile,"\","/"), args

objDocument.Close True

On Error Resume Next
If Err Then
  MsgBox "An error occurred"
End If 


Sub insertIntoCell( strCellName, strText, objTable) 
    Set objCellText= objTable.getCellByName( strCellName)
    Set objCellCursor= objCellText.createTextCursor
    objCellCursor.setPropertyValue "CharColor",16777215
    objCellText.insertString objCellCursor, strText, false
End Sub

Function createStruct( strTypeName)
    Set classSize= objCoreReflection.forName( strTypeName)
    Dim aStruct
    classSize.createObject aStruct
    Set createStruct= aStruct
End Function

Function ChangeBackslashes( strName)
    Set ChangeBackslashes= Replace(strName,"\","/")
End Function
