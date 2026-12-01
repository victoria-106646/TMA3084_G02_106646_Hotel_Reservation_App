# REQ-12: Make a Hotel Reservation

The system shall allow guests to make a hotel reservation by entering valid personal details, selecting check-in and check-out dates, choosing a room type, and confirming their booking.

## Acceptance Criteria

**AC1 – Empty Form Validation**

Given the booking form is open,

When the guest clicks Book Now without entering the required details,

Then the system displays validation errors for the required fields.

**AC2 – Email Validation**

Given the guest enters an invalid email address,

When the guest clicks Book Now,

Then the system displays an email validation error.

**AC3 – Check-in and Check-out Date Validation**

Given the guest selects check-in and check-out dates,

When the guest selects a check-out date that is not after the check-in date,

Then the system prevents the invalid date selection.

**AC4 – Successful Booking Confirmation**

Given the guest enters valid details and selects valid booking information,

When the guest clicks Book Now,

Then the system displays a booking confirmation dialog containing the reservation details and total price.

**AC5 – Room Selection and Price Update**

Given the guest selects a different room type,

When the room selection changes,

Then the system updates the booking price according to the selected room type.
