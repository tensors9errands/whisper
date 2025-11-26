# WEBSITE_SPEC.md - Whisper (Private Chat Platform)

> **NOTE:** This file is for the frontend developer. After the website is created, this file can be deleted from the repository.

## General Description

Whisper is a decentralized private messenger where messages remain encrypted even when processed on blockchain. Metadata is also protected.

## Website Structure

### Home Page (/)

**Header:**
- Logo "Whisper" (click → home)
- Navigation:
  - "Chats" (click → /chats)
  - "New Chat" (click → /new-chat)
  - "Contacts" (click → /contacts)
  - "Settings" (click → /settings)
- "Connect Wallet" button

**Hero:**
- Title: "Private Messenger"
- Subtitle: "Chat with complete privacy - messages encrypted on-chain"
- Button "Start Chatting" (click → /chats)

**Features:**
- "Encrypted Messages" - all messages encrypted
- "Private Groups" - group chats with encryption
- "Secure History" - message history encrypted
- "Metadata Protection" - even metadata is protected

### Page "Chats" (/chats)

**Chat List:**
- List of conversations:
  - Contact name/address
  - Last message preview (encrypted, shown as "***")
  - Timestamp
  - Unread indicator
  - Online status (if available)
  - Click → opens chat

**Search Bar:**
- Search chats by contact name or address

**Filters:**
- All Chats
- Unread Only
- Groups
- Direct Messages

### Page "New Chat" (/new-chat)

**Start Chat Form:**
- Field "Contact Wallet Address" (address input)
- Field "Contact Name" (optional, for display)
- Button "Start Chat"
  - On click: creates new chat
  - Redirects to chat

**Recent Contacts:**
- List of recent contacts
- Click to start chat

### Page "Chat" (/chat/[chatId])

**Chat Header:**
- Contact name/address
- Online status
- Button "Info" - contact details
- Button "More" - options menu

**Messages List:**
- Messages displayed:
  - Your messages (right side)
  - Their messages (left side)
  - All messages encrypted (shown as "***")
  - Timestamps
  - Read receipts (if available)
  - Button "Decrypt" on each message

**Message Input:**
- Text input field
- Button "Encrypt & Send"
  - On click: encrypts message and sends
  - Shows "Sending..."
  - After success: message appears encrypted

**Actions:**
- Button "Decrypt All" - decrypt all messages in chat (requires confirmation)
- Button "Delete Chat" - delete conversation
- Button "Clear History" - clear message history

### Page "Group Chat" (/group/[groupId])

**Group Header:**
- Group name
- Member count
- Button "Group Info" - view members
- Button "Add Members"

**Messages:**
- Same as direct chat
- Shows sender name for each message
- All messages encrypted

**Group Actions:**
- Add members
- Remove members
- Leave group
- Change group settings

### Page "Contacts" (/contacts)

**Contact List:**
- List of all contacts:
  - Name (if set)
  - Wallet address
  - Last chat date
  - Button "Start Chat"
  - Button "Remove Contact"

**Add Contact:**
- Field "Wallet Address" (required)
- Field "Name" (optional)
- Button "Add Contact"

### Page "Settings" (/settings)

**Privacy Settings:**
- Auto-decrypt messages (toggle)
- Show read receipts (toggle)
- Encrypt metadata (toggle)
- Delete messages after X days (dropdown)

**Notification Settings:**
- Enable notifications (toggle)
- Sound settings
- Desktop notifications

**Account:**
- Wallet address display
- Backup encryption keys
- Delete account

## Common UI Elements

### Modals

**Modal "Contact Info":**
- Contact name
- Wallet address
- Last seen
- Button "Start Chat"
- Button "Block Contact"
- Button "Close"

**Modal "Decrypt Message":**
- Warning: "Decrypting will reveal message content. Continue?"
- Buttons: "Cancel", "Confirm Decrypt"

**Modal "Decrypt All":**
- Warning: "Decrypting all messages will reveal entire conversation. Continue?"
- Buttons: "Cancel", "Confirm Decrypt"

**Modal "Group Info":**
- Group name
- Members list
- Created date
- Button "Add Members"
- Button "Leave Group"
- Button "Close"

### Notifications

- "Message sent" (green)
- "New message" (blue, with preview if decrypted)
- "Contact added" (green)
- "Message decrypted" (info)

### Loading

- "Encrypting message..."
- "Sending message..."
- "Decrypting message..."
- "Loading chat..."

## Navigation

- `/` - Home
- `/chats` - Chats list
- `/new-chat` - New chat
- `/chat/[id]` - Chat conversation
- `/group/[id]` - Group chat
- `/contacts` - Contacts
- `/settings` - Settings

## Design

- Modern messaging app design
- Dark theme with purple/blue accents
- Chat bubbles (encrypted shown as "***")
- Smooth scrolling
- Responsive design

## Technical Requirements

- Web3 wallet integration
- Zama FHEVM for message encryption
- Display encrypted messages as "***"
- Real-time message updates (WebSocket)
- Group chat support
- Contact management
- Decryption on user request
- Message history storage

