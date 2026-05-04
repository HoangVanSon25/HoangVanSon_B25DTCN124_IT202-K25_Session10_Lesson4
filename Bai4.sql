create database Bao_Cao_Doanh_Thu;
use Bao_Cao_Doanh_Thu;

CREATE TABLE Pharmacy_Inventory (
	Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
	Drug_Name VARCHAR(255),
	Batch_Number VARCHAR(50),
	Expiry_Date DATE,
	Quantity INT
);


-- Nếu dùng 2 Index đơn (trên Drug_Name và Expiry_Date): Cơ sở dữ liệu sẽ tra "cuốn sổ" Tên để lấy ra 1000 hộp Paracetamol, tra "cuốn sổ" Ngày để lấy ra 500 hộp hết hạn 2025-12-31, rồi ngồi dò chéo xem hộp nào khớp cả 2 danh sách
-- Nếu dùng 1 Composite Index (Drug_Name, Expiry_Date): Cơ sở dữ liệu tra đúng 1 cuốn sổ đã được xếp sẵn theo Tên, ai trùng Tên thì xếp tiếp theo Ngày. Nó lật đúng một phát ra luôn vị trí hộp thuốc cần tìm.

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date = '2025-12-31';

-- khi sử dụng LIKE '%keyword%'.
-- nó sẽ bị vô hiệu hóa bởi vì khi tìm kiếm thì keyword này có thể nằm giữa bất kỳ tư nào trong các từ 
-- vậy nên nó sẽ bắt buộc phải đọc từ đầu dòng đến cuối bảng 

-- Giải pháp:  Bắt buộc người dùng phải nhập từ khóa bắt đầu từ ký tự nào 