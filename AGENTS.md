# Architecture Decisions
- FinClarity intentionally has no sign-in UI; all app records use one fixed primary-owner UUID and RLS exposes that shared ledger to anonymous and authenticated visitors.