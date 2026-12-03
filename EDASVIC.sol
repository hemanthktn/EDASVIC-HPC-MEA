// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract EDASVICStorageVerification {

    /* =====================================================
                        ROLE DEFINITIONS
    ===================================================== */

    enum Role {
        None,
        DataOwner,
        Verifier
    }

    /* =====================================================
                        USER STRUCTURE
    ===================================================== */

    struct User {
        string username;
        string fullname;
        string email;
        string mobile;
        string passwordHash;
        Role role;
        bool registered;
    }

    mapping(string => User) private users;

    /* =====================================================
                        FILE STRUCTURE
    ===================================================== */

    struct FileData {
        uint fileId;
        string fileName;
        string ownerUsername;
        string merkleRoot;
        uint totalChunks;
        uint uploadTime;
        bool exists;
    }

    mapping(uint => FileData) public files;

    uint public fileCounter = 0;

    /* =====================================================
                        CHUNK STRUCTURE
    ===================================================== */

    struct ChunkData {
        uint chunkId;
        uint fileId;
        string cid;
        string chunkHash;
    }

    mapping(uint => ChunkData[]) public fileChunks;

    /* =====================================================
                        EVENTS
    ===================================================== */

    event UserRegistered(
        string username,
        Role role
    );

    event FileUploaded(
        uint fileId,
        string fileName,
        string owner
    );

    event ChunkStored(
        uint fileId,
        uint chunkId,
        string cid
    );

    event FileVerified(
        uint fileId,
        bool result
    );

    /* =====================================================
                        USER REGISTRATION
    ===================================================== */

    function registerUser(
        string memory _username,
        string memory _fullname,
        string memory _email,
        string memory _mobile,
        string memory _passwordHash,
        Role _role
    ) public {

        require(!users[_username].registered, "User already exists");

        users[_username] = User({
            username : _username,
            fullname : _fullname,
            email : _email,
            mobile : _mobile,
            passwordHash : _passwordHash,
            role : _role,
            registered : true
        });

        emit UserRegistered(_username,_role);
    }

    /* =====================================================
                        USER LOGIN CHECK
    ===================================================== */

    function loginUser(
        string memory _username,
        string memory _passwordHash
    ) public view returns(bool){

        require(users[_username].registered,"User not registered");

        if(
            keccak256(bytes(users[_username].passwordHash)) ==
            keccak256(bytes(_passwordHash))
        ){
            return true;
        }

        return false;
    }

    /* =====================================================
                        USER EXISTS CHECK
    ===================================================== */

    function userExists(
        string memory _username
    ) public view returns(bool){

        return users[_username].registered;
    }

    /* =====================================================
                        GET USER DETAILS
    ===================================================== */

    function getUser(
        string memory _username
    ) public view returns(
        string memory,
        string memory,
        string memory,
        string memory,
        Role
    ){

        require(users[_username].registered,"User not found");

        User memory u = users[_username];

        return(
            u.username,
            u.fullname,
            u.email,
            u.mobile,
            u.role
        );
    }

    /* =====================================================
                        FILE UPLOAD
    ===================================================== */

    function uploadFile(
        string memory _fileName,
        string memory _ownerUsername,
        string memory _merkleRoot,
        uint _totalChunks
    ) public {

        require(users[_ownerUsername].registered,"Owner not registered");
        require(users[_ownerUsername].role == Role.DataOwner,"Not DataOwner");

        fileCounter++;

        files[fileCounter] = FileData({
            fileId : fileCounter,
            fileName : _fileName,
            ownerUsername : _ownerUsername,
            merkleRoot : _merkleRoot,
            totalChunks : _totalChunks,
            uploadTime : block.timestamp,
            exists : true
        });

        emit FileUploaded(
            fileCounter,
            _fileName,
            _ownerUsername
        );
    }

    /* =====================================================
                        STORE CHUNK INFO
    ===================================================== */

    function storeChunk(
        uint _fileId,
        uint _chunkId,
        string memory _cid,
        string memory _chunkHash
    ) public {

        require(files[_fileId].exists,"File not found");

        fileChunks[_fileId].push(
            ChunkData({
                chunkId : _chunkId,
                fileId : _fileId,
                cid : _cid,
                chunkHash : _chunkHash
            })
        );

        emit ChunkStored(
            _fileId,
            _chunkId,
            _cid
        );
    }

    /* =====================================================
                        GET FILE DETAILS
    ===================================================== */

    function getFileDetails(
        uint _fileId
    ) public view returns(
        string memory,
        string memory,
        string memory,
        uint,
        uint
    ){

        require(files[_fileId].exists,"File not found");

        FileData memory f = files[_fileId];

        return(
            f.fileName,
            f.ownerUsername,
            f.merkleRoot,
            f.totalChunks,
            f.uploadTime
        );
    }

    /* =====================================================
                        GET CHUNKS
    ===================================================== */

    function getChunks(
        uint _fileId
    ) public view returns(ChunkData[] memory){

        require(files[_fileId].exists,"File not found");

        return fileChunks[_fileId];
    }

    /* =====================================================
                        GET CHUNK COUNT
    ===================================================== */

    function getChunkCount(
        uint _fileId
    ) public view returns(uint){

        require(files[_fileId].exists,"File not found");

        return fileChunks[_fileId].length;
    }

    /* =====================================================
                        GET CHUNK DETAILS
    ===================================================== */

    function getChunkDetails(
        uint _fileId,
        uint _index
    ) public view returns(
        uint,
        string memory,
        string memory
    ){

        require(files[_fileId].exists,"File not found");
        require(_index < fileChunks[_fileId].length, "Chunk index out of bounds");

        ChunkData memory c = fileChunks[_fileId][_index];

        return(
            c.chunkId,
            c.cid,
            c.chunkHash
        );
    }

    /* =====================================================
                        VERIFY FILE
    ===================================================== */

    function verifyFile(
        uint _fileId,
        string memory _calculatedMerkleRoot
    ) public returns(bool){

        require(files[_fileId].exists,"File not found");

        string memory storedRoot = files[_fileId].merkleRoot;

        bool result = false;

        if(
            keccak256(bytes(storedRoot)) ==
            keccak256(bytes(_calculatedMerkleRoot))
        ){
            result = true;
        }

        emit FileVerified(_fileId,result);

        return result;
    }

    /* =====================================================
                        GET TOTAL FILES
    ===================================================== */

    function getTotalFiles() public view returns(uint){
        return fileCounter;
    }

}
