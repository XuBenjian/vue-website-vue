<template>
  <div class="portfolio">
    <!-- 页面头部 -->
    <section class="page-header">
      <div class="container">
        <h1 class="page-title">作品集</h1>
        <p class="page-subtitle">展示我们的优秀项目和技术成果</p>
      </div>
    </section>

    <!-- 筛选器 -->
    <section class="portfolio-filter">
      <div class="container">
        <div class="filter-tabs">
          <el-tabs v-model="activeCategory" @tab-click="handleCategoryChange">
            <el-tab-pane label="全部" name="all"></el-tab-pane>
            <el-tab-pane label="Web应用" name="web"></el-tab-pane>
            <el-tab-pane label="移动应用" name="mobile"></el-tab-pane>
            <el-tab-pane label="企业系统" name="enterprise"></el-tab-pane>
            <el-tab-pane label="数据可视化" name="data"></el-tab-pane>
          </el-tabs>
        </div>
      </div>
    </section>

    <!-- 作品展示 -->
    <section class="portfolio-showcase">
      <div class="container">
        <div class="portfolio-grid">
          <div 
            v-for="project in filteredProjects" 
            :key="project.id"
            class="portfolio-item"
            :class="`category-${project.category}`"
            @click="showProjectDetail(project)"
          >
            <div class="project-image">
              <div class="image-placeholder">
                <el-icon size="60" color="#667eea">
                  <Picture />
                </el-icon>
              </div>
              <div class="project-overlay">
                <div class="overlay-content">
                  <h3>{{ project.title }}</h3>
                  <p>{{ project.shortDescription }}</p>
                  <div class="project-tags">
                    <el-tag 
                      v-for="tag in project.tags" 
                      :key="tag"
                      size="small"
                      effect="light"
                    >
                      {{ tag }}
                    </el-tag>
                  </div>
                </div>
              </div>
            </div>
            <div class="project-info">
              <h3 class="project-title">{{ project.title }}</h3>
              <p class="project-description">{{ project.shortDescription }}</p>
              <div class="project-meta">
                <span class="project-category">{{ getCategoryName(project.category) }}</span>
                <span class="project-year">{{ project.year }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 项目详情模态框 -->
    <el-dialog
      v-model="projectDetailVisible"
      :title="selectedProject?.title"
      width="80%"
      class="project-detail-dialog"
    >
      <div v-if="selectedProject" class="project-detail-content">
        <div class="detail-header">
          <div class="project-basic-info">
            <h2>{{ selectedProject.title }}</h2>
            <p class="project-subtitle">{{ selectedProject.description }}</p>
            <div class="project-meta-detail">
              <div class="meta-item">
                <span class="meta-label">项目类型：</span>
                <span class="meta-value">{{ getCategoryName(selectedProject.category) }}</span>
              </div>
              <div class="meta-item">
                <span class="meta-label">完成时间：</span>
                <span class="meta-value">{{ selectedProject.year }}</span>
              </div>
              <div class="meta-item">
                <span class="meta-label">技术栈：</span>
                <div class="tech-tags">
                  <el-tag 
                    v-for="tech in selectedProject.technologies" 
                    :key="tech"
                    size="small"
                    effect="light"
                  >
                    {{ tech }}
                  </el-tag>
                </div>
              </div>
            </div>
          </div>
        </div>
        
        <div class="detail-content">
          <div class="content-section">
            <h3>项目背景</h3>
            <p>{{ selectedProject.background }}</p>
          </div>
          
          <div class="content-section">
            <h3>解决方案</h3>
            <p>{{ selectedProject.solution }}</p>
          </div>
          
          <div class="content-section">
            <h3>技术特点</h3>
            <ul>
              <li v-for="feature in selectedProject.features" :key="feature">
                {{ feature }}
              </li>
            </ul>
          </div>
          
          <div class="content-section">
            <h3>项目成果</h3>
            <ul>
              <li v-for="result in selectedProject.results" :key="result">
                {{ result }}
              </li>
            </ul>
          </div>
        </div>
        
        <div class="detail-footer">
          <el-button type="primary" size="large">
            查看演示
          </el-button>
          <el-button size="large">
            下载案例
          </el-button>
        </div>
      </div>
    </el-dialog>

    <!-- 统计数据 -->
    <section class="portfolio-stats">
      <div class="container">
        <div class="stats-grid">
          <div class="stat-item">
            <div class="stat-number">150+</div>
            <div class="stat-label">完成项目</div>
          </div>
          <div class="stat-item">
            <div class="stat-number">50+</div>
            <div class="stat-label">合作客户</div>
          </div>
          <div class="stat-item">
            <div class="stat-number">98%</div>
            <div class="stat-label">客户满意度</div>
          </div>
          <div class="stat-item">
            <div class="stat-number">5年+</div>
            <div class="stat-label">行业经验</div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { Picture } from '@element-plus/icons-vue'

// 项目数据
const projects = [
  {
    id: 1,
    title: '智能电商管理平台',
    shortDescription: '基于 Vue3 + Element Plus 的现代化电商管理系统',
    description: '为大型电商企业打造的综合性管理平台，集成商品管理、订单处理、库存管理、数据分析等核心功能。',
    category: 'web',
    year: '2024',
    tags: ['Vue3', 'Element Plus', '电商'],
    technologies: ['Vue3', 'TypeScript', 'Element Plus', 'Vite', 'Pinia'],
    background: '客户需要一个现代化的电商管理平台，要求界面美观、功能完善、性能优异。',
    solution: '采用 Vue3 + TypeScript + Element Plus 技术栈，构建响应式单页应用，实现模块化设计和组件化开发。',
    features: [
      '响应式设计，支持多端适配',
      '模块化架构，易于维护和扩展',
      '丰富的图表和数据分析功能',
      '完善的权限管理系统'
    ],
    results: [
      '系统性能提升 40%',
      '用户操作效率提升 35%',
      '获得客户高度认可'
    ]
  },
  {
    id: 2,
    title: '企业级数据可视化平台',
    shortDescription: 'React + Ant Design 的数据分析和可视化解决方案',
    description: '为企业提供强大的数据分析和可视化能力，支持多种数据源接入和丰富的图表展示。',
    category: 'data',
    year: '2024',
    tags: ['React', 'Ant Design', '数据可视化'],
    technologies: ['React', 'TypeScript', 'Ant Design', 'ECharts', 'D3.js'],
    background: '企业需要直观地展示和分析大量业务数据，要求图表丰富、交互友好。',
    solution: '使用 React + Ant Design 构建界面，集成 ECharts 和 D3.js 实现数据可视化。',
    features: [
      '支持多种图表类型',
      '实时数据更新',
      '交互式数据探索',
      '自定义仪表板'
    ],
    results: [
      '数据展示效率提升 50%',
      '用户决策支持能力增强',
      '系统稳定性达到 99.9%'
    ]
  },
  {
    id: 3,
    title: '移动端智能客服系统',
    shortDescription: '基于 Flutter 的跨平台移动应用',
    description: '集成 AI 技术的智能客服系统，支持多平台部署，提供智能问答和人工客服服务。',
    category: 'mobile',
    year: '2023',
    tags: ['Flutter', 'AI', '客服'],
    technologies: ['Flutter', 'Dart', 'TensorFlow Lite', 'Firebase'],
    background: '客户需要一个跨平台的移动客服应用，要求支持 AI 智能问答。',
    solution: '使用 Flutter 开发跨平台应用，集成 TensorFlow Lite 实现本地 AI 推理。',
    features: [
      '跨平台支持 iOS 和 Android',
      'AI 智能问答功能',
      '实时消息推送',
      '多语言支持'
    ],
    results: [
      '客服效率提升 60%',
      '用户满意度提升 45%',
      '应用下载量超过 10万+'
    ]
  },
  {
    id: 4,
    title: '微服务架构电商系统',
    shortDescription: 'Spring Cloud + Vue 的分布式电商平台',
    description: '采用微服务架构设计的大型电商系统，支持高并发访问和弹性扩展。',
    category: 'enterprise',
    year: '2023',
    tags: ['Spring Cloud', '微服务', '电商'],
    technologies: ['Spring Cloud', 'Spring Boot', 'Vue3', 'MySQL', 'Redis'],
    background: '需要构建一个支持千万级用户的电商平台，要求高可用、高并发。',
    solution: '采用微服务架构，使用 Spring Cloud 技术栈，实现服务解耦和独立部署。',
    features: [
      '微服务架构设计',
      '服务注册与发现',
      '负载均衡和熔断',
      '分布式事务处理'
    ],
    results: [
      '系统并发能力提升 300%',
      '服务可用性达到 99.99%',
      '支持千万级用户访问'
    ]
  },
  {
    id: 5,
    title: 'AI 智能推荐系统',
    shortDescription: '基于机器学习的个性化推荐引擎',
    description: '利用机器学习算法，为用户提供个性化的内容推荐和商品推荐服务。',
    category: 'data',
    year: '2023',
    tags: ['Python', '机器学习', '推荐系统'],
    technologies: ['Python', 'TensorFlow', 'Scikit-learn', 'Flask', 'Redis'],
    background: '需要构建一个智能推荐系统，提升用户体验和转化率。',
    solution: '使用 Python 机器学习技术栈，构建推荐算法模型和 API 服务。',
    features: [
      '多种推荐算法支持',
      '实时推荐更新',
      'A/B 测试框架',
      '推荐效果分析'
    ],
    results: [
      '用户点击率提升 25%',
      '转化率提升 30%',
      '推荐准确率达到 85%'
    ]
  },
  {
    id: 6,
    title: '物联网设备管理平台',
    shortDescription: 'Vue + Node.js 的 IoT 设备监控系统',
    description: '为物联网设备提供统一的管理、监控和控制平台，支持多种设备类型和协议。',
    category: 'web',
    year: '2023',
    tags: ['Vue', 'Node.js', 'IoT'],
    technologies: ['Vue3', 'Node.js', 'Express', 'Socket.io', 'MongoDB'],
    background: '客户需要管理大量物联网设备，要求实时监控和远程控制。',
    solution: '前端使用 Vue3 构建响应式界面，后端使用 Node.js 提供实时通信服务。',
    features: [
      '实时设备监控',
      '远程设备控制',
      '数据采集和分析',
      '告警通知系统'
    ],
    results: [
      '设备管理效率提升 40%',
      '故障响应时间缩短 60%',
      '支持 10万+ 设备接入'
    ]
  }
]

// 响应式数据
const activeCategory = ref('all')
const projectDetailVisible = ref(false)
const selectedProject = ref(null)

// 计算属性
const filteredProjects = computed(() => {
  if (activeCategory.value === 'all') {
    return projects
  }
  return projects.filter(project => project.category === activeCategory.value)
})

// 方法
const handleCategoryChange = (tab: any) => {
  activeCategory.value = tab.props.name
}

const showProjectDetail = (project: any) => {
  selectedProject.value = project
  projectDetailVisible.value = true
}

const getCategoryName = (category: string) => {
  const categoryMap: { [key: string]: string } = {
    web: 'Web应用',
    mobile: '移动应用',
    enterprise: '企业系统',
    data: '数据可视化'
  }
  return categoryMap[category] || category
}
</script>

<style lang="scss" scoped>
.portfolio {
  padding-top: 80px;
}

// 页面头部
.page-header {
  background: $gradient-primary;
  color: white;
  padding: $spacing-2xl * 2 0;
  text-align: center;
  
  .page-title {
    font-size: $font-size-4xl;
    font-weight: 800;
    margin-bottom: $spacing-md;
    
    @media (max-width: $breakpoint-md) {
      font-size: $font-size-3xl;
    }
  }
  
  .page-subtitle {
    font-size: $font-size-lg;
    opacity: 0.9;
    max-width: 600px;
    margin: 0 auto;
  }
}

// 筛选器
.portfolio-filter {
  padding: $spacing-xl 0;
  background: white;
  border-bottom: 1px solid $bg-secondary;
  
  .filter-tabs {
    :deep(.el-tabs__header) {
      margin-bottom: 0;
      
      .el-tabs__nav-wrap {
        justify-content: center;
      }
      
      .el-tabs__item {
        font-size: $font-size-lg;
        font-weight: 500;
        padding: $spacing-md $spacing-xl;
        
        &.is-active {
          color: $primary-color;
        }
        
        &:hover {
          color: $primary-color;
        }
      }
    }
  }
}

// 作品展示
.portfolio-showcase {
  padding: $spacing-2xl * 2 0;
  
  .portfolio-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
    gap: $spacing-xl;
    
    .portfolio-item {
      background: white;
      border-radius: $border-radius-lg;
      overflow: hidden;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      cursor: pointer;
      
      &:hover {
        transform: translateY(-5px);
        box-shadow: $shadow-xl;
        
        .project-overlay {
          opacity: 1;
        }
      }
      
      .project-image {
        position: relative;
        height: 250px;
        background: $bg-secondary;
        display: flex;
        align-items: center;
        justify-content: center;
        
        .image-placeholder {
          text-align: center;
          color: $text-secondary;
        }
        
        .project-overlay {
          position: absolute;
          top: 0;
          left: 0;
          right: 0;
          bottom: 0;
          background: rgba(102, 126, 234, 0.9);
          color: white;
          display: flex;
          align-items: center;
          justify-content: center;
          opacity: 0;
          transition: all $transition-base;
          
          .overlay-content {
            text-align: center;
            padding: $spacing-lg;
            
            h3 {
              font-size: $font-size-xl;
              font-weight: 600;
              margin-bottom: $spacing-md;
            }
            
            p {
              margin-bottom: $spacing-lg;
              line-height: 1.6;
            }
            
            .project-tags {
              display: flex;
              gap: $spacing-sm;
              justify-content: center;
              flex-wrap: wrap;
            }
          }
        }
      }
      
      .project-info {
        padding: $spacing-xl;
        
        .project-title {
          font-size: $font-size-xl;
          font-weight: 600;
          margin-bottom: $spacing-sm;
          color: $text-primary;
        }
        
        .project-description {
          color: $text-secondary;
          margin-bottom: $spacing-lg;
          line-height: 1.6;
        }
        
        .project-meta {
          display: flex;
          justify-content: space-between;
          align-items: center;
          
          .project-category {
            background: $primary-color;
            color: white;
            padding: $spacing-xs $spacing-sm;
            border-radius: $border-radius-sm;
            font-size: $font-size-sm;
            font-weight: 500;
          }
          
          .project-year {
            color: $text-light;
            font-size: $font-size-sm;
          }
        }
      }
    }
  }
}

// 项目详情模态框
.project-detail-dialog {
  :deep(.el-dialog__body) {
    padding: $spacing-2xl;
  }
  
  .project-detail-content {
    .detail-header {
      margin-bottom: $spacing-2xl;
      
      .project-basic-info {
        h2 {
          font-size: $font-size-3xl;
          font-weight: 700;
          margin-bottom: $spacing-md;
          color: $text-primary;
        }
        
        .project-subtitle {
          font-size: $font-size-lg;
          color: $text-secondary;
          margin-bottom: $spacing-lg;
          line-height: 1.6;
        }
        
        .project-meta-detail {
          display: grid;
          grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
          gap: $spacing-lg;
          
          .meta-item {
            .meta-label {
              font-weight: 600;
              color: $text-primary;
              margin-right: $spacing-sm;
            }
            
            .meta-value {
              color: $text-secondary;
            }
            
            .tech-tags {
              display: flex;
              gap: $spacing-xs;
              flex-wrap: wrap;
              margin-top: $spacing-xs;
            }
          }
        }
      }
    }
    
    .detail-content {
      margin-bottom: $spacing-2xl;
      
      .content-section {
        margin-bottom: $spacing-xl;
        
        h3 {
          font-size: $font-size-xl;
          font-weight: 600;
          margin-bottom: $spacing-md;
          color: $text-primary;
        }
        
        p {
          color: $text-secondary;
          line-height: 1.6;
          margin-bottom: $spacing-md;
        }
        
        ul {
          li {
            color: $text-secondary;
            margin-bottom: $spacing-sm;
            padding-left: $spacing-lg;
            position: relative;
            
            &::before {
              content: '•';
              color: $primary-color;
              position: absolute;
              left: 0;
              font-weight: bold;
            }
          }
        }
      }
    }
    
    .detail-footer {
      display: flex;
      gap: $spacing-md;
      justify-content: center;
    }
  }
}

// 统计数据
.portfolio-stats {
  padding: $spacing-2xl * 2 0;
  background: $gradient-dark;
  color: white;
  
  .stats-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: $spacing-xl;
    text-align: center;
    
    .stat-item {
      .stat-number {
        font-size: $font-size-4xl;
        font-weight: 800;
        margin-bottom: $spacing-md;
        color: $accent-color;
      }
      
      .stat-label {
        font-size: $font-size-lg;
        color: rgba(255, 255, 255, 0.8);
      }
    }
  }
}

// 响应式调整
@media (max-width: $breakpoint-md) {
  .portfolio-grid {
    grid-template-columns: 1fr !important;
  }
  
  .project-detail-dialog {
    :deep(.el-dialog) {
      width: 95% !important;
      margin: 5vh auto;
    }
  }
}
</style>
