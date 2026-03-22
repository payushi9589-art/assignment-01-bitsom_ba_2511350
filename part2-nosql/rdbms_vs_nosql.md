## Database Recommendation

For a patient management system, I highly recommend MySQL (an RDBMS) over MongoDB (NoSQL). 

Patient health records demand strict data integrity, structure, and more reliability. MySQL adheres to ACID properties (Atomicity, Consistency, Isolation, Durability). This guarantees that complex transactions (like updating the medical history of any patient and billing at the same time) either succeed entirely or fail entirely—preventing partial updates that could jeopardize patient safety. MongoDB leans towards the BASE philosophy (Basically Available, Soft state, Eventual consistency), which prioritizes availability and flexibility over immediate, strict consistency. In healthcare, eventual consistency (where different doctors might temporarily see different patient data) is unacceptable.

MySql leans towars consistency as per cap theorem. For some scenarios like healthcare knowing that the data is critical and need most recent information it works.

If the startup needed to add a fraud detection module later, this would not change the core database recommendation. Fraud detection often requires traversing highly connected data or streaming logs, but the core patient data must remain in MySQL. For fraud detection, they could implement a specialized secondary system (like a Graph Database for relationships or a Data Warehouse for analytical querying) running alongside the RDBMS, rather than replacing the safe, ACID-compliant primary MySQL database. 