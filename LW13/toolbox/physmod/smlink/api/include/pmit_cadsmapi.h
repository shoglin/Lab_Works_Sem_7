/* Copyright 2015-2025 The MathWorks, Inc. */

#ifndef pmit_cadsmapi_h
#define pmit_cadsmapi_h

#ifdef __cplusplus
extern "C" {
#endif

/*!
 * Error codes returned by API function calls.
 */
enum PmitError
{
    PMIT_NO_ERROR = 0,
    PMIT_GENERIC_FAIL,
    PMIT_CAD_MODEL_NOTSET,
    PMIT_XML_DOM_ERROR,
    PMIT_UNHANDLED_CONSTRAIN,
    PMIT_INVALID_CON_COMPS,
    PMIT_UNSUPPORTED_INERTIA_UNIT,
    PMIT_COULDNOT_CONNECTTO_MATLAB
};

/*!
 * Opens the documentation in the MATLAB help system.
 */
void pmit_open_help(); 

/*!
 * Opens the demo page in the MATLAB help system.
 */
void pmit_open_demo();

#ifdef __cplusplus
}
#endif

#endif
