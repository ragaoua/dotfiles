-- Dismiss every notification Notification Center is showing: banners and
-- alerts on screen, or everything when Notification Center is open (fn-n)
-- Needs Accessibility access for the app running it (AeroSpace)

-- Press the first "Clear All" or "Close" action found under e. Walks the tree
-- by hand: on macOS 26, `entire contents` of the window comes back empty
on dismissFirst(e)
	tell application "System Events"
		try
			repeat with anAction in (actions of e)
				if (description of anAction) is in {"Clear All", "Close"} then
					perform anAction
					return true
				end if
			end repeat
		end try
		set children to {}
		try
			set children to UI elements of e
		end try
	end tell
	repeat with child in children
		if my dismissFirst(child) then return true
	end repeat
	return false
end dismissFirst

tell application "System Events"
	if not (exists window "Notification Center" of process "NotificationCenter") then return
	set ncWindow to window "Notification Center" of process "NotificationCenter"
end tell

-- Each pass clears one stack or notification, then the tree is rebuilt, so
-- look again until nothing is left to close
repeat 50 times
	if not my dismissFirst(ncWindow) then exit repeat
	delay 0.1
end repeat
