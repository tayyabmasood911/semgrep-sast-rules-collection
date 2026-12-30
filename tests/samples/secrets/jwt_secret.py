import os
import jwt


def bad_jwt(payload):
    # ruleid: jwt-hardcoded-secret-key
    return jwt.encode(payload, "hardcoded-example-secret", algorithm="HS256")


def good_jwt(payload):
    # ok: jwt-hardcoded-secret-key
    return jwt.encode(payload, os.environ["JWT_SECRET"], algorithm="HS256")
