"""Admin-only CRUD for FAQ & Help entries and Terms & Conditions."""

from __future__ import annotations

from uuid import UUID

from fastapi import APIRouter, File, Query, Response, UploadFile, status

from app.constants.application.application_common import SWAGGER_ROLE_ADMIN, swagger_summary
from app.constants.content.content_route_strings import (
    ADMIN_CONTENT_ROUTE_PREFIX,
    OPENAPI_TAG_ADMIN_CONTENT,
    PATH_BANNER_ID,
    PATH_BANNER_IMAGE,
    PATH_BANNERS,
    PATH_FAQ_ID,
    PATH_FAQS,
    PATH_TERMS,
    PATH_TERMS_AUDIENCE,
)
from app.dependencies import RequireVerificationRead, RequireVerificationWrite
from app.schemas.content.content_schemas import (
    AdminPromoBanner,
    BannerImageUpload,
    AdminFaq,
    AdminFaqCreate,
    AdminFaqUpdate,
    AdminTerms,
    AdminTermsUpsert,
    ContentAudience,
    PromoBannerWrite,
)
from app.services.content import content_admin_service

router = APIRouter(prefix=ADMIN_CONTENT_ROUTE_PREFIX, tags=[OPENAPI_TAG_ADMIN_CONTENT])


@router.get(
    PATH_FAQS,
    response_model=list[AdminFaq],
    summary=swagger_summary("List FAQs", SWAGGER_ROLE_ADMIN),
)
async def list_faqs(
    _: RequireVerificationRead,
    audience: ContentAudience | None = None,
    include_inactive: bool = Query(default=True),
) -> list[AdminFaq]:
    return await content_admin_service.list_faqs(audience, include_inactive)


@router.post(
    PATH_FAQS,
    response_model=AdminFaq,
    status_code=status.HTTP_201_CREATED,
    summary=swagger_summary("Create FAQ", SWAGGER_ROLE_ADMIN),
)
async def create_faq(body: AdminFaqCreate, _: RequireVerificationWrite) -> AdminFaq:
    return await content_admin_service.create_faq(body)


@router.patch(
    PATH_FAQ_ID,
    response_model=AdminFaq,
    summary=swagger_summary("Update FAQ", SWAGGER_ROLE_ADMIN),
)
async def update_faq(faq_id: UUID, body: AdminFaqUpdate, _: RequireVerificationWrite) -> AdminFaq:
    return await content_admin_service.update_faq(faq_id, body)


@router.delete(
    PATH_FAQ_ID,
    status_code=status.HTTP_204_NO_CONTENT,
    summary=swagger_summary("Delete FAQ", SWAGGER_ROLE_ADMIN),
)
async def delete_faq(faq_id: UUID, _: RequireVerificationWrite) -> Response:
    await content_admin_service.delete_faq(faq_id)
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.get(
    PATH_TERMS,
    response_model=list[AdminTerms],
    summary=swagger_summary("List Terms & Conditions per audience", SWAGGER_ROLE_ADMIN),
)
async def list_terms(_: RequireVerificationRead) -> list[AdminTerms]:
    return await content_admin_service.list_terms()


@router.put(
    PATH_TERMS_AUDIENCE,
    response_model=AdminTerms,
    summary=swagger_summary("Create or replace Terms & Conditions", SWAGGER_ROLE_ADMIN),
)
async def upsert_terms(
    audience: ContentAudience, body: AdminTermsUpsert, _: RequireVerificationWrite
) -> AdminTerms:
    return await content_admin_service.upsert_terms(audience, body)


@router.delete(
    PATH_TERMS_AUDIENCE,
    status_code=status.HTTP_204_NO_CONTENT,
    summary=swagger_summary("Delete Terms & Conditions", SWAGGER_ROLE_ADMIN),
)
async def delete_terms(audience: ContentAudience, _: RequireVerificationWrite) -> Response:
    await content_admin_service.delete_terms(audience)
    return Response(status_code=status.HTTP_204_NO_CONTENT)


@router.get(
    PATH_BANNERS,
    response_model=list[AdminPromoBanner],
    summary=swagger_summary("List promo banners", SWAGGER_ROLE_ADMIN),
)
async def list_banners(_: RequireVerificationRead) -> list[AdminPromoBanner]:
    return await content_admin_service.list_banners()


@router.post(
    PATH_BANNER_IMAGE,
    response_model=BannerImageUpload,
    summary=swagger_summary("Upload a promo banner image", SWAGGER_ROLE_ADMIN),
)
async def upload_banner_image(
    _: RequireVerificationWrite, file: UploadFile = File(...)
) -> BannerImageUpload:
    url = await content_admin_service.save_banner_image(file.content_type or "", await file.read())
    return BannerImageUpload(image_url=url)


@router.post(
    PATH_BANNERS,
    response_model=AdminPromoBanner,
    status_code=status.HTTP_201_CREATED,
    summary=swagger_summary("Create a promo banner", SWAGGER_ROLE_ADMIN),
)
async def create_banner(body: PromoBannerWrite, _: RequireVerificationWrite) -> AdminPromoBanner:
    return await content_admin_service.create_banner(body)


@router.put(
    PATH_BANNER_ID,
    response_model=AdminPromoBanner,
    summary=swagger_summary("Update a promo banner", SWAGGER_ROLE_ADMIN),
)
async def update_banner(
    banner_id: UUID, body: PromoBannerWrite, _: RequireVerificationWrite
) -> AdminPromoBanner:
    return await content_admin_service.update_banner(banner_id, body)


@router.delete(
    PATH_BANNER_ID,
    status_code=status.HTTP_204_NO_CONTENT,
    summary=swagger_summary("Delete a promo banner", SWAGGER_ROLE_ADMIN),
)
async def delete_banner(banner_id: UUID, _: RequireVerificationWrite) -> Response:
    await content_admin_service.delete_banner(banner_id)
    return Response(status_code=status.HTTP_204_NO_CONTENT)
