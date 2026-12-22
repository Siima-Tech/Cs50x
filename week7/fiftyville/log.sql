-- Keep a log of any SQL queries you execute as you solve the mystery.
-- Keep a log of any SQL queries you execute as you solve the mystery.

-- Find the crime scene report for Humphrey Street on July 28, 2025
SELECT description
FROM crime_scene_reports
WHERE year = 2025 AND month = 7 AND day = 28
  AND street = 'Humphrey Street';
-- Result: theft at 10:15am at the Humphrey Street bakery, 3 witnesses, all mention the bakery

-- Read the three witness interviews that mention the bakery
SELECT name, transcript
FROM interviews
WHERE year = 2025 AND month = 7 AND day = 28
  AND transcript LIKE '%bakery%';

-- Eugene: saw the thief withdrawing money at the Leggett Street ATM that morning
-- Raymond: thief made a call under a minute as they left,
--and planned the earliest flight out the next day

SELECT name, transcript
FROM interviews
WHERE year = 2025 AND month = 7 AND day = 28
  AND transcript LIKE '%bakery%'
LIMIT 1 OFFSET 2;

