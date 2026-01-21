<?php

namespace Modules\RestAPI\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AccountBaseController;

class ApiDocumentationController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'API Documentation';
    }

    public function index()
    {
        $this->pageTitle = 'API Documentation';
        
        // Get all API routes
        $apiRoutes = $this->getApiRoutes();
        
        // Group routes by resource
        $groupedRoutes = $this->groupRoutesByResource($apiRoutes);
        
        // Get API base URL
        $apiBaseUrl = config('app.url') . '/api/v1';
        
        // Get category icons
        $categoryIcons = $this->getCategoryIcons();
        
        return view('restapi::documentation.index', array_merge($this->data, [
            'groupedRoutes' => $groupedRoutes,
            'apiBaseUrl' => $apiBaseUrl,
            'pageTitle' => $this->pageTitle,
            'categoryIcons' => $categoryIcons
        ]));
    }

    /**
     * Get category icons mapping
     */
    private function getCategoryIcons()
    {
        return [
            'Authentication' => 'key',
            'App' => 'mobile-alt',
            'Dashboard' => 'tachometer-alt',
            'Projects' => 'project-diagram',
            'Tasks' => 'tasks',
            'Leads' => 'user-plus',
            'Clients' => 'users',
            'Employees' => 'user-tie',
            'Attendance' => 'clock',
            'Leaves' => 'calendar-times',
            'Invoices' => 'file-invoice-dollar',
            'Estimates' => 'file-invoice',
            'Tickets' => 'ticket-alt',
            'Events' => 'calendar-alt',
            'Notices' => 'bullhorn',
            'Holidays' => 'umbrella-beach',
            'Contracts' => 'file-contract',
            'Products' => 'box',
            'Expenses' => 'receipt',
            'Time Logs' => 'stopwatch',
            'Chat' => 'comments',
            'Files' => 'folder',
            'Recruit' => 'briefcase',
            'Orders' => 'shopping-cart',
            'Knowledge Base' => 'book',
            'Zoom' => 'video',
            'Purchase' => 'shopping-bag',
            'Other' => 'ellipsis-h'
        ];
    }

    /**
     * Get all API routes
     */
    private function getApiRoutes()
    {
        $routes = [];
        $allRoutes = Route::getRoutes();

        foreach ($allRoutes as $route) {
            $uri = $route->uri();
            
            // Only include API routes
            if (strpos($uri, 'api/v1') === 0) {
                $methods = $route->methods();
                $name = $route->getName();
                $action = $route->getActionName();
                
                // Extract controller and method
                $controllerAction = explode('@', $action);
                $controller = isset($controllerAction[0]) ? class_basename($controllerAction[0]) : 'Closure';
                $method = isset($controllerAction[1]) ? $controllerAction[1] : 'invoke';
                
                // Get middleware
                $middleware = $route->middleware();
                $requiresAuth = in_array('auth:sanctum', $middleware);
                
                $routes[] = [
                    'uri' => $uri,
                    'methods' => array_filter($methods, function($m) {
                        return $m !== 'HEAD';
                    }),
                    'uniqueId' => md5($uri . array_values(array_filter($methods, function($m) { return $m !== 'HEAD'; }))[0]),
                    'name' => $name,
                    'controller' => $controller,
                    'method' => $method,
                    'requiresAuth' => $requiresAuth,
                    'description' => $this->getRouteDescription($name, $controller, $method),
                    'parameters' => $this->getRouteParameters($uri, $controller, $method),
                    'requestBody' => $this->getRequestBodyExample($controller, $method),
                    'responseExample' => $this->getResponseExample($controller, $method),
                    'codeSnippets' => $this->getCodeSnippets($uri, array_values(array_filter($methods, function($m) { return $m !== 'HEAD'; }))[0], $requiresAuth, $this->getRequestBodyExample($controller, $method))
                ];
            }
        }

        return $routes;
    }

    /**
     * Group routes by resource
     */
    private function groupRoutesByResource($routes)
    {
        $grouped = [
            'Authentication' => [],
            'App' => [],
            'Dashboard' => [],
            'Projects' => [],
            'Tasks' => [],
            'Leads' => [],
            'Clients' => [],
            'Employees' => [],
            'Attendance' => [],
            'Leaves' => [],
            'Invoices' => [],
            'Estimates' => [],
            'Tickets' => [],
            'Events' => [],
            'Notices' => [],
            'Holidays' => [],
            'Contracts' => [],
            'Products' => [],
            'Expenses' => [],
            'Time Logs' => [],
            'Chat' => [],
            'Files' => [],
            'Recruit' => [],
            'Orders' => [],
            'Knowledge Base' => [],
            'Zoom' => [],
            'Purchase' => [],
            'Other' => []
        ];

        foreach ($routes as $route) {
            $uri = $route['uri'];
            $controller = $route['controller'];
            
            // Categorize based on URI or controller
            if (strpos($uri, 'auth') !== false || strpos($controller, 'Auth') !== false) {
                $grouped['Authentication'][] = $route;
            } elseif (strpos($uri, 'app') !== false || strpos($controller, 'App') !== false) {
                $grouped['App'][] = $route;
            } elseif (strpos($uri, 'dashboard') !== false) {
                $grouped['Dashboard'][] = $route;
            } elseif (strpos($uri, 'project') !== false) {
                $grouped['Projects'][] = $route;
            } elseif (strpos($uri, 'task') !== false) {
                $grouped['Tasks'][] = $route;
            } elseif (strpos($uri, 'lead') !== false) {
                $grouped['Leads'][] = $route;
            } elseif (strpos($uri, 'client') !== false) {
                $grouped['Clients'][] = $route;
            } elseif (strpos($uri, 'employee') !== false) {
                $grouped['Employees'][] = $route;
            } elseif (strpos($uri, 'attendance') !== false) {
                $grouped['Attendance'][] = $route;
            } elseif (strpos($uri, 'leave') !== false) {
                $grouped['Leaves'][] = $route;
            } elseif (strpos($uri, 'invoice') !== false) {
                $grouped['Invoices'][] = $route;
            } elseif (strpos($uri, 'estimate') !== false) {
                $grouped['Estimates'][] = $route;
            } elseif (strpos($uri, 'ticket') !== false) {
                $grouped['Tickets'][] = $route;
            } elseif (strpos($uri, 'event') !== false || strpos($uri, 'calendar') !== false) {
                $grouped['Events'][] = $route;
            } elseif (strpos($uri, 'notice') !== false) {
                $grouped['Notices'][] = $route;
            } elseif (strpos($uri, 'holiday') !== false) {
                $grouped['Holidays'][] = $route;
            } elseif (strpos($uri, 'contract') !== false) {
                $grouped['Contracts'][] = $route;
            } elseif (strpos($uri, 'product') !== false) {
                $grouped['Products'][] = $route;
            } elseif (strpos($uri, 'expense') !== false) {
                $grouped['Expenses'][] = $route;
            } elseif (strpos($uri, 'timelog') !== false) {
                $grouped['Time Logs'][] = $route;
            } elseif (strpos($uri, 'userchat') !== false) {
                $grouped['Chat'][] = $route;
            } elseif (strpos($uri, 'file') !== false) {
                $grouped['Files'][] = $route;
            } elseif (strpos($uri, 'recruit') !== false) {
                $grouped['Recruit'][] = $route;
            } elseif (strpos($uri, 'knowledge-base') !== false) {
                $grouped['Knowledge Base'][] = $route;
            } elseif (strpos($uri, 'zoom') !== false) {
                $grouped['Zoom'][] = $route;
            } elseif (strpos($uri, 'purchase') !== false) {
                $grouped['Purchase'][] = $route;
            } elseif (strpos($uri, 'order') !== false) {
                $grouped['Orders'][] = $route;
            } else {
                $grouped['Other'][] = $route;
            }
        }

        // Remove empty groups
        return array_filter($grouped, function($group) {
            return !empty($group);
        });
    }

    /**
     * Get route description
     */
    private function getRouteDescription($name, $controller, $method)
    {
        $descriptions = [
            // Auth
            'api.auth.login' => 'Authenticate user and get access token',
            'api.auth.logout' => 'Invalidate current access token',
            'api.auth.refresh' => 'Refresh access token',
            'api.auth.me' => 'Get authenticated user details',
            'api.auth.forgotPassword' => 'Send password reset email',
            'api.auth.resetPassword' => 'Reset user password',
            
            // App
            'api.app' => 'Get application details and configuration',
            
            // Dashboard
            'api.dashboard' => 'Get dashboard statistics',
            'api.dashboard.me' => 'Get personal dashboard data',
            
            // Projects
            'project.index' => 'Get list of all projects',
            'project.store' => 'Create a new project',
            'project.show' => 'Get project details',
            'project.update' => 'Update project',
            'project.destroy' => 'Delete project',
            'project.me' => 'Get my projects',
            'project.member' => 'Add project member',
            'project.member.delete' => 'Remove project member',
            
            // Tasks
            'task.index' => 'Get list of all tasks',
            'task.store' => 'Create a new task',
            'task.show' => 'Get task details',
            'task.update' => 'Update task',
            'task.destroy' => 'Delete task',
            'task.me' => 'Get my tasks',
            'task.remind' => 'Send task reminder',
            
            // Attendance
            'attendance.today' => 'Get today\'s attendance',
            'attendance.clockIn' => 'Clock in attendance',
            'attendance.clockOut' => 'Clock out attendance',
            'attendance.index' => 'Get attendance records',
            
            // Default
            'default' => 'API endpoint'
        ];

        return $descriptions[$name] ?? $descriptions['default'];
    }

    /**
     * Get route parameters
     */
    private function getRouteParameters($uri, $controller, $method)
    {
        preg_match_all('/{([^}]+)}/', $uri, $matches);
        
        $parameters = [];
        if (!empty($matches[1])) {
            foreach ($matches[1] as $param) {
                $parameters[] = [
                    'name' => $param,
                    'type' => 'integer',
                    'required' => true,
                    'description' => ucfirst(str_replace('_', ' ', $param)) . ' ID'
                ];
            }
        }
        
        return $parameters;
    }

    /**
     * Get request body example
     */
    private function getRequestBodyExample($controller, $method)
    {
        $examples = [
            'AuthController@login' => [
                'email' => 'user@example.com',
                'password' => 'password123'
            ],
            'AuthController@forgotPassword' => [
                'email' => 'user@example.com'
            ],
            'AuthController@resetPassword' => [
                'email' => 'user@example.com',
                'password' => 'newpassword123',
                'password_confirmation' => 'newpassword123',
                'token' => 'reset_token_here'
            ],
            'ProjectController@store' => [
                'project_name' => 'New Project',
                'start_date' => '2026-01-15',
                'deadline' => '2026-12-31',
                'client_id' => 1,
                'project_summary' => 'Project description'
            ],
            'TaskController@store' => [
                'heading' => 'Task title',
                'description' => 'Task description',
                'project_id' => 1,
                'due_date' => '2026-01-20',
                'priority' => 'high'
            ],
            'AttendanceController@clockIn' => [
                'latitude' => '40.7128',
                'longitude' => '-74.0060',
                'working_from' => 'office'
            ]
        ];

        $key = $controller . '@' . $method;
        return $examples[$key] ?? null;
    }

    /**
     * Get response example
     */
    private function getResponseExample($controller, $method)
    {
        $examples = [
            'AuthController@login' => [
                'status' => 'success',
                'message' => 'Logged in successfully',
                'data' => [
                    'token' => 'eyJ0eXAiOiJKV1QiLCJhbGc...',
                    'user' => [
                        'id' => 1,
                        'name' => 'John Doe',
                        'email' => 'user@example.com'
                    ],
                    'expires' => '2027-01-14T12:00:00+00:00',
                    'expires_in' => 525600
                ]
            ],
            'default' => [
                'status' => 'success',
                'message' => 'Operation completed successfully',
                'data' => []
            ]
        ];

        $key = $controller . '@' . $method;
        return $examples[$key] ?? $examples['default'];
    }

    /**
     * Test API endpoint
     */
    public function testEndpoint(Request $request)
    {
        $url = $request->input('url');
        $method = $request->input('method');
        $headers = $request->input('headers', []);
        $body = $request->input('body', []);

        try {
            $client = new \GuzzleHttp\Client();
            
            $options = [
                'headers' => $headers,
                'http_errors' => false
            ];

            if (!empty($body)) {
                $options['json'] = $body;
            }

            $response = $client->request($method, $url, $options);

            return response()->json([
                'status' => 'success',
                'statusCode' => $response->getStatusCode(),
                'headers' => $response->getHeaders(),
                'body' => json_decode($response->getBody(), true)
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => $e->getMessage()
            ], 500);
        }
    }


    /**
     * Generate code snippets for different languages
     */
    private function getCodeSnippets($uri, $method, $requiresAuth, $body)
    {
        $url = config('app.url') . '/' . $uri;
        $snippets = [];

        // cURL
        $curl = "curl -X " . $method . " \"" . $url . "\" \\\n";
        $curl .= "  -H \"Accept: application/json\" \\\n";
        $curl .= "  -H \"Content-Type: application/json\"";
        
        if ($requiresAuth) {
            $curl .= " \\\n  -H \"Authorization: Bearer {token}\"";
        }

        if ($body && in_array($method, ['POST', 'PUT', 'PATCH'])) {
            $curl .= " \\\n  -d '" . json_encode($body, JSON_PRETTY_PRINT) . "'";
        }
        $snippets['curl'] = $curl;

        // JavaScript (Fetch)
        $js = "const url = \"" . $url . "\";\n";
        $js .= "const options = {\n";
        $js .= "  method: \"" . $method . "\",\n";
        $js .= "  headers: {\n";
        $js .= "    \"Accept\": \"application/json\",\n";
        $js .= "    \"Content-Type\": \"application/json\"";
        if ($requiresAuth) {
            $js .= ",\n    \"Authorization\": \"Bearer {token}\"";
        }
        $js .= "\n  }";
        
        if ($body && in_array($method, ['POST', 'PUT', 'PATCH'])) {
            $js .= ",\n  body: JSON.stringify(" . json_encode($body, JSON_PRETTY_PRINT) . ")";
        }
        $js .= "\n};\n\n";
        $js .= "fetch(url, options)\n";
        $js .= "  .then(response => response.json())\n";
        $js .= "  .then(data => console.log(data));";
        $snippets['javascript'] = $js;

        // PHP (Guzzle)
        $php = "\$client = new \GuzzleHttp\Client();\n";
        $php .= "\$response = \$client->" . strtolower($method) . "(\"" . $url . "\", [\n";
        $php .= "  'headers' => [\n";
        $php .= "    'Accept' => 'application/json',\n";
        $php .= "    'Content-Type' => 'application/json'";
        if ($requiresAuth) {
            $php .= ",\n    'Authorization' => 'Bearer {token}'";
        }
        $php .= "\n  ]";
        
        if ($body && in_array($method, ['POST', 'PUT', 'PATCH'])) {
            $php .= ",\n  'json' => " . str_replace("    ", "    ", var_export($body, true));
        }
        $php .= "\n]);\n\n";
        $php .= "echo \$response->getBody();";
        $snippets['php'] = $php;

        // Python (Requests)
        $py = "import requests\nimport json\n\n";
        $py .= "url = \"" . $url . "\"\n\n";
        $py .= "headers = {\n";
        $py .= "  \"Accept\": \"application/json\",\n";
        $py .= "  \"Content-Type\": \"application/json\"";
        if ($requiresAuth) {
            $py .= ",\n  \"Authorization\": \"Bearer {token}\"";
        }
        $py .= "\n}\n\n";
        
        if ($body && in_array($method, ['POST', 'PUT', 'PATCH'])) {
            $py .= "payload = r\"\"\"\n" . json_encode($body, JSON_PRETTY_PRINT) . "\n\"\"\"\n\n";
            $py .= "response = requests.request(\"" . $method . "\", url, headers=headers, data=payload)";
        } else {
            $py .= "response = requests.request(\"" . $method . "\", url, headers=headers)";
        }
        $py .= "\n\nprint(response.text)";
        $snippets['python'] = $py;

        return $snippets;
    }
}
