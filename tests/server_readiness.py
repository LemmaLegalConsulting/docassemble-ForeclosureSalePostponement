"""Reject an unusable developer credential before ALKiln starts polling it."""
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen


def verify_developer_api(server_url, api_key, timeout=10):
    request = Request(server_url.rstrip('/') + '/api/user', headers={'X-API-Key': api_key})
    try:
        with urlopen(request, timeout=timeout) as response:
            if response.status != 200:
                raise RuntimeError(f'Docassemble developer API returned HTTP {response.status}')
    except HTTPError as error:
        status = error.code
        error.close()
        raise RuntimeError(
            f'Docassemble developer API check failed (HTTP {status}); '
            'verify the test server credential before starting browser scenarios'
        ) from None
    except (URLError, TimeoutError) as error:
        raise RuntimeError('Docassemble developer API did not respond before browser setup') from error
