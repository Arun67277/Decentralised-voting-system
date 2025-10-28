// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Decentralised Voting System
/// @author ...
/// @notice This smart contract enables decentralized voting for proposals.
/// @dev Basic voting functionality: create proposal, vote, and view results.
contract DecentralisedVotingSystem {
    struct Proposal {
        uint256 id;
        string description;
        uint256 voteCount;
    }

    mapping(uint256 => Proposal) public proposals;
    mapping(address => mapping(uint256 => bool)) public hasVoted;

    uint256 public proposalCount;
    address public owner;

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /// @notice Create a new proposal for voting.
    /// @param _description A brief text describing the proposal.
    function createProposal(string memory _description) public onlyOwner {
        proposalCount++;
        proposals[proposalCount] = Proposal(proposalCount, _description, 0);
    }

    /// @notice Vote for a given proposal by ID.
    /// @param _proposalId The unique ID of the proposal to vote on.
    function vote(uint256 _proposalId) public {
        require(_proposalId > 0 && _proposalId <= proposalCount, "Invalid proposal ID");
        require(!hasVoted[msg.sender][_proposalId], "You have already voted");

        proposals[_proposalId].voteCount++;
        hasVoted[msg.sender][_proposalId] = true;
    }

    /// @notice View the winning proposal based on votes.
    /// @return winningId The ID of the winning proposal.
    /// @return description The description of the winning proposal.
    /// @return voteCount The number of votes received.
    function getWinningProposal()
        public
        view
        returns (uint256 winningId, string memory description, uint256 voteCount)
    {
        uint256 highestVotes = 0;
        for (uint256 i = 1; i <= proposalCount; i++) {
            if (proposals[i].voteCount > highestVotes) {
                highestVotes = proposals[i].voteCount;
                winningId = proposals[i].id;
                description = proposals[i].description;
                voteCount = proposals[i].voteCount;
            }
        }
    }
}
