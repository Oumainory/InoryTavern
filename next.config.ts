import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // 关闭 Next.js 16 dev 模式右下角的英文 Dev Tools 弹窗
  devIndicators: false,
  // 允许任意 origin（手机、局域网、外网、服务器）访问 dev server，
  // 避免客户端开发资源被 Next 16 默认的跨源保护拦截，
  // 否则会出现"页面能渲染，但点击/状态完全不响应"的假象。
  // 注意：仅 dev 模式生效；生产 build 不会启用此规则。
  allowedDevOrigins: ["*"],
};

export default nextConfig;
