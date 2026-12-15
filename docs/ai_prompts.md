

# AI-Assisted Development Log

**AI Tool:** Claude (claude.ai)

This document contains the prompts used during the development of this project, arranged in chronological order. It shows how AI was used as a development assistant for technical discussions, implementation guidance, debugging, and validation throughout the project.

---

## Step 1: Project Planning and Structure

**Reference:** `Assessment_Brief.pdf`

> I want to build a Flutter application based on the requirements I've shared. Let's start by planning the project structure. Suggest a suitable folder organization and architecture, and explain how the main features should be separated.

**Outcome:** Reviewed the proposed architecture and established the project structure.

---

## Step 2: Project Setup

> Let's set up the project first. Suggest the required pubspec.yaml configuration and dependencies based on the planned architecture. Make sure the packages are compatible with the Flutter version.

**Outcome:** Finalized the initial project configuration and dependencies.

---

## Step 3: Dio Setup

> For the networking layer, I'm planning to use Dio. Suggest a clean API client structure with base URL configuration, interceptors, timeouts, and centralized error handling. Keep it consistent with the existing project structure.

**Outcome:** Planned and configured the Dio networking layer.

---

## Step 4: API Integration

> Let's move to the data layer. Based on the API response structure, suggest the required DTOs, models, data sources, and repository implementation. Keep the mapping and data flow consistent with the architecture we've established.

**Outcome:** Developed the API integration and repository layer.

---

## Step 5: Language Setup

> I want to support both English and Bangla. Suggest a localization setup with a proper language-switching mechanism. The selected language should also persist after restarting the application.

**Outcome:** Added English and Bangla localization.

---

## Step 6: Dark and Light Theme

> Let's work on the theme configuration now. Suggest a centralized approach for managing light and dark themes, including colors and text styles. I want the UI to remain consistent across all screens.

**Outcome:** Established centralized light and dark theme configuration.

---

## Step 7: Notice Screen

> Let's move to the main Notice screen. Based on the UI requirements I've provided, suggest how to structure the notice cards, category filters, attachments, and read/unread indicators. Keep the design consistent with the existing theme setup.

**Outcome:** Developed the main Notice screen and its UI components.

---

## Step 8: State Management and Interactions

> I'm using Riverpod for state management. Suggest an appropriate approach for handling notice loading, category filtering, read/unread status, and user interactions. Also consider optimistic updates, rollback, swipe actions, and Undo functionality.

**Outcome:** Integrated Riverpod state management and notice interactions.

---

## Step 9: API Parsing Issue

**Reference:** Current project source code.

> The application is showing "Couldn't load notices" even though the internet connection is available. Review the API response and current model serialization. Identify the root cause and explain the necessary changes without affecting the existing architecture.

**Outcome:** Identified the JSON field naming mismatch and corrected the serialization configuration using `FieldRename.snake`.

---

## Step 10: Implementation Errors

**Reference:** Error messages and related source files.

> I'm facing some implementation errors. Review the provided error messages along with the related source files. Analyze the root cause and suggest the appropriate changes while keeping the existing coding structure intact.

**Outcome:** Investigated and resolved the affected implementation issues.

---

## Step 11: Empty State Testing

> I want to validate the Empty State. Review the mock API implementation and identify the easiest way to simulate an empty response. Also suggest how to restore the normal mock response afterward.

**Outcome:** Identified the mock API configuration for Empty State testing.

---

## Step 12: Connectivity and Retry Investigation

> I turned off the internet and then turned it back on, but the application still shows the network error. Review the connectivity service and retry flow. Help me identify why it is not recovering and suggest a more reliable approach.

**Outcome:** Investigated connectivity detection limitations and retry behavior.

---

## Step 13: iOS Simulator Connectivity Fix

**Reference:** Error screenshot and current source file.

> Internet is working on my Mac, but the iOS simulator still reports no connectivity. Review the current ConnectivityService implementation and analyze why this is happening. Suggest a reliable solution and make sure the retry flow can load the notices once connectivity is restored.

**Outcome:** Addressed the connectivity detection issue using DNS-based validation.

---

## Step 14: Screenshots and Screen Recording

> I have prepared screenshots of all application screens and a screen recording. Suggest a clean way to organize and present these assets on GitHub. Make sure the presentation follows the submission requirements.

**Outcome:** Organized screenshots and screen recording for GitHub presentation.

---

## Development Approach

Claude was used as a development assistant for exploring technical approaches, reviewing implementation decisions, investigating errors, and improving the overall development workflow.

The development process was iterative. AI suggestions were reviewed and adapted to the existing codebase rather than being treated as direct implementation instructions. Architecture, technical decisions, code integration, and final validation remained developer-led.