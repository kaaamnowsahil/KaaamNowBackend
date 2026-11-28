"""Business / Work: post and manage shifts, applicants, roster; live search on ``live_router``."""

from __future__ import annotations

from typing import Literal
from uuid import UUID

from fastapi import APIRouter, Query, status

from app.constants.application.application_common import (
    DESC_ENTITY_FILTER,
    SWAGGER_ROLE_BUSINESS,
    swagger_summary,
)
from app.constants.shifts.shift_route_strings import (
    BUSINESS_ROUTE_PREFIX,
    OPENAPI_TAG_BUSINESS_LIVE,
    OPENAPI_TAG_BUSINESS_SHIFTS,
    PATH_APPLICATION_REJECT,
    PATH_APPLICATION_SELECT,
    PATH_BUSINESS_APPLICATIONS,
    PATH_BUSINESS_ASSIGNMENT_CANCEL,
    PATH_BUSINESS_ASSIGNMENT_CANCEL_PREVIEW,
    PATH_DASHBOARD,
    PATH_POSTING_GATE,
    PATH_SHIFT,
    PATH_SHIFT_APPLICATIONS,
    PATH_SHIFT_CANCEL,
    PATH_SHIFT_CANCEL_PREVIEW,
    PATH_SHIFT_CONVERT,
    PATH_SHIFT_ESTIMATE,
    PATH_SHIFT_LIVE_SEARCH,
    PATH_SHIFT_PUBLISH,
    PATH_SHIFT_RETRY_LIVE,
    PATH_SHIFT_ROSTER,
    PATH_SHIFTS,
    PATH_SHIFTS_BULK,
    PATH_SHIFTS_BULK_PUBLISH,
)
from app.dependencies import RequireShiftsRead, RequireShiftsWrite
from app.schemas.shifts.application_schemas import (
    ApplicantList,
    ApplicationResponse,
    BusinessApplicantPage,
)
from app.schemas.shifts.assignment_schemas import (
    AssignmentCancelRequest,
    AssignmentCancelResponse,
    Roster,
)
from app.schemas.shifts.shift_schemas import (
    CancellationQuote,
    ConvertToScheduledRequest,
    DashboardResponse,
    LiveSearchStatus,
    ShiftBulkCreate,
    ShiftBulkPublish,
    ShiftBulkResponse,
    ShiftCancelPreview,
    ShiftCancelRequest,
    ShiftCostEstimate,
    ShiftCreate,
    ShiftEstimateRequest,
    ShiftGroupKey,
    ShiftPage,
    ShiftPatch,
    ShiftResponse,
    ShiftStatus,
    ShiftType,
)
from app.schemas.locality_schemas import LocalityPostingGate
from app.services.locality.locality_posting_service import gate_for_business
from app.services.shifts import application_service, assignment_service, shift_service
from app.services.shifts.assignment_service import PARTY_BUSINESS

router = APIRouter(prefix=BUSINESS_ROUTE_PREFIX, tags=[OPENAPI_TAG_BUSINESS_SHIFTS])
live_router = APIRouter(prefix=BUSINESS_ROUTE_PREFIX, tags=[OPENAPI_TAG_BUSINESS_LIVE])


@router.get(
    PATH_POSTING_GATE,
    response_model=LocalityPostingGate,
    summary=swagger_summary(
        "Whether this locality has enough registered workers to post", SWAGGER_ROLE_BUSINESS
    ),
)
async def posting_gate(
    user: RequireShiftsRead,
    latitude: float | None = Query(default=None, ge=-90, le=90),
    longitude: float | None = Query(default=None, ge=-180, le=180),
    business_profile_id: UUID | None = Query(default=None, description=DESC_ENTITY_FILTER),
) -> LocalityPostingGate:
    return await gate_for_business(
        user,
        latitude=latitude,
        longitude=longitude,
        business_profile_id=business_profile_id,
    )


@router.get(
    PATH_DASHBOARD,
    response_model=DashboardResponse,
    summary=swagger_summary(
        "Business / Work home: Completed, Coming up, In progress, Expired", SWAGGER_ROLE_BUSINESS
    ),
)
async def dashboard(
    user: RequireShiftsRead,
    tab: Literal["live", "scheduled"] = Query(
        default="live",
        description=(
            "scheduled: only the next two open/filled scheduled shifts starting after now. "
            "Use GET /business/shifts for the full list."
        ),
    ),
    business_profile_id: UUID | None = Query(default=None, description=DESC_ENTITY_FILTER),
) -> DashboardResponse:
    return await shift_service.dashboard(user, tab, business_profile_id)


@router.post(
    PATH_SHIFT_ESTIMATE,
    response_model=ShiftCostEstimate,
    summary=swagger_summary("Estimate shift cost", SWAGGER_ROLE_BUSINESS),
)
async def estimate(body: ShiftEstimateRequest, user: RequireShiftsRead) -> ShiftCostEstimate:
    return await shift_service.estimate(user, body)


@router.post(
    PATH_SHIFTS,
    response_model=ShiftResponse,
    status_code=status.HTTP_201_CREATED,
    summary=swagger_summary("Create shift (optionally publish)", SWAGGER_ROLE_BUSINESS),
)
async def create_shift(body: ShiftCreate, user: RequireShiftsWrite) -> ShiftResponse:
    return await shift_service.create_shift(user, body)


@router.post(
    PATH_SHIFTS_BULK,
    response_model=ShiftBulkResponse,
    status_code=status.HTTP_201_CREATED,
    summary=swagger_summary(
        "Create scheduled shifts for several dates (all or none)", SWAGGER_ROLE_BUSINESS
    ),
)
async def create_shifts_bulk(body: ShiftBulkCreate, user: RequireShiftsWrite) -> ShiftBulkResponse:
    return await shift_service.create_shifts_bulk(user, body)


@router.post(
    PATH_SHIFTS_BULK_PUBLISH,
    response_model=ShiftBulkResponse,
    summary=swagger_summary("Publish saved drafts by id (all or none)", SWAGGER_ROLE_BUSINESS),
)
async def publish_shifts_bulk(
    body: ShiftBulkPublish, user: RequireShiftsWrite
) -> ShiftBulkResponse:
    return await shift_service.publish_shifts_bulk(user, body)


@router.get(
    PATH_SHIFTS,
    response_model=ShiftPage,
    summary=swagger_summary("List my shifts (grouped)", SWAGGER_ROLE_BUSINESS),
)
async def list_shifts(
    user: RequireShiftsRead,
    shift_type: ShiftType | None = None,
    status_in: list[ShiftStatus] | None = Query(default=None, alias="status"),
    group: ShiftGroupKey | None = Query(
        default=None,
        description="Only this section. upcoming/in_progress/draft sort soonest first.",
    ),
    limit: int | None = Query(default=None, ge=1),
    offset: int = Query(default=0, ge=0),
    business_profile_id: UUID | None = Query(default=None, description=DESC_ENTITY_FILTER),
) -> ShiftPage:
    return await shift_service.list_shifts(
        user,
        shift_type=shift_type,
        statuses=status_in,
        limit=limit,
        offset=offset,
        business_profile_id=business_profile_id,
        group=group,
    )


@router.get(
    PATH_SHIFT,
    response_model=ShiftResponse,
    summary=swagger_summary("Get shift", SWAGGER_ROLE_BUSINESS),
)
async def get_shift(shift_id: UUID, user: RequireShiftsRead) -> ShiftResponse:
    return await shift_service.get_shift(user, shift_id)


@router.patch(
    PATH_SHIFT,
    response_model=ShiftResponse,
    summary=swagger_summary("Edit draft shift", SWAGGER_ROLE_BUSINESS),
)
async def update_shift(shift_id: UUID, body: ShiftPatch, user: RequireShiftsWrite) -> ShiftResponse:
    return await shift_service.update_draft(user, shift_id, body)


@router.post(
    PATH_SHIFT_PUBLISH,
    response_model=ShiftResponse,
    summary=swagger_summary("Publish shift", SWAGGER_ROLE_BUSINESS),
)
async def publish(shift_id: UUID, user: RequireShiftsWrite) -> ShiftResponse:
    return await shift_service.publish(user, shift_id)


@router.get(
    PATH_SHIFT_CANCEL_PREVIEW,
    response_model=ShiftCancelPreview,
    summary=swagger_summary("Cancellation fee preview for a shift", SWAGGER_ROLE_BUSINESS),
)
async def cancel_preview(shift_id: UUID, user: RequireShiftsRead) -> ShiftCancelPreview:
    return await shift_service.cancel_preview(user, shift_id)


@router.post(
    PATH_SHIFT_CANCEL,
    response_model=ShiftResponse,
    summary=swagger_summary("Cancel shift", SWAGGER_ROLE_BUSINESS),
)
async def cancel(
    shift_id: UUID, body: ShiftCancelRequest, user: RequireShiftsWrite
) -> ShiftResponse:
    return await shift_service.cancel(user, shift_id, body)


@live_router.post(
    PATH_SHIFT_CONVERT,
    response_model=ShiftResponse,
    summary=swagger_summary("Convert live search to scheduled", SWAGGER_ROLE_BUSINESS),
)
async def convert(
    shift_id: UUID, body: ConvertToScheduledRequest, user: RequireShiftsWrite
) -> ShiftResponse:
    return await shift_service.convert_to_scheduled(user, shift_id, body)


@live_router.post(
    PATH_SHIFT_RETRY_LIVE,
    response_model=ShiftResponse,
    summary=swagger_summary("Retry expired live search", SWAGGER_ROLE_BUSINESS),
)
async def retry_live(shift_id: UUID, user: RequireShiftsWrite) -> ShiftResponse:
    return await shift_service.retry_live(user, shift_id)


@live_router.get(
    PATH_SHIFT_LIVE_SEARCH,
    response_model=LiveSearchStatus,
    summary=swagger_summary("Live search progress", SWAGGER_ROLE_BUSINESS),
)
async def live_search(shift_id: UUID, user: RequireShiftsRead) -> LiveSearchStatus:
    return await shift_service.live_search_status(user, shift_id)


@router.get(
    PATH_SHIFT_ROSTER,
    response_model=Roster,
    summary=swagger_summary("Confirmed roster", SWAGGER_ROLE_BUSINESS),
)
async def roster(shift_id: UUID, user: RequireShiftsRead) -> Roster:
    return await assignment_service.roster(user, shift_id)


@router.get(
    PATH_SHIFT_APPLICATIONS,
    response_model=ApplicantList,
    summary=swagger_summary("Review applicants", SWAGGER_ROLE_BUSINESS),
)
async def applicants(
    shift_id: UUID,
    user: RequireShiftsRead,
    status_in: list[
        Literal["applied", "selected", "confirmed", "declined", "rejected", "withdrawn", "expired"]
    ]
    | None = Query(default=None, alias="status"),
) -> ApplicantList:
    return await application_service.list_applicants(user, shift_id, status_in)


@router.get(
    PATH_BUSINESS_APPLICATIONS,
    response_model=BusinessApplicantPage,
    summary=swagger_summary("Applicants across all my shifts", SWAGGER_ROLE_BUSINESS),
)
async def all_applicants(
    user: RequireShiftsRead,
    status: Literal["applied", "selected", "confirmed", "rejected", "withdrawn"] = Query(
        default="applied",
        description=(
            "`rejected` also covers declined, withdrawn and expired applications; "
            "`withdrawn` is only workers who withdrew or declined."
        ),
    ),
    business_profile_id: UUID | None = Query(default=None, description=DESC_ENTITY_FILTER),
    limit: int | None = Query(default=None, ge=1),
    offset: int = Query(default=0, ge=0),
) -> BusinessApplicantPage:
    return await application_service.list_business_applicants(
        user, status, business_profile_id, limit, offset
    )


@router.post(
    PATH_APPLICATION_SELECT,
    response_model=ApplicationResponse,
    summary=swagger_summary("Select applicant", SWAGGER_ROLE_BUSINESS),
)
async def select(application_id: UUID, user: RequireShiftsWrite) -> ApplicationResponse:
    return await application_service.select(user, application_id)


@router.post(
    PATH_APPLICATION_REJECT,
    response_model=ApplicationResponse,
    summary=swagger_summary("Reject applicant", SWAGGER_ROLE_BUSINESS),
)
async def reject(application_id: UUID, user: RequireShiftsWrite) -> ApplicationResponse:
    return await application_service.reject(user, application_id)


@router.get(
    PATH_BUSINESS_ASSIGNMENT_CANCEL_PREVIEW,
    response_model=CancellationQuote,
    summary=swagger_summary("Fee preview for removing a booked worker", SWAGGER_ROLE_BUSINESS),
)
async def cancel_assignment_preview(
    assignment_id: UUID, user: RequireShiftsRead
) -> CancellationQuote:
    return await assignment_service.cancel_preview(user, assignment_id, as_party=PARTY_BUSINESS)


@router.post(
    PATH_BUSINESS_ASSIGNMENT_CANCEL,
    response_model=AssignmentCancelResponse,
    summary=swagger_summary("Remove booked worker", SWAGGER_ROLE_BUSINESS),
)
async def cancel_assignment(
    assignment_id: UUID, body: AssignmentCancelRequest, user: RequireShiftsWrite
) -> AssignmentCancelResponse:
    return await assignment_service.cancel(user, assignment_id, body, as_party=PARTY_BUSINESS)
