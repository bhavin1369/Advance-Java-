# Testing Guide - Session Tracking Application

## Overview
This guide provides comprehensive testing procedures for the Session Tracking and Session Counter servlet application.

## Test Environment Setup

### Prerequisites
- Tomcat server running on `localhost:8080`
- Application deployed at `http://localhost:8080/session-tracking/`
- Multiple browsers available (Chrome, Firefox, Safari, Edge)
- Browser developer tools opened (F12)

### Browser Console Access
- Press `F12` to open Developer Tools
- Go to **Application → Cookies** to view session cookies
- Each browser tab/window shows its session ID in the cookie value

## Test Cases

### Test Case 1: Initial Session Creation

**Objective:** Verify that a new session is created when accessing the application

**Steps:**
1. Start Tomcat server
2. Open browser and navigate to `http://localhost:8080/session-tracking/`
3. Click "Start Session Tracking"
4. Observe the displayed session ID

**Expected Results:**
- ✓ Session ID is displayed (e.g., "7A7D2E9C1B6A5F8E9D4C3B2A1E0F")
- ✓ "Active Sessions: 1" is shown
- ✓ "Total Sessions Created: 1" is shown
- ✓ Session creation time is displayed
- ✓ Tomcat console shows: "Session Created"

**Pass/Fail:** _______

---

### Test Case 2: Same Session Across Tabs (Same Browser)

**Objective:** Verify that multiple tabs share the same session

**Steps:**
1. Open application in Tab 1 (note the Session ID)
2. Open the same application in Tab 2 of the same browser
3. Compare Session IDs in both tabs
4. Check active sessions count

**Expected Results:**
- ✓ Session IDs in Tab 1 and Tab 2 are identical
- ✓ "Active Sessions: 1" (not 2)
- ✓ "Total Sessions Created: 2" (because tab 1 + tab 2 initially)
- ✓ Both tabs show the same session information

**Pass/Fail:** _______

---

### Test Case 3: Different Sessions in Different Browsers

**Objective:** Verify that different browsers create separate sessions

**Steps:**
1. Open Chrome and navigate to application (note Session ID)
2. Record the Active Sessions count (should be incrementing)
3. Open Firefox and navigate to same URL (note Session ID)
4. Open Safari and navigate to same URL (note Session ID)
5. Compare all Session IDs and counters

**Expected Results:**
- ✓ All three browsers have different Session IDs
- ✓ "Active Sessions" count increases with each browser (1 → 2 → 3)
- ✓ "Total Sessions Created" shows 3+
- ✓ Each browser displays only its own session info

**Example Output:**
```
Browser 1 (Chrome):  Session ID: ABC123, Active: 1
Browser 2 (Firefox): Session ID: DEF456, Active: 2
Browser 3 (Safari):  Session ID: GHI789, Active: 3
```

**Pass/Fail:** _______

---

### Test Case 4: User Name Personalization

**Objective:** Verify that session attributes are stored and retrieved

**Steps:**
1. Open application in a browser
2. In the "Set User Name" input field, enter "John"
3. Click "Set Name"
4. Verify the name appears
5. Refresh the page (F5)
6. Check if name persists

**Expected Results:**
- ✓ Name input field accepts text
- ✓ After clicking "Set Name", display shows "Current User: John"
- ✓ After refresh, name still shows as "John"
- ✓ Session ID remains the same after refresh
- ✓ Session is identified by the same cookie

**Pass/Fail:** _______

---

### Test Case 5: Page Visit Counter

**Objective:** Verify that visit count increments per session

**Steps:**
1. Open application in a browser
2. Note "Page Visit Count": should be 1
3. Refresh page (F5)
4. Note "Page Visit Count": should be 2
5. Refresh again
6. Note "Page Visit Count": should be 3

**Expected Results:**
- ✓ Initial visit shows "Page Visit Count: 1"
- ✓ Each refresh increments count
- ✓ Visit count resets if session is destroyed
- ✓ Different browsers have independent visit counts

**Pass/Fail:** _______

---

### Test Case 6: Manual Logout

**Objective:** Verify that logout properly destroys session

**Steps:**
1. Open application and note session info
2. Note Active Sessions count
3. Click "Logout" button
4. Verify session is destroyed
5. Check Tomcat console logs

**Expected Results:**
- ✓ Page redirects after logout
- ✓ "Active Sessions" count decrements
- ✓ Accessing app again creates new session with different ID
- ✓ Tomcat console shows: "Session Destroyed"
- ✓ Visit count resets to 1 for new session

**Console Output:**
```
Session Destroyed. SessionID: ABC123
Active Sessions: 1
```

**Pass/Fail:** _______

---

### Test Case 7: Session Timeout Behavior

**Objective:** Verify that sessions timeout after inactivity

**Steps:**
1. Check session timeout setting (should be 30 minutes in web.xml)
2. Open application
3. Note Active Sessions count
4. Wait for timeout period (can reduce timeout to 1 minute for testing)
5. Refresh page after timeout
6. Verify new session created

**Note:** For faster testing, temporarily modify web.xml:
```xml
<timeout>1</timeout>  <!-- 1 minute for testing -->
```

**Expected Results:**
- ✓ After timeout, old session is destroyed
- ✓ Active Sessions count decrements
- ✓ New session created with different ID
- ✓ Tomcat console shows session destroyed and created

**Pass/Fail:** _______

---

### Test Case 8: Concurrent User Simulation

**Objective:** Verify thread-safe operations under concurrent access

**Steps:**
1. Open 5-10 browser windows/tabs with different browsers
2. Rapidly click refresh in multiple windows
3. Monitor Active Sessions count
4. Observe counter accuracy

**Expected Results:**
- ✓ All sessions tracked correctly
- ✓ Active sessions count is accurate
- ✓ No race conditions or corrupted data
- ✓ Each session displays correct information

**Pass/Fail:** _______

---

### Test Case 9: Session Information Display

**Objective:** Verify all session information displays correctly

**Steps:**
1. Open application
2. Check that all required information is displayed:
   - Session ID
   - Current User
   - Session Creation Time (formatted date/time)
   - Last Accessed Time (formatted date/time)
   - Max Inactive Interval (in seconds)
   - Page Visit Count

**Expected Results:**
- ✓ Session ID displays as valid 32-char string
- ✓ Creation time is current date/time
- ✓ Last accessed time updates on each refresh
- ✓ Max Inactive Interval shows 1800 (30 minutes in seconds)
- ✓ Visit count starts at 1

**Pass/Fail:** _______

---

### Test Case 10: Counter Accuracy Under Load

**Objective:** Verify counter accuracy with multiple sessions

**Steps:**
1. Open 3 browsers and create sessions (Active = 3, Total = 3)
2. Close Browser 1 (Active = 2, Total = 3)
3. Open Browser 4 (Active = 3, Total = 4)
4. Close Browser 2 (Active = 2, Total = 4)
5. Open Browser 5 (Active = 3, Total = 5)

**Expected Results:**
- ✓ Active sessions count match actual browser count
- ✓ Total sessions count never decreases
- ✓ Counters always match expectations
- ✓ No off-by-one errors

**Sequence Check:**
```
Step 1: Active=3, Total=3  ✓
Step 2: Active=2, Total=3  ✓
Step 3: Active=3, Total=4  ✓
Step 4: Active=2, Total=4  ✓
Step 5: Active=3, Total=5  ✓
```

**Pass/Fail:** _______

---

### Test Case 11: Cookie Management

**Objective:** Verify session cookie creation and management

**Steps:**
1. Open Developer Tools (F12 → Application → Cookies)
2. Navigate to application
3. Look for JSESSIONID cookie
4. Check cookie properties:
   - Domain
   - Path
   - Expiration
   - HttpOnly flag
5. Verify cookie persists across requests

**Expected Results:**
- ✓ JSESSIONID cookie exists
- ✓ Cookie domain is "localhost"
- ✓ Cookie path is "/"
- ✓ Expiration is "Session" (expires when browser closes)
- ✓ HttpOnly flag is set (secure = checked)
- ✓ Closing browser removes cookie
- ✓ Opening browser again creates new session

**Pass/Fail:** _______

---

### Test Case 12: Browser History Navigation

**Objective:** Verify session persistence when navigating browser history

**Steps:**
1. Open application
2. Click "Set Name" and enter a name
3. Navigate away using browser back button
4. Navigate forward using browser forward button
5. Check if session still exists

**Expected Results:**
- ✓ Going back doesn't destroy session
- ✓ Going forward shows updated page state
- ✓ Session ID remains the same
- ✓ Name persists through navigation

**Pass/Fail:** _______

---

### Test Case 13: Response Time Verification

**Objective:** Verify application responds within acceptable time

**Steps:**
1. Open Developer Tools (F12 → Network tab)
2. Refresh page multiple times
3. Monitor response times
4. Check page load times

**Expected Results:**
- ✓ Page loads in < 500ms
- ✓ Consistent response times
- ✓ No timeout errors
- ✓ No 500 Internal Server Errors

**Pass/Fail:** _______

---

### Test Case 14: UI Element Verification

**Objective:** Verify all UI elements are present and functional

**Elements to Check:**
- [ ] Session counter statistics displayed
- [ ] Current session information display
- [ ] User name input field
- [ ] "Set Name" button functional
- [ ] "Refresh" button works
- [ ] "Logout" button works
- [ ] Responsive design (try resizing browser)
- [ ] Colors and styling applied
- [ ] All text visible and readable

**Pass/Fail:** _______

---

### Test Case 15: Tomcat Logs Verification

**Objective:** Verify that logs contain correct session events

**Steps:**
1. Open Tomcat logs: `$TOMCAT_HOME/logs/catalina.out`
2. Access application
3. Check for session creation log
4. Logout and check for destruction log
5. Verify log messages contain correct Session IDs

**Expected Log Entries:**
```
Session Created. SessionID: ABC123D456E789F...
Active Sessions: 1
Total Sessions Created: 1

Session Destroyed. SessionID: ABC123D456E789F...
Active Sessions: 0
Total Sessions Created: 1
```

**Pass/Fail:** _______

---

## Test Results Summary

| Test Case | Result | Notes |
|-----------|--------|-------|
| 1. Session Creation | PASS / FAIL | |
| 2. Same Session Tabs | PASS / FAIL | |
| 3. Different Browsers | PASS / FAIL | |
| 4. User Name Storage | PASS / FAIL | |
| 5. Visit Counter | PASS / FAIL | |
| 6. Manual Logout | PASS / FAIL | |
| 7. Session Timeout | PASS / FAIL | |
| 8. Concurrent Users | PASS / FAIL | |
| 9. Info Display | PASS / FAIL | |
| 10. Counter Accuracy | PASS / FAIL | |
| 11. Cookie Management | PASS / FAIL | |
| 12. History Navigation | PASS / FAIL | |
| 13. Response Time | PASS / FAIL | |
| 14. UI Elements | PASS / FAIL | |
| 15. Logs | PASS / FAIL | |

**Total Tests Passed:** _____ / 15
**Overall Status:**  ✓ PASSED / ✗ FAILED

---

## Known Behaviors (Not Bugs)

1. **Same Session ID in Same Browser:** Normal - browser tabs share session by design
2. **Active Sessions Stays 1 After Logout:** Expected - session is destroyed before redirect
3. **Visit Count Resets After Logout:** Expected - new session means new attributes
4. **Total Increasing:** Expected - total never decreases, only active sessions count changes

## Performance Benchmarks

| Metric | Expected | Actual |
|--------|----------|--------|
| Page Load Time | < 500ms | |
| Session Creation | < 100ms | |
| Counter Update | Instant | |
| Max Concurrent Sessions | 100+ | |

---

## Troubleshooting During Testing

| Issue | Solution |
|-------|----------|
| Session not persisting | Enable cookies in browser |
| Counter not updating | Clear browser cache |
| 404 error | Check deployment path |
| Tomcat not running | Start Tomcat server |
| Port conflict | Change Tomcat port |
| Logs not found | Check $TOMCAT_HOME/logs/ |

---

**Test Date:** ____________  
**Tester Name:** ____________  
**Overall Result:** ✓ PASS / ✗ FAIL  
**Comments:** _________________________________________________

