on open location this_url
    log "Received URL: " & this_url
    
    -- Check if it is a vscode URL
    if this_url starts with "vscode://" then
        -- Replace scheme with antigravity://
        set new_url to "antigravity://" & text 10 of this_url
        
        log "Redirecting to: " & new_url
        
        -- Open with system default for antigravity:// (which is Antigravity)
        do shell script "open \"" & new_url & "\""
    else
        -- Pass through verification
        display dialog "Received non-vscode URL: " & this_url
    end if
end open location
