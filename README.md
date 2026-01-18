💻 VHDL ALU Design
Implementarea unei Unități Aritmetice și Logice (ALU) capabile să efectueze operații de bază, proiectată pentru placa de dezvoltare Nexys 4 DDR. Proiectul evidențiază conceptele de proiectare hardware modulară și simulare digitală.

✨ Caracteristici
Capabilitate de calcul pentru operanzi pe 4 biți.

Arhitectură modulară ce permite extinderea ușoară a funcțiilor.

Implementare eficientă a semnalelor de control pentru selecția operațiilor.

Validare completă prin simulări software și testare pe hardware real (FPGA).

🛠️ Tehnologii și Unelte
Limbaj: VHDL

Mediu de dezvoltare: Vivado Design Suite

Hardware țintă: FPGA Nexys 4 DDR

🔢 Operații Implementate
Proiectul suportă următoarele tipuri de operații, selectabile prin unitatea de control:

Aritmetice: Adunare, Scădere, Incrementare, Decrementare.

Logice: AND, OR, XOR, NOT.

📦 Structură Proiect
src — Fișierele sursă VHDL (Unitatea Aritmetică, Unitatea Logică, Mux).

sim — Testbench-uri pentru verificarea funcționalității în simulator.

constraints — Fișierul .xdc pentru maparea pinilor pe placa Nexys 4.

Notă: Design-ul este optimizat pentru consum redus de resurse FPGA și este scalabil pentru arhitecturi pe mai mulți biți.