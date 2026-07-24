import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";

/**
 * 全局 CORS 中间件
 * 为所有 /api/* 路由添加跨域响应头，解决外网/局域网访问时浏览器拦截问题。
 * 适配任意部署环境（dev / production），无需硬编码 IP。
 */
export function middleware(request: NextRequest) {
  // 仅处理 API 路由
  if (!request.nextUrl.pathname.startsWith("/api/")) {
    return NextResponse.next();
  }

  // 处理 OPTIONS 预检请求
  if (request.method === "OPTIONS") {
    return new NextResponse(null, {
      status: 204,
      headers: {
        "Access-Control-Allow-Origin": "*",
        "Access-Control-Allow-Methods": "GET, POST, PUT, DELETE, OPTIONS",
        "Access-Control-Allow-Headers": "Content-Type, Authorization",
        "Access-Control-Max-Age": "86400",
      },
    });
  }

  // 正常请求：添加 CORS 头后放行
  const response = NextResponse.next();
  response.headers.set("Access-Control-Allow-Origin", "*");
  response.headers.set(
    "Access-Control-Allow-Methods",
    "GET, POST, PUT, DELETE, OPTIONS"
  );
  response.headers.set(
    "Access-Control-Allow-Headers",
    "Content-Type, Authorization"
  );

  return response;
}

export const config = {
  matcher: ["/api/:path*"],
};
