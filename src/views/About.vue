<template>
  <div class="about">
    <!-- 页面头部 -->
    <section class="page-header">
      <div class="container">
        <h1 class="page-title">关于我们</h1>
        <p class="page-subtitle">了解 VueTech 的故事、使命和价值观</p>
      </div>
    </section>

    <!-- 公司介绍 -->
    <section class="company-intro">
      <div class="container">
        <div class="intro-content">
          <div class="intro-text">
            <h2>我们的故事</h2>
            <p>
              VueTech 成立于 2020 年，是一家专注于前沿技术创新的科技公司。我们致力于将最新的技术成果转化为实用的商业解决方案，
              帮助企业实现数字化转型，提升竞争力。
            </p>
            <p>
              从最初的小团队到现在的专业团队，我们始终坚持"技术驱动创新，服务创造价值"的理念，
              为客户提供最优质的技术服务和支持。
            </p>
          </div>
          <div class="intro-image">
            <div class="image-placeholder">
              <el-icon size="80" color="#667eea">
                <OfficeBuilding />
              </el-icon>
              <span>公司大楼</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 使命愿景 -->
    <section class="mission-vision">
      <div class="container">
        <div class="mission-vision-grid">
          <div class="mission-card">
            <div class="card-icon">
              <el-icon size="48" color="#4ade80">
                <Aim />
              </el-icon>
            </div>
            <h3>我们的使命</h3>
            <p>通过技术创新推动社会进步，让科技更好地服务人类生活</p>
          </div>
          <div class="vision-card">
            <div class="card-icon">
              <el-icon size="48" color="#fbbf24">
                <View />
              </el-icon>
            </div>
            <h3>我们的愿景</h3>
            <p>成为全球领先的技术创新企业，引领行业发展方向</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 核心价值观 -->
    <section class="core-values">
      <div class="container">
        <h2 class="section-title">核心价值观</h2>
        <div class="values-grid">
          <div class="value-item" v-for="value in values" :key="value.id">
            <div class="value-icon">
              <el-icon :size="40" :color="value.color">
                <component :is="value.icon" />
              </el-icon>
            </div>
            <h3>{{ value.title }}</h3>
            <p>{{ value.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 团队介绍 -->
    <section class="team-section">
      <div class="container">
        <h2 class="section-title">我们的团队</h2>
        <p class="section-subtitle">由经验丰富的专业人士组成的精英团队</p>
        <div class="team-grid">
          <div class="team-member" v-for="member in teamMembers" :key="member.id">
            <div class="member-avatar">
              <el-avatar :size="120" :src="member.avatar">
                <el-icon size="60">
                  <User />
                </el-icon>
              </el-avatar>
            </div>
            <h3 class="member-name">{{ member.name }}</h3>
            <p class="member-position">{{ member.position }}</p>
            <p class="member-description">{{ member.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 发展历程 -->
    <section class="timeline-section">
      <div class="container">
        <h2 class="section-title">发展历程</h2>
        <div class="timeline">
          <div class="timeline-item" v-for="(milestone, index) in milestones" :key="milestone.id">
            <div class="timeline-marker" :class="`marker-${index + 1}`"></div>
            <div class="timeline-content">
              <div class="timeline-date">{{ milestone.date }}</div>
              <h3>{{ milestone.title }}</h3>
              <p>{{ milestone.description }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { 
  OfficeBuilding, 
  Aim, 
  View, 
  User,
  Star,
  Setting,
  Connection,
  TrendCharts
} from '@element-plus/icons-vue'

// 核心价值观数据
const values = [
  {
    id: 1,
    title: '创新驱动',
    description: '持续追求技术创新，不断突破技术边界',
    icon: 'Star',
    color: '#fbbf24'
  },
  {
    id: 2,
    title: '质量至上',
    description: '严格把控产品质量，确保客户满意度',
    icon: 'Setting',
    color: '#4ade80'
  },
  {
    id: 3,
    title: '合作共赢',
    description: '与客户、合作伙伴建立长期合作关系',
    icon: 'Connection',
    color: '#667eea'
  },
  {
    id: 4,
    title: '持续发展',
    description: '追求可持续发展，承担社会责任',
    icon: 'TrendCharts',
    color: '#f093fb'
  }
]

// 团队成员数据
const teamMembers = [
  {
    id: 1,
    name: '张明',
    position: 'CEO & 创始人',
    description: '拥有15年技术管理经验，曾任职于多家知名科技公司',
    avatar: ''
  },
  {
    id: 2,
    name: '李华',
    position: 'CTO',
    description: '技术专家，专注于人工智能和大数据技术研究',
    avatar: ''
  },
  {
    id: 3,
    name: '王芳',
    position: '产品总监',
    description: '产品设计专家，擅长用户体验和产品创新',
    avatar: ''
  },
  {
    id: 4,
    name: '刘强',
    position: '技术总监',
    description: '资深架构师，负责系统架构设计和技术选型',
    avatar: ''
  }
]

// 发展历程数据
const milestones = [
  {
    id: 1,
    date: '2020年3月',
    title: '公司成立',
    description: 'VueTech 正式成立，开始专注于技术研发'
  },
  {
    id: 2,
    date: '2021年6月',
    title: '首款产品发布',
    description: '发布第一款 AI 智能分析产品，获得市场认可'
  },
  {
    id: 3,
    date: '2022年9月',
    title: 'A轮融资',
    description: '完成 A 轮融资，加速产品研发和市场拓展'
  },
  {
    id: 4,
    date: '2023年12月',
    title: '业务扩展',
    description: '业务范围扩展到物联网和云计算领域'
  },
  {
    id: 5,
    date: '2024年6月',
    title: '国际化布局',
    description: '开始布局海外市场，产品走向国际'
  }
]
</script>

<style lang="scss" scoped>
.about {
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

// 公司介绍
.company-intro {
  padding: $spacing-2xl * 2 0;
  
  .intro-content {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: $spacing-2xl;
    align-items: center;
    
    @media (max-width: $breakpoint-lg) {
      grid-template-columns: 1fr;
      text-align: center;
    }
    
    .intro-text {
      h2 {
        font-size: $font-size-3xl;
        font-weight: 700;
        margin-bottom: $spacing-lg;
        color: $text-primary;
      }
      
      p {
        font-size: $font-size-lg;
        color: $text-secondary;
        margin-bottom: $spacing-md;
        line-height: 1.6;
      }
    }
    
    .intro-image {
      .image-placeholder {
        height: 400px;
        background: $bg-secondary;
        border-radius: $border-radius-xl;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        gap: $spacing-md;
        color: $text-secondary;
        font-size: $font-size-lg;
      }
    }
  }
}

// 使命愿景
.mission-vision {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .mission-vision-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: $spacing-2xl;
    
    @media (max-width: $breakpoint-lg) {
      grid-template-columns: 1fr;
    }
    
    .mission-card,
    .vision-card {
      text-align: center;
      padding: $spacing-2xl;
      background: white;
      border-radius: $border-radius-xl;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      
      &:hover {
        transform: translateY(-5px);
        box-shadow: $shadow-xl;
      }
      
      .card-icon {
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
        font-size: $font-size-2xl;
        font-weight: 700;
        margin-bottom: $spacing-md;
        color: $text-primary;
      }
      
      p {
        font-size: $font-size-lg;
        color: $text-secondary;
        line-height: 1.6;
      }
    }
  }
}

// 核心价值观
.core-values {
  padding: $spacing-2xl * 2 0;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-2xl;
    color: $text-primary;
  }
  
  .values-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: $spacing-xl;
    
    .value-item {
      text-align: center;
      padding: $spacing-xl;
      
      .value-icon {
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
        line-height: 1.6;
      }
    }
  }
}

// 团队介绍
.team-section {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-md;
    color: $text-primary;
  }
  
  .section-subtitle {
    text-align: center;
    font-size: $font-size-lg;
    color: $text-secondary;
    margin-bottom: $spacing-2xl;
    max-width: 600px;
    margin-left: auto;
    margin-right: auto;
  }
  
  .team-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: $spacing-xl;
    
    .team-member {
      text-align: center;
      padding: $spacing-xl;
      background: white;
      border-radius: $border-radius-lg;
      box-shadow: $shadow-md;
      transition: all $transition-base;
      
      &:hover {
        transform: translateY(-5px);
        box-shadow: $shadow-xl;
      }
      
      .member-avatar {
        margin-bottom: $spacing-lg;
      }
      
      .member-name {
        font-size: $font-size-xl;
        font-weight: 600;
        margin-bottom: $spacing-sm;
        color: $text-primary;
      }
      
      .member-position {
        font-size: $font-size-lg;
        color: $primary-color;
        margin-bottom: $spacing-md;
        font-weight: 500;
      }
      
      .member-description {
        color: $text-secondary;
        line-height: 1.6;
      }
    }
  }
}

// 发展历程
.timeline-section {
  padding: $spacing-2xl * 2 0;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-2xl;
    color: $text-primary;
  }
  
  .timeline {
    position: relative;
    max-width: 800px;
    margin: 0 auto;
    
    &::before {
      content: '';
      position: absolute;
      left: 50%;
      top: 0;
      bottom: 0;
      width: 2px;
      background: $primary-color;
      transform: translateX(-50%);
      
      @media (max-width: $breakpoint-md) {
        left: 20px;
      }
    }
    
    .timeline-item {
      position: relative;
      margin-bottom: $spacing-2xl;
      
      &:nth-child(odd) .timeline-content {
        margin-left: 0;
        margin-right: 50%;
        text-align: right;
        
        @media (max-width: $breakpoint-md) {
          margin-left: 60px;
          margin-right: 0;
          text-align: left;
        }
      }
      
      &:nth-child(even) .timeline-content {
        margin-left: 50%;
        margin-right: 0;
        text-align: left;
        
        @media (max-width: $breakpoint-md) {
          margin-left: 60px;
          margin-right: 0;
        }
      }
      
      .timeline-marker {
        position: absolute;
        left: 50%;
        top: 20px;
        width: 20px;
        height: 20px;
        background: $primary-color;
        border-radius: 50%;
        transform: translateX(-50%);
        z-index: 2;
        
        @media (max-width: $breakpoint-md) {
          left: 20px;
        }
        
        &.marker-1 { background: #667eea; }
        &.marker-2 { background: #764ba2; }
        &.marker-3 { background: #f093fb; }
        &.marker-4 { background: #4ade80; }
        &.marker-5 { background: #fbbf24; }
      }
      
      .timeline-content {
        background: white;
        padding: $spacing-lg;
        border-radius: $border-radius-lg;
        box-shadow: $shadow-md;
        position: relative;
        
        .timeline-date {
          font-size: $font-size-sm;
          color: $primary-color;
          font-weight: 600;
          margin-bottom: $spacing-sm;
        }
        
        h3 {
          font-size: $font-size-xl;
          font-weight: 600;
          margin-bottom: $spacing-sm;
          color: $text-primary;
        }
        
        p {
          color: $text-secondary;
          line-height: 1.6;
        }
      }
    }
  }
}
</style>
