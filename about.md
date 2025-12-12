1. User Types (for the app ecosystem)


1.	Customer (End User) App – what people in California/Ghana use to:
o	Get quotes, book shipments, pay, and track boxes.
2.	Operations / Admin Web Portal – for your team:
o	Manage shipments, payments, riders, customs, warehouses.
3.	Driver / Rider App (or lightweight web app):
o	For pickups/deliveries in California and in Accra.

 
2. Core Flows for the Customer App

A. Onboarding & Profile

Features:
•	Sign up / Login
o	Phone number + OTP
o	Email + password
o	Social login (Google/Apple) – optional Phase 2
•	Profile:
o	Full name
o	Phone number(s) (US / Ghana if they have both)
o	Email
o	Default pickup address (California)
o	Default delivery address(es) (Accra / other Ghana cities)
o	ID document upload (for KYC – passport or Ghana Card)

Why: Shipping and customs need verified ID + proper contacts.
 
B. Shipment Creation (Booking Flow)



Step 1 – Choose Shipment Type
•	“Barrel/Box”
•	“Electronics”
•	“Fragile Items”
•	“Documents”
•	“Car Parts / Other”

This can influence pricing & documentation.

Step 2 – From & To
•	Pickup address (California)
o	Use map + address autocomplete
•	Delivery address (Ghana)
o	Address + landmark
o	Optionally GhanaPostGPS (if you want to be advanced in Ghana)
•	Contact person at destination
o	Name
o	Phone number (Ghana)
o	Alternate number (optional)

Step 3 – Package Details
•	Type of package (barrel, medium box, large box, custom)
•	Estimated weight (kg) and dimensions (optional)
•	Contents description (important for customs)
•	Declared value (for insurance)
•	Add photos of items or box (optional but useful)

Step 4 – Shipping Options
•	Economy Sea Freight (cheaper, slower – e.g., 4–6 weeks)
•	Express Air Freight (more expensive, faster – e.g., 5–10 days)
•	Door-to-Door (default)
•	Warehouse Pickup (optional later)

Each option shows:
•	Estimated delivery date range
•	Price breakdown (shipping, handling, insurance, any surcharges)

Step 5 – Summary & Confirmation
•	Show:
o	Pickup & delivery addresses
o	Shipment type, weight/value
o	Price
o	Estimated delivery window
•	User can add:
o	Promo code
o	Special instructions (e.g., “Call before delivery”, “Fragile”)

Step 6 – Payment
•	Cards (Visa/Mastercard)
•	Apple Pay / Google Pay (nice to have)
•	In Ghana: Mobile Money (MTN, Vodafone, AirtelTigo) – even if this is later phase
•	Option for:
o	Full payment upfront
o	Deposit now, balance on delivery (based on your business decision)

After Payment
•	Generate Shipment ID
•	Show QR code / barcode (for your riders)
•	Email + push notification with shipment receipt.
 
C. Tracking & Notifications

This is what makes people feel safe sending barrels & boxes.

Shipment Timeline Statuses:
•	“Pickup scheduled”
•	“Picked up”
•	“At California warehouse”
•	“Loaded on vessel/flight”
•	“In transit to Ghana”
•	“Arrived in Accra – clearing customs”
•	“Out for delivery”
•	“Delivered”

App Features:
•	Tracking screen with:
o	Status timeline
o	Last update time
o	Location (high level – e.g., “At Port of Tema”, “At Accra Warehouse”)
•	Map view (optional at MVP; basic text tracking is fine initially)
•	Notifications:
o	Pickup booked
o	Rider is on the way (for pickup/delivery)
o	Shipment loaded
o	Shipment arrived in Ghana
o	Out for delivery
o	Delivered + proof of delivery

Proof of Delivery:
•	Photo of package at door
•	Name + signature of receiver (on phone screen)
•	OTP code receiver must read out to rider (to confirm delivery)
 
D. Pickup Scheduling

Features:
•	Choose pickup date and time slot:
o	Same-day / next-day (if available)
o	Time window (e.g., 9–12, 12–3, 3–6)
•	Show pickup fee (if any) or free above certain amount.
•	Edit / reschedule / cancel pickup within limits.

Rider Assignment (backend)
•	User just sees:
o	Rider assigned
o	Rider name & phone number
o	ETA
 
E. Wallet & Payments (Optional but Powerful)


Wallet features:
•	Top up using:
o	Card
o	Mobile money
•	View balance
•	Use wallet balance to pay for shipments
•	Refunds go into wallet

Payment History:
•	List of all transactions:
o	Amount
o	Method
o	Shipment ID
o	Date/time
 
F. Support & Communication

Help Center:
•	FAQs:
o	What can I ship?
o	Restricted items list
o	How long does shipping take?
o	Insurance info
•	Live chat (or WhatsApp integration)
•	Email support form
•	Call button (US line / Ghana line)

In-Shipment Chat (nice to have later):
•	Chat attached to a specific shipment
•	For users to ask about their box and your ops team to reply
 
G. Documents & Compliance

Inside the app:
•	Upload ID (passport/Ghana Card)
•	Accept Terms & Conditions
•	View:
o	Invoice
o	Packing list
o	Customs-related notices (very basic for users, detailed is backend)

For customs strictness (future feature):
•	Mark items requiring special clearance
•	Ask extra info for certain goods (electronics, high value items, etc.)
 
H. Ratings & Referrals

Ratings:
•	After delivery, user can:
o	Rate experience (1–5 stars)
o	Leave short feedback

Referrals:
•	Generate referral code/link
•	User earns discounts or credit when others ship using their code
 
3. Admin & Driver (Briefly – so you plan properly)

A. Admin / Operations Portal (Web)

You’ll need:
•	Dashboard of shipments with filters
•	Assign riders for pickup/delivery
•	Manually update shipment statuses
•	Manage pricing rules:
o	By weight/box type
o	Sea vs air freight
•	View payments & outstanding balances
•	Manage users & their KYC
•	Export reports (Excel: revenue, volume, routes)
 
B. Rider App (California & Ghana)

Basic features:
•	See assigned pickups/deliveries
•	Navigate using maps
•	Mark “Picked up” / “Delivered”
•	Capture:
o	Photos
o	Signature
o	Receiver details
•	Scan shipment barcode/QR code to update status.
 
4. Technical / Product Specs (High-Level)

Platforms
•	Phase 1:
o	Customer app: Android + iOS (React Native or Flutter to move faster)
o	Admin: Web (React/Next.js, etc.)
•	Backend:
o	REST/GraphQL API
o	Database (PostgreSQL/MySQL)
o	Cloud hosting (AWS, GCP, Azure)

Integrations
•	Payment:
o	Stripe/Square for US cards
o	Ghana: Paystack/Flutterwave + MoMo later
•	Maps:
o	Google Maps
•	Notifications:
o	Firebase Cloud Messaging
o	Email (e.g., SendGrid)

Security
•	Encrypted communication (HTTPS/TLS)
•	Store minimal sensitive info
•	Role-based access (admin, ops, rider, customer)
•	Logs & audits for status changes
 
5. Suggested MVP vs Phase 2

MVP (must have):
•	Sign up / login
•	Profile & addresses
•	Create shipment + quote
•	Payment (card)
•	Basic tracking status (manual updates from ops)
•	Pickup scheduling
•	Simple notifications
•	Admin backend to manage all this

Phase 2 (nice to have):
•	Wallet balance
•	Mobile money payments in Ghana
•	Referral system
•	In-app chat
•	More detailed tracking + maps
•	Advanced pricing engine
•	Automated integration with shipping line/air cargo tracking
 

