// MAC5013 load test: simulated researchers using the country query page.
// The SAME file is used before and after the revision.
import http from 'k6/http';
import { check, sleep } from 'k6';
import { Rate } from 'k6/metrics';

const badPages = new Rate('bad_pages');

export const options = {
  vus: Number(__ENV.USERS || 60),          // N = 40 + 10 x 2 = 60
  duration: __ENV.DURATION || '10m',
  summaryTrendStats: ['avg', 'min', 'med', 'p(90)', 'p(95)', 'p(99)', 'max'],
  thresholds: {
    http_req_duration: ['p(95)<800'],      // P1: 95% within 800 ms
    bad_pages: ['rate<0.01'],              // P1: fewer than 1% errors
  },
};

// Q3 (Life Expectancy) is left out: the supplied PHP page reads its login
// from an unset session, so it cannot reach the database.
const QUERIES = ['Q1', 'Q2', 'Q4', 'Q5'];

export default function () {
  const query = QUERIES[__ITER % QUERIES.length];
  const res = http.post(`${__ENV.SITE}/query2.php`, { selection: query });

  // A page can return 200 and still hold a database error, so check for data.
  const ok = check(res, {
    'status is 200': (r) => r.status === 200,
    'page contains country data': (r) =>
      typeof r.body === 'string' && r.body.includes('Zimbabwe'),
  });
  badPages.add(!ok);

  sleep(1);                                // each user pauses 1 s between queries
}
