# Walkthrough - GitHub MCP Connection

I have updated the configuration to connect Gemini in Android Studio to your GitHub account via MCP.

## Changes Made

### Configuration Update
- [x] Restructured [.gemini/mcp.json](file:///Users/abhishek/AndroidStudioProjects/flutter_local_ai/.gemini/mcp.json) to use the correct schema required by Android Studio.
- [x] Preserved your existing GitHub Personal Access Token in the configuration.

## Next Steps for You

To finalize the connection, please follow these steps in Android Studio:

1.  **Open Settings:**
    - macOS: **Android Studio > Settings**
    - Windows/Linux: **File > Settings**
2.  **Navigate to MCP Servers:**
    - Go to **Tools > AI > MCP Servers**.
3.  **Enable the Server:**
    - Check the box for **Enable MCP Servers**.
    - If the configuration is not already populated, copy the content from [.gemini/mcp.json](file:///Users/abhishek/AndroidStudioProjects/flutter_local_ai/.gemini/mcp.json) into the settings field.
4.  **Verify in Chat:**
    - Type `/mcp` in the Gemini chat window. You should see `github` listed in the available tools.
    - Try a prompt like: *"List my GitHub repositories."*

> [!NOTE]
> If you encounter an "Authorization Exception," please ensure your Personal Access Token has the necessary scopes (like `repo`) and has not expired.

## Verification
- Checked the JSON schema against the official Android documentation.
- Verified that the token was correctly placed in the `Authorization` header.
