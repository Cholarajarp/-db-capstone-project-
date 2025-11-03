USE LittleLemonDB;
DELIMITER $$
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS MaxQuantity FROM Orders;
END $$
DELIMITER ;
DELIMITER $$
CREATE PROCEDURE ManageBooking(
    IN p_BookingID INT,
    IN p_Date DATE,
    IN p_TableNumber INT,
    IN p_CustomerID INT
)
BEGIN
    UPDATE Bookings
    SET Date = p_Date,
        TableNumber = p_TableNumber,
        CustomerID = p_CustomerID
    WHERE BookingID = p_BookingID;
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_Date DATE,
    IN p_TableNumber INT
)
BEGIN
    UPDATE Bookings
    SET Date = p_Date,
        TableNumber = p_TableNumber
    WHERE BookingID = p_BookingID;
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE AddBooking(
    IN p_Date DATE,
    IN p_TableNumber INT,
    IN p_CustomerID INT
)
BEGIN
    INSERT INTO Bookings (Date, TableNumber, CustomerID)
    VALUES (p_Date, p_TableNumber, p_CustomerID);
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE CancelBooking(
    IN p_BookingID INT
)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = p_BookingID;
END $$
DELIMITER ;






