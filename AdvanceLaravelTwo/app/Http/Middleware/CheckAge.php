<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CheckAge
{
    /**
     * Handle an incoming request.
     *
     * @param  Closure(Request): (Response)  $next
     */
    public function handle(Request $request, Closure $next, $minAge): Response
    {
        $age = 14;

        if($age<13){
            return response('You are not allowed to use this app.',403);
        }

        return $next($request);
    }
}
