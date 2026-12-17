CREATE TABLE ELEmployee (
    ELEmployeeID NUMBER(15) PRIMARY KEY,
    SSN VARCHAR2(15) UNIQUE,
    Fname VARCHAR2(30),
    Mname VARCHAR2(30),
    Lname VARCHAR2(30),
    Region VARCHAR2(30),
    Num_device NUMBER(15),
    Phone_number VARCHAR2(15)
);
CREATE TABLE Customer (
    CustomerID NUMBER(15) PRIMARY KEY,
    Fname VARCHAR2(30),
    Gender VARCHAR2(10),
    Lname VARCHAR2(30),
    City VARCHAR2(30),
    Street VARCHAR2(30),
    Governorate VARCHAR2(30),
    Phone_number VARCHAR2(15)
);
CREATE TABLE Customer_Service (
    IssueID NUMBER(15) PRIMARY KEY,
    CustomerID NUMBER(15),
    ELEmployeeID NUMBER(15),
    Issue_description VARCHAR2(255),
    Request_Data DATE,
    Resolution_Data DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (ELEmployeeID) REFERENCES ELEmployee(ELEmployeeID)
);
CREATE TABLE Property (
    Property_ID NUMBER(15) PRIMARY KEY,
    CustomerID NUMBER(15),
    Type VARCHAR2(30),
    DeviceID NUMBER(15),
    City VARCHAR2(30),
    Street VARCHAR2(30),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
CREATE TABLE Payment (
    Payment_ID NUMBER(15) PRIMARY KEY,
    Payment_Type VARCHAR2(30)
);
CREATE TABLE Bill (
    Bill_ID NUMBER(15) PRIMARY KEY,
    Payment_ID NUMBER(15),
    Due_Date DATE,
    Previous_reading NUMBER(15),
    Current_reading NUMBER(15),
    CustomerID NUMBER(15),
    FOREIGN KEY (Payment_ID) REFERENCES Payment(Payment_ID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
CREATE TABLE Device (
    Device_ID NUMBER(15) PRIMARY KEY,
    Bill_ID NUMBER(15),
    Distribution_area VARCHAR2(30),
    FOREIGN KEY (Bill_ID) REFERENCES Bill(Bill_ID)
);
ALTER TABLE Bill
ADD ispaid NUMBER(1) DEFAULT 0;
