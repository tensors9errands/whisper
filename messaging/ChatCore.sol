// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";

contract ChatCore is ZamaEthereumConfig {
    struct Message {
        address sender;
        address recipient;
        bytes32 encryptedContent;
        uint256 timestamp;
        bool read;
    }

    mapping(bytes32 => Message[]) public conversations;
    mapping(address => address[]) public contacts;

    event MessageSent(address indexed from, address indexed to, uint256 messageId);
    event MessageRead(address indexed reader, uint256 messageId);

    function sendMessage(
        address recipient,
        bytes32 encryptedContent
    ) external returns (uint256 messageId) {
        bytes32 convKey = keccak256(abi.encodePacked(
            msg.sender < recipient ? msg.sender : recipient,
            msg.sender < recipient ? recipient : msg.sender
        ));
        
        messageId = conversations[convKey].length;
        conversations[convKey].push(Message({
            sender: msg.sender,
            recipient: recipient,
            encryptedContent: encryptedContent,
            timestamp: block.timestamp,
            read: false
        }));

        // Add to contacts if not exists
        bool contactExists = false;
        for (uint i = 0; i < contacts[msg.sender].length; i++) {
            if (contacts[msg.sender][i] == recipient) {
                contactExists = true;
                break;
            }
        }
        if (!contactExists) {
            contacts[msg.sender].push(recipient);
        }

        emit MessageSent(msg.sender, recipient, messageId);
    }

    function markAsRead(bytes32 convKey, uint256 messageId) external {
        Message storage message = conversations[convKey][messageId];
        require(message.recipient == msg.sender, "Not recipient");
        message.read = true;
        emit MessageRead(msg.sender, messageId);
    }
}


