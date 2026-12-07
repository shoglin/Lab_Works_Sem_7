/* Copyright 2004-2025 The MathWorks, Inc. */

#ifndef pmit_published_begin_h
#define pmit_published_begin_h

#ifdef __cplusplus
extern "C" {
#endif

enum PmitConstrainType
{
    PMIT_CON_UNKNOWN = -1,
    PMIT_CON_COINCIDENT = 0,
    PMIT_CON_CONCENTRIC,
    PMIT_CON_PERPEND,
    PMIT_CON_PARALLEL,
    PMIT_CON_TANGENT,
    PMIT_CON_DISTANCE,
    PMIT_CON_ANGLE,
    PMIT_CON_FULL,
    PMIT_CON_LAST
};

enum PmitGeomType
{
    PMIT_GEO_UNKNOWN = -1,
    PMIT_GEO_POINT = 0,
    PMIT_GEO_LINE,
    PMIT_GEO_PLANE,
    PMIT_GEO_CYL ,
    PMIT_GEO_CONE,
    PMIT_GEO_CIRCLE,
    PMIT_GEO_LAST
};

#ifdef __cplusplus
}
#endif

#endif
