<template>
  <div class="services">
    <!-- 页面头部 -->
    <section class="page-header">
      <div class="container">
        <h1 class="page-title">我们的服务</h1>
        <p class="page-subtitle">专业的技术服务，助力企业数字化转型</p>
      </div>
    </section>

    <!-- 服务概览 -->
    <section class="services-overview">
      <div class="container">
        <div class="overview-grid">
          <div 
            v-for="service in services" 
            :key="service.id"
            class="service-card"
            @click="selectService(service)"
          >
            <div class="service-icon">
              <el-icon :size="48" :color="service.color">
                <component :is="service.icon" />
              </el-icon>
            </div>
            <h3>{{ service.title }}</h3>
            <p>{{ service.shortDescription }}</p>
            <div class="service-tags">
              <el-tag 
                v-for="tag in service.tags" 
                :key="tag"
                size="small"
                :color="service.color"
                effect="light"
              >
                {{ tag }}
              </el-tag>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 服务详情 -->
    <section v-if="selectedService" class="service-detail">
      <div class="container">
        <div class="detail-header">
          <el-button @click="selectedService = null" icon="ArrowLeft">
            返回服务列表
          </el-button>
          <h2>{{ selectedService.title }}</h2>
        </div>
        
        <div class="detail-content">
          <div class="detail-info">
            <div class="service-description">
              <h3>服务描述</h3>
              <p>{{ selectedService.description }}</p>
            </div>
            
            <div class="service-features">
              <h3>核心特性</h3>
              <ul>
                <li v-for="feature in selectedService.features" :key="feature">
                  <el-icon color="#4ade80">
                    <Check />
                  </el-icon>
                  {{ feature }}
                </li>
              </ul>
            </div>
            
            <div class="service-process">
              <h3>服务流程</h3>
              <div class="process-steps">
                <div 
                  v-for="(step, index) in selectedService.process" 
                  :key="index"
                  class="process-step"
                >
                  <div class="step-number">{{ index + 1 }}</div>
                  <div class="step-content">
                    <h4>{{ step.title }}</h4>
                    <p>{{ step.description }}</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
          
          <div class="detail-sidebar">
            <div class="service-card-sidebar">
              <h3>服务优势</h3>
              <ul>
                <li v-for="advantage in selectedService.advantages" :key="advantage">
                  <el-icon color="#4ade80">
                    <Check />
                  </el-icon>
                  {{ advantage }}
                </li>
              </ul>
              
              <div class="service-cta">
                <el-button type="primary" size="large" block>
                  立即咨询
                </el-button>
                <el-button size="large" block>
                  下载方案
                </el-button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 技术栈 -->
    <section class="tech-stack">
      <div class="container">
        <h2 class="section-title">技术栈</h2>
        <div class="tech-grid">
          <div 
            v-for="tech in techStack" 
            :key="tech.id"
            class="tech-item"
          >
            <div class="tech-icon">
              <el-icon :size="32" :color="tech.color">
                <component :is="tech.icon" />
              </el-icon>
            </div>
            <span>{{ tech.name }}</span>
          </div>
        </div>
      </div>
    </section>

    <!-- 客户案例 -->
    <section class="case-studies">
      <div class="container">
        <h2 class="section-title">成功案例</h2>
        <div class="cases-grid">
          <div 
            v-for="caseStudy in caseStudies" 
            :key="caseStudy.id"
            class="case-card"
          >
            <div class="case-image">
              <div class="image-placeholder">
                <el-icon size="60" color="#667eea">
                  <Picture />
                </el-icon>
              </div>
            </div>
            <div class="case-content">
              <h3>{{ caseStudy.title }}</h3>
              <p>{{ caseStudy.description }}</p>
              <div class="case-tags">
                <el-tag 
                  v-for="tag in caseStudy.tags" 
                  :key="tag"
                  size="small"
                >
                  {{ tag }}
                </el-tag>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { 
  Check,
  Picture,
  Platform,
  Connection,
  DataAnalysis,
  Monitor,
  Setting,
  User,
  Star
} from '@element-plus/icons-vue'

// 服务数据
const services = [
  {
    id: 1,
    title: 'AI 智能解决方案',
    shortDescription: '利用最新的人工智能技术，为企业提供智能化升级服务',
    description: '我们提供全面的 AI 解决方案，包括机器学习、自然语言处理、计算机视觉等技术应用。通过 AI 技术，帮助企业实现业务流程自动化、智能决策支持、客户服务优化等目标。',
    icon: 'Platform',
    color: '#667eea',
    tags: ['机器学习', 'NLP', '计算机视觉'],
    features: [
      '智能数据分析与预测',
      '自动化流程优化',
      '智能客服系统',
      '图像识别与处理',
      '自然语言理解'
    ],
    process: [
      {
        title: '需求分析',
        description: '深入了解企业需求，制定个性化解决方案'
      },
      {
        title: '方案设计',
        description: '基于需求设计技术架构和实施方案'
      },
      {
        title: '开发实施',
        description: '专业团队进行系统开发和部署'
      },
      {
        title: '测试验收',
        description: '全面测试确保系统稳定运行'
      },
      {
        title: '运维支持',
        description: '提供持续的技术支持和维护服务'
      }
    ],
    advantages: [
      '技术先进，算法优化',
      '定制化解决方案',
      '专业团队支持',
      '持续优化升级'
    ]
  },
  {
    id: 2,
    title: 'IoT 物联网平台',
    shortDescription: '构建完整的物联网生态系统，实现设备互联和智能控制',
    description: '提供端到端的物联网解决方案，包括设备连接、数据采集、远程监控、智能控制等功能。支持多种通信协议，确保设备稳定连接和数据安全传输。',
    icon: 'Connection',
    color: '#764ba2',
    tags: ['设备连接', '数据采集', '远程监控'],
    features: [
      '多协议设备接入',
      '实时数据采集',
      '远程设备控制',
      '数据可视化',
      '告警通知系统'
    ],
    process: [
      {
        title: '设备接入',
        description: '支持多种通信协议，快速接入各类设备'
      },
      {
        title: '数据采集',
        description: '实时采集设备数据，确保数据完整性'
      },
      {
        title: '平台部署',
        description: '云端部署，支持大规模设备接入'
      },
      {
        title: '应用开发',
        description: '提供丰富的 API 接口，支持应用开发'
      }
    ],
    advantages: [
      '高并发支持',
      '安全可靠',
      '易于扩展',
      '成本效益高'
    ]
  },
  {
    id: 3,
    title: '大数据分析平台',
    shortDescription: '强大的数据处理和分析能力，挖掘数据价值',
    description: '构建企业级大数据分析平台，支持海量数据的存储、处理、分析和可视化。通过数据挖掘和机器学习算法，为企业提供数据驱动的决策支持。',
    icon: 'DataAnalysis',
    color: '#f093fb',
    tags: ['数据处理', '分析挖掘', '可视化'],
    features: [
      '海量数据存储',
      '实时数据处理',
      '智能分析算法',
      '可视化报表',
      '预测分析模型'
    ],
    process: [
      {
        title: '数据接入',
        description: '支持多种数据源，实现数据统一接入'
      },
      {
        title: '数据清洗',
        description: '数据质量检查，确保数据准确性'
      },
      {
        title: '数据建模',
        description: '构建数据模型，支持多维度分析'
      },
      {
        title: '分析应用',
        description: '提供分析工具，支持业务分析需求'
      }
    ],
    advantages: [
      '高性能处理',
      '智能分析',
      '易于使用',
      '安全可靠'
    ]
  },
  {
    id: 4,
    title: '云原生解决方案',
    shortDescription: '基于云原生架构，提供弹性可扩展的云服务',
    description: '采用云原生技术栈，提供容器化部署、微服务架构、自动扩缩容等特性。帮助企业快速构建现代化应用，提升系统可靠性和运维效率。',
    icon: 'Monitor',
    color: '#4ade80',
    tags: ['容器化', '微服务', '自动化'],
    features: [
      '容器化部署',
      '微服务架构',
      '自动扩缩容',
      '服务网格',
      'DevOps 流程'
    ],
    process: [
      {
        title: '架构设计',
        description: '设计云原生架构，规划技术方案'
      },
      {
        title: '环境搭建',
        description: '搭建容器平台和 CI/CD 环境'
      },
      {
        title: '应用改造',
        description: '将应用改造为微服务架构'
      },
      {
        title: '部署上线',
        description: '自动化部署，确保系统稳定'
      }
    ],
    advantages: [
      '高可用性',
      '弹性扩展',
      '快速部署',
      '成本优化'
    ]
  }
]

// 技术栈数据
const techStack = [
  { id: 1, name: 'Vue.js', icon: 'Platform', color: '#4fc08d' },
  { id: 2, name: 'React', icon: 'Platform', color: '#61dafb' },
  { id: 3, name: 'Node.js', icon: 'Platform', color: '#339933' },
  { id: 4, name: 'Python', icon: 'Platform', color: '#3776ab' },
  { id: 5, name: 'Java', icon: 'Platform', color: '#007396' },
  { id: 6, name: 'Docker', icon: 'Platform', color: '#2496ed' },
  { id: 7, name: 'Kubernetes', icon: 'Platform', color: '#326ce5' },
  { id: 8, name: 'AWS', icon: 'Platform', color: '#ff9900' }
]

// 案例数据
const caseStudies = [
  {
    id: 1,
    title: '某制造企业智能工厂项目',
    description: '通过 IoT 技术和 AI 算法，实现生产设备智能监控和预测性维护',
    tags: ['IoT', 'AI', '制造业'],
    image: ''
  },
  {
    id: 2,
    title: '电商平台大数据分析系统',
    description: '构建实时数据分析平台，支持千万级用户行为分析和个性化推荐',
    tags: ['大数据', '实时分析', '电商'],
    image: ''
  },
  {
    id: 3,
    title: '金融机构云原生平台',
    description: '采用微服务架构，构建高可用、可扩展的金融交易系统',
    tags: ['云原生', '微服务', '金融'],
    image: ''
  }
]

// 选中的服务
const selectedService = ref(null)

// 选择服务
const selectService = (service: any) => {
  selectedService.value = service
  // 滚动到服务详情区域
  setTimeout(() => {
    document.querySelector('.service-detail')?.scrollIntoView({ behavior: 'smooth' })
  }, 100)
}
</script>

<style lang="scss" scoped>
.services {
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

// 服务概览
.services-overview {
  padding: $spacing-2xl * 2 0;
  
  .overview-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: $spacing-xl;
    
    .service-card {
      background: white;
      padding: $spacing-xl;
      border-radius: $border-radius-lg;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      cursor: pointer;
      text-align: center;
      
      &:hover {
        transform: translateY(-5px);
        box-shadow: $shadow-xl;
      }
      
      .service-icon {
        width: 80px;
        height: 80px;
        margin: 0 auto $spacing-lg;
        background: $bg-secondary;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
      }
      
      h3 {
        font-size: $font-size-xl;
        font-weight: 600;
        margin-bottom: $spacing-md;
        color: $text-primary;
      }
      
      p {
        color: $text-secondary;
        margin-bottom: $spacing-lg;
        line-height: 1.6;
      }
      
      .service-tags {
        display: flex;
        gap: $spacing-sm;
        justify-content: center;
        flex-wrap: wrap;
      }
    }
  }
}

// 服务详情
.service-detail {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .detail-header {
    display: flex;
    align-items: center;
    gap: $spacing-lg;
    margin-bottom: $spacing-2xl;
    
    h2 {
      font-size: $font-size-3xl;
      font-weight: 700;
      color: $text-primary;
      margin: 0;
    }
  }
  
  .detail-content {
    display: grid;
    grid-template-columns: 2fr 1fr;
    gap: $spacing-2xl;
    
    @media (max-width: $breakpoint-lg) {
      grid-template-columns: 1fr;
    }
    
    .detail-info {
      .service-description,
      .service-features,
      .service-process {
        background: white;
        padding: $spacing-xl;
        border-radius: $border-radius-lg;
        margin-bottom: $spacing-xl;
        box-shadow: $shadow-md;
        
        h3 {
          font-size: $font-size-xl;
          font-weight: 600;
          margin-bottom: $spacing-lg;
          color: $text-primary;
        }
        
        p {
          color: $text-secondary;
          line-height: 1.6;
          margin-bottom: $spacing-md;
        }
        
        ul {
          li {
            display: flex;
            align-items: center;
            gap: $spacing-sm;
            margin-bottom: $spacing-sm;
            color: $text-primary;
            
            .el-icon {
              flex-shrink: 0;
            }
          }
        }
      }
      
      .process-steps {
        .process-step {
          display: flex;
          gap: $spacing-lg;
          margin-bottom: $spacing-lg;
          
          .step-number {
            width: 40px;
            height: 40px;
            background: $primary-color;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            flex-shrink: 0;
          }
          
          .step-content {
            h4 {
              font-size: $font-size-lg;
              font-weight: 600;
              margin-bottom: $spacing-sm;
              color: $text-primary;
            }
            
            p {
              color: $text-secondary;
              margin: 0;
            }
          }
        }
      }
    }
    
    .detail-sidebar {
      .service-card-sidebar {
        background: white;
        padding: $spacing-xl;
        border-radius: $border-radius-lg;
        box-shadow: $shadow-md;
        position: sticky;
        top: 100px;
        
        h3 {
          font-size: $font-size-xl;
          font-weight: 600;
          margin-bottom: $spacing-lg;
          color: $text-primary;
        }
        
        ul {
          margin-bottom: $spacing-xl;
          
          li {
            display: flex;
            align-items: center;
            gap: $spacing-sm;
            margin-bottom: $spacing-sm;
            color: $text-primary;
            
            .el-icon {
              flex-shrink: 0;
            }
          }
        }
        
        .service-cta {
          display: flex;
          flex-direction: column;
          gap: $spacing-md;
        }
      }
    }
  }
}

// 技术栈
.tech-stack {
  padding: $spacing-2xl * 2 0;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-2xl;
    color: $text-primary;
  }
  
  .tech-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: $spacing-lg;
    
    .tech-item {
      text-align: center;
      padding: $spacing-lg;
      background: white;
      border-radius: $border-radius-lg;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      
      &:hover {
        transform: translateY(-3px);
        box-shadow: $shadow-lg;
      }
      
      .tech-icon {
        margin-bottom: $spacing-md;
      }
      
      span {
        font-weight: 500;
        color: $text-primary;
      }
    }
  }
}

// 客户案例
.case-studies {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-2xl;
    color: $text-primary;
  }
  
  .cases-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
    gap: $spacing-xl;
    
    .case-card {
      background: white;
      border-radius: $border-radius-lg;
      overflow: hidden;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      
      &:hover {
        transform: translateY(-5px);
        box-shadow: $shadow-xl;
      }
      
      .case-image {
        height: 200px;
        background: $bg-secondary;
        display: flex;
        align-items: center;
        justify-content: center;
        
        .image-placeholder {
          text-align: center;
          color: $text-secondary;
        }
      }
      
      .case-content {
        padding: $spacing-xl;
        
        h3 {
          font-size: $font-size-xl;
          font-weight: 600;
          margin-bottom: $spacing-md;
          color: $text-primary;
        }
        
        p {
          color: $text-secondary;
          margin-bottom: $spacing-lg;
          line-height: 1.6;
        }
        
        .case-tags {
          display: flex;
          gap: $spacing-sm;
          flex-wrap: wrap;
        }
      }
    }
  }
}
</style>
