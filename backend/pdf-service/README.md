# LitCollab PDF API

This Spring Boot service handles only private PDF uploads, authorized downloads, and PDFBox text extraction. It does not call Gemini, update Premium plans, or send FCM push notifications.

## API routes

| Method | Route | What it does |
|---|---|---|
| GET | `/api/health` | Local health check, no authentication |
| POST | `/api/workspaces/{workspaceId}/pdfs` | Validate and upload multipart field `file` |
| GET | `/api/workspaces/{workspaceId}/pdfs/{fileId}` | Download a PDF linked to this workspace |
| GET | `/api/workspaces/{workspaceId}/pdfs/{fileId}/text` | Extract its text |
| DELETE | `/api/workspaces/{workspaceId}/pdfs/{fileId}` | Remove one workspace reference and delete the disk file after the last reference is gone |

Every non-health route requires `Authorization: Bearer <Firebase ID token>`. The service verifies the token with Firebase Admin and checks workspace membership in Firestore. Owner, Admin, and Member can add a PDF. Viewer can read PDFs but cannot add or remove them. Removal is allowed to the uploader or a workspace manager.

## Validation and quota

- PDFBox parses the bytes. The file must be a readable PDF with 1–15 pages and at most 10 MiB.
- The service ignores the original client path. Files stay below `PDF_STORAGE_ROOT/{uid}/{sha256}.pdf` outside public web roots.
- `private_pdfs` contains file metadata. `workspace_articles.privatePdfRef` links the file to one or more workspaces.
- A Free account can hold four active distinct PDF hashes across its workspace references. The fifth distinct active file is rejected. The same content hash is counted once. Deleting the last workspace reference frees that slot. Premium plan is read from `subscriptions/{uid}`.
- Firestore transactions reserve a quota slot before the disk write and add a workspace reference after the file is ready. Failed uploads release their pending reservation.
- Publications never receive local disk paths.

## Firebase prerequisites

1. Create the Firebase project and enable Firebase Authentication and Cloud Firestore.
2. Use a test account whose `workspace_members` documents include `workspaceId`, `uid`, and `role` (`owner`, `admin`, `member`, or `viewer`).
3. Store the plan in `subscriptions/{uid}.plan` as `free` or `premium`. Missing subscription means `free`.
4. Put the Firestore indexes from `firestore-indexes.json` into the Firebase project's index configuration. Deploy them through the Firebase CLI when the root `firebase.json` exists.
5. Generate a Firebase service-account key for local development and keep it outside both the Flutter repository and this backend folder. The server account needs Firebase Auth token verification and Firestore access.

The service expects these top-level collections:

```text
workspace_members/{memberDocumentId}
  workspaceId: string
  uid: string
  role: owner | admin | member | viewer

subscriptions/{uid}
  plan: free | premium

private_pdfs/{uid_sha256}
  fileId, ownerUid, sha256, sizeBytes, pageCount, displayName, status

workspace_articles/{workspaceHash_fileHash}
  workspaceId, privatePdfRef, addedBy, sourceNo, addedAt
```

## Run locally on Windows

Set the service-account path in PowerShell. The JSON file stays outside Git:

```powershell
$env:GOOGLE_APPLICATION_CREDENTIALS = 'C:\path\outside\repo\firebase-service-account.json'
```

Then run one script from this directory:

```powershell
.\run-local.ps1
```

The service binds to `127.0.0.1:8080`. For an Android phone connected by USB, open a second PowerShell window and run:

```powershell
adb reverse tcp:8080 tcp:8080
```

The Android debug build uses `http://127.0.0.1:8080/api`. This HTTP setting is only for the local USB debug path. Do not use it in a release build. The server does not accept requests from other computers or outside networks.

## Flutter request

Use the signed-in user's Firebase ID token for every route. Send uploads as `multipart/form-data` with field name `file`. Do not report an upload as successful until the API returns a ready file id and metadata. Store the returned `fileId`, not the disk path.

## Development status

This is the first backend slice. It does not create a Firebase project or service-account key. It also does not change the Flutter project; the current Flutter `lib` folder has no application source files yet. Build and integration need a Firebase project, Firestore data, and the user's test account.
