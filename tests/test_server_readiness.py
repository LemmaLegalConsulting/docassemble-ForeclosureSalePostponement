from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import threading
import unittest

from server_readiness import verify_developer_api


class DeveloperApiReadiness(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.release_slow_request = threading.Event()

        class Handler(BaseHTTPRequestHandler):
            def do_GET(self):
                if self.path.startswith('/slow/'):
                    cls.release_slow_request.wait(5)
                    return
                self.send_response(200 if self.headers.get('X-API-Key') == 'synthetic-valid-key' else 403)
                self.end_headers()

            def log_message(self, *args):
                pass

        cls.server = ThreadingHTTPServer(('127.0.0.1', 0), Handler)
        cls.thread = threading.Thread(target=cls.server.serve_forever, daemon=True)
        cls.thread.start()
        cls.url = f'http://127.0.0.1:{cls.server.server_port}'

    @classmethod
    def tearDownClass(cls):
        cls.release_slow_request.set()
        cls.server.shutdown()
        cls.thread.join(2)
        cls.server.server_close()

    def test_authenticated_server_is_accepted(self):
        verify_developer_api(self.url, 'synthetic-valid-key')

    def test_rejected_credential_fails_without_exposing_it(self):
        with self.assertRaisesRegex(RuntimeError, 'HTTP 403') as error:
            verify_developer_api(self.url, 'synthetic-rejected-key')
        self.assertNotIn('synthetic-rejected-key', str(error.exception))

    def test_unresponsive_api_fails_within_the_configured_timeout(self):
        with self.assertRaisesRegex(RuntimeError, 'did not respond'):
            verify_developer_api(self.url + '/slow', 'synthetic-valid-key', timeout=0.05)


if __name__ == '__main__':
    unittest.main()
