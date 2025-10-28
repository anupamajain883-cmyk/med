// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title MedHistory - Patient Health Record System
 * @dev A decentralized system to securely store and manage patient medical records.
 */
contract MedHistory {
    address public admin;

    struct Patient {
        string name;
        uint256 age;
        string medicalHistory;
        bool exists;
    }

    mapping(address => Patient) private patients;

    event PatientRegistered(address indexed patientAddress, string name);
    event MedicalRecordUpdated(address indexed patientAddress, string newRecord);

    constructor() {
        admin = msg.sender;
    }

    /**
     * @dev Register a new patient in the system.
     * @param _name Name of the patient.
     * @param _age Age of the patient.
     */
    function registerPatient(string memory _name, uint256 _age) external {
        require(!patients[msg.sender].exists, "Patient already registered");
        patients[msg.sender] = Patient(_name, _age, "", true);
        emit PatientRegistered(msg.sender, _name);
    }

    /**
     * @dev Update a patient's medical record.
     * @param _newRecord New health record or medical notes.
     */
    function updateMedicalRecord(string memory _newRecord) external {
        require(patients[msg.sender].exists, "Patient not registered");
        patients[msg.sender].medicalHistory = _newRecord;
        emit MedicalRecordUpdated(msg.sender, _newRecord);
    }

    /**
     * @dev View patient details.
     * @param _patient Address of the patient to view.
     */
    function getPatientRecord(address _patient)
        external
        view
        returns (string memory name, uint256 age, string memory medicalHistory)
    {
        require(patients[_patient].exists, "Patient not found");
        Patient memory p = patients[_patient];
        return (p.name, p.age, p.medicalHistory);
    }
}
