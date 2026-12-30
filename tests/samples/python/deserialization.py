import json
import pickle
import yaml


def bad_pickle(payload):
    # ruleid: python-insecure-deserialization-pickle
    return pickle.loads(payload)


def bad_yaml(raw):
    # ruleid: python-insecure-deserialization-pickle
    return yaml.load(raw, Loader=yaml.Loader)


def good_json(payload):
    # ok: python-insecure-deserialization-pickle
    return json.loads(payload)


def good_yaml(raw):
    # ok: python-insecure-deserialization-pickle
    return yaml.safe_load(raw)
