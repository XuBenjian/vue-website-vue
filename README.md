# Vue3 炫酷官网项目

一个基于 Vue3 + Vite + Element Plus 的现代化、响应式企业官网项目，具有炫酷的动画效果和优秀的用户体验。

## ✨ 特性

- 🚀 **Vue3 + TypeScript** - 使用最新的 Vue3 Composition API 和 TypeScript
- ⚡ **Vite** - 快速的构建工具和开发服务器
- 🎨 **Element Plus** - 丰富的 UI 组件库
- 📱 **响应式设计** - 完美适配各种设备尺寸
- 🎭 **炫酷动画** - 丰富的 CSS 动画和过渡效果
- 🎯 **Tab 切换** - 交互式的服务展示页面
- 🔍 **SEO 友好** - 合理的页面结构和语义化标签
- 🌈 **现代设计** - 渐变色彩和现代化视觉风格

## 🛠️ 技术栈

- **前端框架**: Vue 3.3+
- **构建工具**: Vite 4.4+
- **UI 组件库**: Element Plus 2.3+
- **图标库**: @element-plus/icons-vue
- **样式预处理器**: SCSS
- **类型检查**: TypeScript 5.0+
- **路由管理**: Vue Router 4.2+
- **动画库**: GSAP 3.12+
## 支持作者

请作者喝杯咖啡吧！(微信号：qq854662971)
## 📁 项目结构

```
vue-website-vue/
├── public/                 # 静态资源
├── src/                    # 源代码
│   ├── components/         # 公共组件
│   │   ├── Header.vue     # 头部导航组件
│   │   └── Footer.vue     # 页脚组件
│   ├── views/             # 页面组件
│   │   ├── Home.vue       # 首页
│   │   ├── About.vue      # 关于我们
│   │   ├── Services.vue   # 服务页面
│   │   ├── Portfolio.vue  # 作品集
│   │   └── Contact.vue    # 联系我们
│   ├── styles/            # 样式文件
│   │   ├── variables.scss # SCSS 变量
│   │   └── index.scss     # 主样式文件
│   ├── App.vue            # 根组件
│   └── main.ts            # 入口文件
├── index.html             # HTML 模板
├── package.json           # 项目配置
├── vite.config.ts         # Vite 配置
├── tsconfig.json          # TypeScript 配置
└── README.md              # 项目说明
```

## 🚀 快速开始

### 环境要求

- Node.js >= 16.0.0
- npm >= 8.0.0 或 yarn >= 1.22.0

### 安装依赖

```bash
npm install
# 或
yarn install
```

### 启动开发服务器

```bash
npm run dev
# 或
yarn dev
```

项目将在 `http://localhost:3000` 启动

### 构建生产版本

```bash
npm run build
# 或
yarn build
```

### 预览生产版本

```bash
npm run preview
# 或
yarn preview
```

## 📱 页面功能

### 🏠 首页 (Home)
- 炫酷的 Hero 区域，带有浮动卡片动画
- 交互式 Tab 切换展示核心服务
- 特色功能展示
- 数据统计区域，带有数字计数动画
- 行动号召区域

### ℹ️ 关于我们 (About)
- 公司介绍和故事
- 使命愿景展示
- 核心价值观
- 团队成员介绍
- 发展历程时间线

### 🔧 服务 (Services)
- 服务概览卡片
- 详细的服务介绍
- 技术栈展示
- 成功案例展示

### 🎨 作品集 (Portfolio)
- 项目分类筛选
- 项目展示卡片
- 项目详情模态框
- 统计数据展示

### 📞 联系我们 (Contact)
- 联系信息展示
- 联系表单
- 地图占位符
- 常见问题 FAQ

## 🎨 设计特色

### 色彩方案
- **主色调**: 蓝紫色渐变 (#667eea → #764ba2)
- **强调色**: 粉色 (#f093fb)
- **成功色**: 绿色 (#4ade80)
- **警告色**: 黄色 (#fbbf24)

### 动画效果
- 页面切换淡入淡出动画
- 卡片悬停效果
- 浮动装饰元素
- 数字计数动画
- 滚动触发动画

### 响应式设计
- 移动端优先设计
- 断点系统：640px, 768px, 1024px, 1280px
- 灵活的网格布局
- 触摸友好的交互

## 🔧 自定义配置

### 修改主题色彩
编辑 `src/styles/variables.scss` 文件中的颜色变量：

```scss
$primary-color: #667eea;
$secondary-color: #764ba2;
$accent-color: #f093fb;
```

### 添加新页面
1. 在 `src/views/` 目录下创建新的 Vue 组件
2. 在 `src/main.ts` 中添加路由配置
3. 在 `src/components/Header.vue` 中添加导航链接

### 修改样式
- 全局样式：`src/styles/index.scss`
- 组件样式：各组件内的 `<style>` 标签
- 变量配置：`src/styles/variables.scss`

## 📱 浏览器支持

- Chrome >= 88
- Firefox >= 85
- Safari >= 14
- Edge >= 88

## 🤝 贡献指南

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 📞 联系我们

- 项目主页: [VueTech 官网](https://vuetech.com)
- 问题反馈: [Issues](../../issues)
- 邮箱: info@vuetech.com

## 🙏 致谢

感谢以下开源项目的支持：
- [Vue.js](https://vuejs.org/)
- [Element Plus](https://element-plus.org/)
- [Vite](https://vitejs.dev/)
- [TypeScript](https://www.typescriptlang.org/)

---

⭐ 如果这个项目对您有帮助，请给我们一个星标！
