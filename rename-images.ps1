# PowerShell script to rename all 30 images in ./image/ to fabric1.jpg, fabric2.webp, etc.
# Exact order from directory listing, preserving extensions

$images = @(
    @{old="69c0d8029bce3a4e11460bc6708e7c02.jpg"; new="fabric1.jpg"},
    @{old="71cbab2d07ee15959e228f03f5708c4f.jpg"; new="fabric2.jpg"},
    @{old="666d806696f4b0f642d4ed85d35ce9de--african-fabrics-african-patterns.jpg"; new="fabric3.jpg"},
    @{old="ankara-wax1.webp"; new="fabric4.webp"},
    @{old="b4a264a3a7e6ecebb9ef1ba58dd366de (1).jpg"; new="fabric5.jpg"},
    @{old="brocade1.webp"; new="fabric6.webp"},
    @{old="chiffon1.webp"; new="fabric7.webp"},
    @{old="dutch-wax1.jpg"; new="fabric8.jpg"},
    @{old="H0391befa0ebb45deb5e84b7593eb1b2ee.jpg_480x480.avif"; new="fabric9.avif"},
    @{old="il_600x600.5427755290_bc3t.webp"; new="fabric10.webp"},
    @{old="il_600x600.5492853215_sm1h.webp"; new="fabric11.webp"},
    @{old="il_800x800.5602730824_ha8s.webp"; new="fabric12.webp"},
    @{old="il_1140xN.2933368843_pg3i.jpg"; new="fabric13.jpg"},
    @{old="il_1588xN.2886851570_79zh.webp"; new="fabric14.webp"},
    @{old="il_1588xN.2892980367_mv3w (1).webp"; new="fabric15.webp"},
    @{old="il_1588xN.2892980367_mv3w.webp"; new="fabric16.webp"},
    @{old="il_1588xN.4104416033_il9f.webp"; new="fabric17.webp"},
    @{old="IMG_0106.webp"; new="fabric18.webp"},
    @{old="kente1.jpg"; new="fabric19.jpg"},
    @{old="lace1.jpg"; new="fabric20.jpg"},
    @{old="OIP (1).webp"; new="fabric21.webp"},
    @{old="OIP (2).webp"; new="fabric22.webp"},
    @{old="OIP (3).webp"; new="fabric23.webp"},
    @{old="OIP (4).webp"; new="fabric24.webp"},
    @{old="OIP (5).webp"; new="fabric25.webp"},
    @{old="OIP (7).webp"; new="fabric26.webp"},
    @{old="OIP (8).webp"; new="fabric27.webp"},
    @{old="OIP (9).webp"; new="fabric28.webp"},
    @{old="OIP (10).webp"; new="fabric29.webp"},
    @{old="OIP (11).webp"; new="fabric30.webp"},
    @{old="OIP (12).webp"; new="fabric31.webp"},
    @{old="OIP (13).webp"; new="fabric32.webp"},
    @{old="OIP (14).webp"; new="fabric33.webp"},
    @{old="OIP.webp"; new="fabric34.webp"}
)

foreach ($img in $images) {
    $oldPath = "./image/$($img.old)"
    $newPath = "./image/$($img.new)"
    if (Test-Path $oldPath) {
        Rename-Item -Path $oldPath -NewName $img.new
        Write-Host "Renamed: $($img.old) -> $($img.new)"
    } else {
        Write-Warning "Not found: $($img.old)"
    }
}

Write-Host "Rename complete! Check ./image/ for fabric1.jpg to fabric34.webp"
