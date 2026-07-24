import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // 关闭 Next.js 16 dev 模式右下角的英文 Dev Tools 弹窗
  devIndicators: false,
  // 解决 Next 16 dev 模式跨源保护拦截 HMR 客户端脚本：
  // 当外网/局域网 IP 访问时，HTML 引用的 dev chunks 会 403，
  // 导致 React 不水合、useEffect 不跑，表现为"页面能看见但交互失效"。
  // 仅 dev 模式生效，next build + next start 不会有这层保护。
  allowedDevOrigins: ["*"],
};

export default nextConfig;
