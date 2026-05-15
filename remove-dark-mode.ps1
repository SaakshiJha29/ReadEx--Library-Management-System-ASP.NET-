$basePath = 'd:\LMSWebApp\LMSWebApp\Views'

$files = Get-ChildItem -Path $basePath -Recurse -Filter '*.cshtml' | Where-Object {
    (Get-Content $_.FullName -Raw) -match 'dark'
}

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    
    # 1. Remove darkMode: "class", from tailwind config
    $content = $content -replace '(?m)^\s*darkMode:\s*"class",?\s*\r?\n', ''
    
    # 2. Remove .dark CSS rules
    $content = $content -replace '(?s)\s*\.dark\s+input,\s*\.dark\s+select\s*\{[^}]*\}', ''
    $content = $content -replace '(?s)\s*\.dark\s+select\s+option\s*\{[^}]*\}', ''
    $content = $content -replace '(?s)\s*/\*\s*Auto dark mode fixing for inputs\s*\*/\s*\r?\n\s*\.dark\s+input\s*\{[^}]*\}', ''
    
    # 3. Remove dark mode toggle script block
    $content = $content -replace '(?s)\s*<script>\s*//\s*Check local storage for theme preference.*?</script>', ''
    
    # 4. Remove dark: prefixed Tailwind classes
    $content = $content -replace '\s+dark:[a-zA-Z0-9\[\]#/_.:!-]+', ''
    
    # 5. Remove dark mode toggle button
    $content = $content -replace '(?s)\s*<button\s+onclick="toggleTheme\(\)"\s*[^>]*>.*?</button>', ''
    
    # 6. Clean up double spaces in class attributes
    $content = $content -replace '(class="[^"]*?)\s{2,}', '$1 '
    
    Set-Content -Path $file.FullName -Value $content -NoNewline
    Write-Output "Processed: $($file.FullName)"
}

Write-Output 'Done!'
