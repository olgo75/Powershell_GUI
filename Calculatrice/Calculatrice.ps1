Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase

# Charger le XAML depuis le fichier
$XAML = Get-Content -Path "MainWindow.xaml" -Raw

# Créer un lecteur XAML
$XAML = [xml]$XAML
$Reader = New-Object System.Xml.XmlNodeReader $XAML

# Charger la fenêtre
$MainWindow = [Windows.Markup.XamlReader]::Load($Reader)

#Création des variables pour tous les champs du XAML
$XAML.SelectNodes("//*[@*[contains(translate(name(.),'n','N'),'Name')]]")  | ForEach-Object { 
    New-Variable -Name $_.Name -Value $MainWindow.FindName($_.Name) -Force 
}

$Global:Number = ""
$Global:FirstNumber = 0
$Global:SecondNumber = 0
$Global:OperationResult = 0

$Number7.Add_Click({
    $Global:Number += "7"
    $ShowResult.Text = $Global:Number
})

$Number8.Add_Click({
    $Global:Number += "8"
    $ShowResult.Text = $Global:Number
})

$Number9.Add_Click({
    $Global:Number += "9"
    $ShowResult.Text = $Global:Number
})

$Number4.Add_Click({
    $Global:Number += "4"
    $ShowResult.Text = $Global:Number
})

$Number5.Add_Click({
    $Global:Number += "5"
    $ShowResult.Text = $Global:Number
})

$Number6.Add_Click({
    $Global:Number += "6"
    $ShowResult.Text = $Global:Number
})

$Number1.Add_Click({
    $Global:Number += "1"
    $ShowResult.Text = $Global:Number
})

$Number2.Add_Click({
    $Global:Number += "2"
    $ShowResult.Text = $Global:Number
})

$Number3.Add_Click({
    $Global:Number += "3"
    $ShowResult.Text = $Global:Number
})

$Number0.Add_Click({
    $Global:Number += "0"
    $ShowResult.Text = $Global:Number
})

$Reset.Add_Click({
    $Global:Number = ""
    $ShowResult.Text = $Global:Number
})

$Division.Add_Click({
    $Global:FirstNumber = [float]$Global:Number
    $Global:Number = ""
    $Global:Operand = "/"
})

$Multiplication.Add_Click({
    $Global:FirstNumber = [float]$Global:Number
    $Global:Number = ""
    $Global:Operand = "*"
})

$Soustration.Add_Click({
    $Global:FirstNumber = [float]$Global:Number
    $Global:Number = ""
    $Global:Operand = "-"
})

$Addition.Add_Click({
    $Global:FirstNumber = [float]$Global:Number
    $Global:Number = ""
    $Global:Operand = "+"
})

$Result.Add_Click({
    $Global:SecondNumber = [int]$Global:Number
    Switch($Global:Operand) {
        "/" {
            $OperationResult = $FirstNumber / $SecondNumber
            $ShowResult.Text = "$OperationResult"
            $Global:Number = "$OperationResult"
        }
        "*" {
            $OperationResult = $FirstNumber * $SecondNumber
            $ShowResult.Text = "$OperationResult"
            $Global:Number = "$OperationResult"
        }
        "-" {
            $OperationResult = $FirstNumber - $SecondNumber
            $ShowResult.Text = "$OperationResult"
            $Global:Number = "$OperationResult"
        }
        "+" {
            $OperationResult = $FirstNumber + $SecondNumber
            $ShowResult.Text = "$OperationResult"
            $Global:Number = "$OperationResult"
        }
    }
})

# Afficher la fenêtre
$MainWindow.ShowDialog() | Out-Null