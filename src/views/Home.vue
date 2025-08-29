<template>
  <div class="home">
    <!-- Hero 区域 -->
    <section class="hero">
      <div class="container">
        <div class="hero-content">
          <div class="hero-text">
            <h1 class="hero-title">
              <span class="title-line">创新科技</span>
              <span class="title-line">引领未来</span>
            </h1>
            <p class="hero-subtitle">
              我们致力于为客户提供最前沿的技术解决方案，助力企业数字化转型
            </p>
            <div class="hero-actions">
              <el-button type="primary" size="large" class="hero-btn primary">
                开始探索
              </el-button>
              <el-button size="large" class="hero-btn secondary">
                了解更多
              </el-button>
            </div>
          </div>
          <div class="hero-visual">
            <div class="hero-image">
              <div class="floating-card card-1">
                <el-icon size="24" color="#667eea">
                  <Platform />
                </el-icon>
                <span>AI 技术</span>
              </div>
              <div class="floating-card card-2">
                <el-icon size="24" color="#764ba2">
                  <Connection />
                </el-icon>
                <span>物联网</span>
              </div>
              <div class="floating-card card-3">
                <el-icon size="24" color="#f093fb">
                  <DataAnalysis />
                </el-icon>
                <span>大数据</span>
              </div>
            </div>
          </div>
        </div>
      </div>
      
      <!-- 背景装饰 -->
      <div class="hero-bg">
        <div class="bg-gradient"></div>
        <div class="bg-pattern"></div>
      </div>
    </section>

    <!-- Tab 切换区域 -->
    <section class="tabs-section">
      <div class="container">
        <div class="section-header">
          <h2 class="section-title">我们的核心服务</h2>
          <p class="section-subtitle">选择您感兴趣的服务领域，了解更多详情</p>
        </div>
        
        <div class="tabs-container">
          <el-tabs 
            v-model="activeTab" 
            type="card" 
            class="custom-tabs"
            @tab-click="handleTabChange"
          >
            <el-tab-pane 
              v-for="tab in tabs" 
              :key="tab.key"
              :label="tab.label" 
              :name="tab.key"
            >
              <div class="tab-content">
                <div class="tab-visual">
                  <div class="tab-image" :class="`tab-${tab.key}`">
                    <el-icon :size="80" :color="tab.color">
                      <component :is="tab.icon" />
                    </el-icon>
                  </div>
                </div>
                <div class="tab-info">
                  <h3 class="tab-title">{{ tab.title }}</h3>
                  <p class="tab-description">{{ tab.description }}</p>
                  <ul class="tab-features">
                    <li v-for="feature in tab.features" :key="feature">
                      <el-icon color="#4ade80">
                        <Check />
                      </el-icon>
                      {{ feature }}
                    </li>
                  </ul>
                  <el-button type="primary" class="tab-action">
                    了解更多
                  </el-button>
                </div>
              </div>
            </el-tab-pane>
          </el-tabs>
        </div>
      </div>
    </section>

    <!-- 特色功能区域 -->
    <section class="features-section">
      <div class="container">
        <div class="section-header">
          <h2 class="section-title">为什么选择我们</h2>
          <p class="section-subtitle">专业的团队，优质的服务，值得信赖的选择</p>
        </div>
        
        <div class="features-grid">
          <div 
            v-for="(feature, index) in features" 
            :key="feature.id"
            class="feature-card"
            :class="`feature-${index + 1}`"
          >
            <div class="feature-icon">
              <el-icon :size="40" :color="feature.color">
                <component :is="feature.icon" />
              </el-icon>
            </div>
            <h3 class="feature-title">{{ feature.title }}</h3>
            <p class="feature-description">{{ feature.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 数据统计区域 -->
    <section class="stats-section">
      <div class="container">
        <div class="stats-grid">
          <div 
            v-for="stat in stats" 
            :key="stat.id"
            class="stat-item"
            :class="`stat-${stat.id}`"
          >
            <div class="stat-number">
              <span class="counter" :data-target="stat.value">0</span>
              <span class="stat-suffix">{{ stat.suffix }}</span>
            </div>
            <p class="stat-label">{{ stat.label }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA 区域 -->
    <section class="cta-section">
      <div class="container">
        <div class="cta-content">
          <h2 class="cta-title">准备开始您的项目了吗？</h2>
          <p class="cta-subtitle">联系我们，让我们一起创造美好的未来</p>
          <div class="cta-actions">
            <el-button type="primary" size="large" class="cta-btn">
              立即咨询
            </el-button>
            <el-button size="large" class="cta-btn outline">
              查看案例
            </el-button>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { 
  Platform, 
  Connection, 
  DataAnalysis, 
  Check,
  Monitor,
  Setting,
  User,
  Star
} from '@element-plus/icons-vue'

// Tab 数据
const activeTab = ref('ai')
const tabs = [
  {
    key: 'ai',
    label: '人工智能',
    title: 'AI 智能解决方案',
    description: '利用最新的人工智能技术，为企业提供智能化升级服务，包括机器学习、自然语言处理、计算机视觉等。',
    icon: 'Platform',
    color: '#667eea',
    features: [
      '智能数据分析',
      '自动化流程优化',
      '预测性维护',
      '智能客服系统'
    ]
  },
  {
    key: 'iot',
    label: '物联网',
    title: 'IoT 物联网平台',
    description: '构建完整的物联网生态系统，实现设备互联、数据采集、远程监控和智能控制。',
    icon: 'Connection',
    color: '#764ba2',
    features: [
      '设备连接管理',
      '实时数据监控',
      '智能设备控制',
      '数据分析报告'
    ]
  },
  {
    key: 'bigdata',
    label: '大数据',
    title: '大数据分析平台',
    description: '提供强大的数据处理和分析能力，帮助企业从海量数据中挖掘有价值的信息和洞察。',
    icon: 'DataAnalysis',
    color: '#f093fb',
    features: [
      '海量数据处理',
      '实时数据分析',
      '可视化报表',
      '预测分析模型'
    ]
  },
  {
    key: 'cloud',
    label: '云计算',
    title: '云原生解决方案',
    description: '基于云原生架构，提供弹性、可扩展、高可用的云服务解决方案。',
    icon: 'Monitor',
    color: '#4ade80',
    features: [
      '容器化部署',
      '微服务架构',
      '自动扩缩容',
      '高可用保障'
    ]
  }
]

// 特色功能数据
const features = [
  {
    id: 1,
    title: '专业团队',
    description: '拥有多年经验的技术专家团队，为您提供最专业的技术支持',
    icon: 'User',
    color: '#667eea'
  },
  {
    id: 2,
    title: '创新技术',
    description: '持续关注前沿技术发展，为客户提供最先进的技术解决方案',
    icon: 'Star',
    color: '#fbbf24'
  },
  {
    id: 3,
    title: '优质服务',
    description: '7x24小时技术支持，确保您的系统稳定运行',
    icon: 'Setting',
    color: '#4ade80'
  },
  {
    id: 4,
    title: '快速响应',
    description: '快速响应客户需求，提供及时有效的解决方案',
    icon: 'Monitor',
    color: '#f093fb'
  }
]

// 统计数据
const stats = [
  { id: 1, value: 500, suffix: '+', label: '成功项目' },
  { id: 2, value: 100, suffix: '+', label: '企业客户' },
  { id: 3, value: 50, suffix: '+', label: '技术专家' },
  { id: 4, value: 99, suffix: '%', label: '客户满意度' }
]

// Tab 切换处理
const handleTabChange = (tab: any) => {
  console.log('切换到:', tab.props.name)
}

// 数字计数动画
const animateCounters = () => {
  const counters = document.querySelectorAll('.counter')
  
  counters.forEach(counter => {
    const target = parseInt(counter.getAttribute('data-target') || '0')
    const duration = 2000
    const step = target / (duration / 16)
    let current = 0
    
    const timer = setInterval(() => {
      current += step
      if (current >= target) {
        current = target
        clearInterval(timer)
      }
      counter.textContent = Math.floor(current).toString()
    }, 16)
  })
}

// 生命周期
onMounted(() => {
  // 延迟执行计数动画，确保页面加载完成
  setTimeout(animateCounters, 500)
})
</script>

<style lang="scss" scoped>
.home {
  padding-top: 80px; // 为固定头部留出空间
}

// Hero 区域
.hero {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  overflow: hidden;
  
  .hero-content {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: $spacing-2xl;
    align-items: center;
    position: relative;
    z-index: 2;
    
    @media (max-width: $breakpoint-lg) {
      grid-template-columns: 1fr;
      text-align: center;
    }
  }
  
  .hero-text {
    .hero-title {
      font-size: $font-size-4xl;
      font-weight: 800;
      line-height: 1.1;
      margin-bottom: $spacing-lg;
      
      @media (max-width: $breakpoint-md) {
        font-size: $font-size-3xl;
      }
      
      .title-line {
        display: block;
        background: $gradient-primary;
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        
        &:nth-child(2) {
          animation: slideInRight 0.8s ease-out 0.2s both;
        }
      }
    }
    
    .hero-subtitle {
      font-size: $font-size-lg;
      color: $text-secondary;
      margin-bottom: $spacing-xl;
      line-height: 1.6;
    }
    
    .hero-actions {
      display: flex;
      gap: $spacing-md;
      
      @media (max-width: $breakpoint-md) {
        justify-content: center;
        flex-wrap: wrap;
      }
      
      .hero-btn {
        padding: $spacing-md $spacing-xl;
        font-size: $font-size-lg;
        font-weight: 600;
        border-radius: $border-radius-lg;
        transition: all $transition-base;
        
        &.primary {
          background: $gradient-primary;
          border: none;
          
          &:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
          }
        }
        
        &.secondary {
          background: transparent;
          color: $primary-color;
          border: 2px solid $primary-color;
          
          &:hover {
            background: $primary-color;
            color: white;
          }
        }
      }
    }
  }
  
  .hero-visual {
    position: relative;
    height: 500px;
    
    @media (max-width: $breakpoint-lg) {
      height: 300px;
    }
    
    .hero-image {
      position: relative;
      width: 100%;
      height: 100%;
      background: $gradient-accent;
      border-radius: $border-radius-xl;
      display: flex;
      align-items: center;
      justify-content: center;
      
      .floating-card {
        position: absolute;
        background: white;
        padding: $spacing-md;
        border-radius: $border-radius-lg;
        box-shadow: $shadow-lg;
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: $spacing-sm;
        font-weight: 600;
        color: $text-primary;
        animation: float 6s ease-in-out infinite;
        
        &.card-1 {
          top: 20%;
          left: 10%;
          animation-delay: 0s;
        }
        
        &.card-2 {
          top: 60%;
          right: 10%;
          animation-delay: 2s;
        }
        
        &.card-3 {
          bottom: 20%;
          left: 20%;
          animation-delay: 4s;
        }
      }
    }
  }
  
  .hero-bg {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    z-index: 1;
    
    .bg-gradient {
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      bottom: 0;
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
    }
    
    .bg-pattern {
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      bottom: 0;
      background-image: radial-gradient(circle at 25% 25%, rgba(102, 126, 234, 0.1) 0%, transparent 50%),
                        radial-gradient(circle at 75% 75%, rgba(118, 75, 162, 0.1) 0%, transparent 50%);
    }
  }
}

// Tab 切换区域
.tabs-section {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .section-header {
    text-align: center;
    margin-bottom: $spacing-2xl;
    
    .section-title {
      font-size: $font-size-3xl;
      font-weight: 700;
      margin-bottom: $spacing-md;
      background: $gradient-primary;
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }
    
    .section-subtitle {
      font-size: $font-size-lg;
      color: $text-secondary;
      max-width: 600px;
      margin: 0 auto;
    }
  }
  
  .tabs-container {
    .custom-tabs {
      :deep(.el-tabs__header) {
        margin-bottom: $spacing-2xl;
        
        .el-tabs__nav-wrap {
          justify-content: center;
        }
        
        .el-tabs__item {
          font-size: $font-size-lg;
          font-weight: 600;
          padding: $spacing-md $spacing-xl;
          border-radius: $border-radius-lg;
          transition: all $transition-base;
          
          &.is-active {
            background: $gradient-primary;
            color: white;
            border-color: transparent;
          }
          
          &:hover:not(.is-active) {
            color: $primary-color;
            background: rgba(102, 126, 234, 0.1);
          }
        }
      }
      
      .el-tabs__content {
        .tab-content {
          display: grid;
          grid-template-columns: 1fr 1fr;
          gap: $spacing-2xl;
          align-items: center;
          
          @media (max-width: $breakpoint-lg) {
            grid-template-columns: 1fr;
            text-align: center;
          }
          
          .tab-visual {
            .tab-image {
              height: 300px;
              background: $gradient-primary;
              border-radius: $border-radius-xl;
              display: flex;
              align-items: center;
              justify-content: center;
              box-shadow: $shadow-lg;
              
              &.tab-ai { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
              &.tab-iot { background: linear-gradient(135deg, #764ba2 0%, #f093fb 100%); }
              &.tab-bigdata { background: linear-gradient(135deg, #f093fb 0%, #667eea 100%); }
              &.tab-cloud { background: linear-gradient(135deg, #4ade80 0%, #60a5fa 100%); }
            }
          }
          
          .tab-info {
            .tab-title {
              font-size: $font-size-2xl;
              font-weight: 700;
              margin-bottom: $spacing-md;
              color: $text-primary;
            }
            
            .tab-description {
              font-size: $font-size-lg;
              color: $text-secondary;
              margin-bottom: $spacing-lg;
              line-height: 1.6;
            }
            
            .tab-features {
              margin-bottom: $spacing-xl;
              
              li {
                display: flex;
                align-items: center;
                gap: $spacing-sm;
                margin-bottom: $spacing-sm;
                font-size: $font-size-base;
                color: $text-primary;
                
                .el-icon {
                  flex-shrink: 0;
                }
              }
            }
            
            .tab-action {
              padding: $spacing-md $spacing-xl;
              font-size: $font-size-lg;
              font-weight: 600;
              border-radius: $border-radius-lg;
            }
          }
        }
      }
    }
  }
}

// 特色功能区域
.features-section {
  padding: $spacing-2xl * 2 0;
  
  .features-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: $spacing-xl;
    
    .feature-card {
      text-align: center;
      padding: $spacing-xl;
      border-radius: $border-radius-lg;
      background: white;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      
      &:hover {
        transform: translateY(-5px);
        box-shadow: $shadow-xl;
      }
      
      .feature-icon {
        width: 80px;
        height: 80px;
        margin: 0 auto $spacing-lg;
        background: $bg-secondary;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
      }
      
      .feature-title {
        font-size: $font-size-xl;
        font-weight: 600;
        margin-bottom: $spacing-md;
        color: $text-primary;
      }
      
      .feature-description {
        color: $text-secondary;
        line-height: 1.6;
      }
    }
  }
}

// 数据统计区域
.stats-section {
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
        
        .stat-suffix {
          color: $accent-color;
        }
      }
      
      .stat-label {
        font-size: $font-size-lg;
        color: rgba(255, 255, 255, 0.8);
      }
    }
  }
}

// CTA 区域
.cta-section {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .cta-content {
    text-align: center;
    
    .cta-title {
      font-size: $font-size-3xl;
      font-weight: 700;
      margin-bottom: $spacing-md;
      color: $text-primary;
    }
    
    .cta-subtitle {
      font-size: $font-size-lg;
      color: $text-secondary;
      margin-bottom: $spacing-xl;
      max-width: 600px;
      margin-left: auto;
      margin-right: auto;
    }
    
    .cta-actions {
      display: flex;
      gap: $spacing-md;
      justify-content: center;
      flex-wrap: wrap;
      
      .cta-btn {
        padding: $spacing-md $spacing-xl;
        font-size: $font-size-lg;
        font-weight: 600;
        border-radius: $border-radius-lg;
        
        &.outline {
          background: transparent;
          color: $primary-color;
          border: 2px solid $primary-color;
          
          &:hover {
            background: $primary-color;
            color: white;
          }
        }
      }
    }
  }
}

// 动画
@keyframes slideInRight {
  from {
    opacity: 0;
    transform: translateX(50px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

@keyframes float {
  0%, 100% {
    transform: translateY(0px);
  }
  50% {
    transform: translateY(-20px);
  }
}
</style>
