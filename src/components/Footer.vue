<template>
  <footer class="footer">
    <div class="container">
      <!-- 主要内容区域 -->
      <div class="footer-main">
        <div class="footer-section">
          <div class="footer-logo">
            <div class="logo-icon">
              <el-icon size="32" color="#667eea">
                <Platform />
              </el-icon>
            </div>
            <span class="logo-text">VueTech</span>
          </div>
          <p class="company-description">
            VueTech 是一家专注于前沿技术创新的科技公司，致力于为客户提供最优质的技术解决方案。
          </p>
          <div class="social-links">
            <a href="#" class="social-link" title="微信">
              <el-icon size="20">
                <ChatDotRound />
              </el-icon>
            </a>
            <a href="#" class="social-link" title="微博">
              <el-icon size="20">
                <Share />
              </el-icon>
            </a>
            <a href="#" class="social-link" title="GitHub">
              <el-icon size="20">
                <Platform />
              </el-icon>
            </a>
            <a href="#" class="social-link" title="LinkedIn">
              <el-icon size="20">
                <Connection />
              </el-icon>
            </a>
          </div>
        </div>
        
        <div class="footer-section">
          <h3>服务</h3>
          <ul class="footer-links">
            <li><router-link to="/services">AI 智能解决方案</router-link></li>
            <li><router-link to="/services">IoT 物联网平台</router-link></li>
            <li><router-link to="/services">大数据分析平台</router-link></li>
            <li><router-link to="/services">云原生解决方案</router-link></li>
          </ul>
        </div>
        
        <div class="footer-section">
          <h3>公司</h3>
          <ul class="footer-links">
            <li><router-link to="/about">关于我们</router-link></li>
            <li><router-link to="/portfolio">作品集</router-link></li>
            <li><router-link to="/about">团队介绍</router-link></li>
            <li><router-link to="/about">发展历程</router-link></li>
          </ul>
        </div>
        
        <div class="footer-section">
          <h3>支持</h3>
          <ul class="footer-links">
            <li><router-link to="/contact">联系我们</router-link></li>
            <li><a href="#">技术文档</a></li>
            <li><a href="#">帮助中心</a></li>
            <li><a href="#">常见问题</a></li>
          </ul>
        </div>
        
        <div class="footer-section">
          <h3>订阅我们</h3>
          <p>获取最新的技术资讯和项目动态</p>
          <div class="newsletter-form">
            <el-input
              v-model="newsletterEmail"
              placeholder="输入您的邮箱地址"
              size="large"
            >
              <template #append>
                <el-button 
                  type="primary" 
                  @click="subscribeNewsletter"
                  :loading="subscribing"
                >
                  订阅
                </el-button>
              </template>
            </el-input>
          </div>
        </div>
      </div>
      
      <!-- 分割线 -->
      <div class="footer-divider"></div>
      
      <!-- 底部信息 -->
      <div class="footer-bottom">
        <div class="footer-bottom-left">
          <p>&copy; 2024 VueTech. 保留所有权利。</p>
        </div>
        <div class="footer-bottom-right">
          <a href="#" class="footer-link">隐私政策</a>
          <a href="#" class="footer-link">服务条款</a>
          <a href="#" class="footer-link">Cookie 政策</a>
        </div>
      </div>
    </div>
    
    <!-- 背景装饰 -->
    <div class="footer-bg-decoration">
      <div class="decoration-circle decoration-circle-1"></div>
      <div class="decoration-circle decoration-circle-2"></div>
    </div>
  </footer>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { ElMessage } from 'element-plus'
import { 
  Platform, 
  ChatDotRound, 
  Share, 
  Connection 
} from '@element-plus/icons-vue'

// 响应式数据
const newsletterEmail = ref('')
const subscribing = ref(false)

// 订阅新闻
const subscribeNewsletter = async () => {
  if (!newsletterEmail.value) {
    ElMessage.warning('请输入邮箱地址')
    return
  }
  
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(newsletterEmail.value)) {
    ElMessage.warning('请输入正确的邮箱格式')
    return
  }
  
  subscribing.value = true
  
  try {
    // 模拟订阅请求
    await new Promise(resolve => setTimeout(resolve, 1000))
    
    ElMessage.success('订阅成功！感谢您的关注。')
    newsletterEmail.value = ''
  } catch (error) {
    ElMessage.error('订阅失败，请稍后重试。')
  } finally {
    subscribing.value = false
  }
}
</script>

<style lang="scss" scoped>
.footer {
  position: relative;
  background: $gradient-dark;
  color: white;
  padding: $spacing-2xl * 2 0 $spacing-2xl;
  overflow: hidden;
}

.footer-main {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr 1fr 1.5fr;
  gap: $spacing-2xl;
  margin-bottom: $spacing-2xl;
  
  @media (max-width: $breakpoint-lg) {
    grid-template-columns: 1fr 1fr;
    gap: $spacing-xl;
  }
  
  @media (max-width: $breakpoint-md) {
    grid-template-columns: 1fr;
    gap: $spacing-lg;
  }
  
  .footer-section {
    &:first-child {
      @media (max-width: $breakpoint-lg) {
        grid-column: 1 / -1;
      }
    }
    
    h3 {
      font-size: $font-size-xl;
      font-weight: 600;
      margin-bottom: $spacing-lg;
      color: white;
    }
    
    p {
      color: rgba(255, 255, 255, 0.8);
      line-height: 1.6;
      margin-bottom: $spacing-lg;
    }
    
    .footer-logo {
      display: flex;
      align-items: center;
      gap: $spacing-sm;
      margin-bottom: $spacing-lg;
      
      .logo-icon {
        width: 40px;
        height: 40px;
        background: $gradient-primary;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
      }
      
      .logo-text {
        font-size: $font-size-xl;
        font-weight: 700;
        background: $gradient-primary;
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
      }
    }
    
    .company-description {
      font-size: $font-size-base;
      margin-bottom: $spacing-lg;
    }
    
    .social-links {
      display: flex;
      gap: $spacing-md;
      
      .social-link {
        width: 40px;
        height: 40px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        transition: all $transition-base;
        
        &:hover {
          background: $primary-color;
          transform: translateY(-2px);
        }
      }
    }
    
    .footer-links {
      li {
        margin-bottom: $spacing-sm;
        
        a {
          color: rgba(255, 255, 255, 0.8);
          transition: color $transition-base;
          
          &:hover {
            color: $primary-color;
          }
        }
      }
    }
    
    .newsletter-form {
      .el-input {
        :deep(.el-input__wrapper) {
          background: rgba(255, 255, 255, 0.1);
          border: 1px solid rgba(255, 255, 255, 0.2);
          border-radius: $border-radius-md;
          
          .el-input__inner {
            color: white;
            
            &::placeholder {
              color: rgba(255, 255, 255, 0.6);
            }
          }
        }
        
        :deep(.el-input-group__append) {
          background: transparent;
          border: none;
          
          .el-button {
            border-radius: 0 $border-radius-md $border-radius-md 0;
            border: none;
          }
        }
      }
    }
  }
}

.footer-divider {
  height: 1px;
  background: rgba(255, 255, 255, 0.1);
  margin: $spacing-2xl 0;
}

.footer-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
  
  @media (max-width: $breakpoint-md) {
    flex-direction: column;
    gap: $spacing-md;
    text-align: center;
  }
  
  .footer-bottom-left {
    p {
      color: rgba(255, 255, 255, 0.6);
      margin: 0;
    }
  }
  
  .footer-bottom-right {
    display: flex;
    gap: $spacing-lg;
    
    @media (max-width: $breakpoint-md) {
      gap: $spacing-md;
    }
    
    .footer-link {
      color: rgba(255, 255, 255, 0.6);
      font-size: $font-size-sm;
      transition: color $transition-base;
      
      &:hover {
        color: $primary-color;
      }
    }
  }
}

// 背景装饰
.footer-bg-decoration {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  overflow: hidden;
  pointer-events: none;
  z-index: 1;
  
  .decoration-circle {
    position: absolute;
    border-radius: 50%;
    background: $gradient-accent;
    opacity: 0.05;
    
    &.decoration-circle-1 {
      width: 200px;
      height: 200px;
      top: -100px;
      right: 10%;
      animation: float 8s ease-in-out infinite;
    }
    
    &.decoration-circle-2 {
      width: 150px;
      height: 150px;
      bottom: -75px;
      left: 5%;
      animation: float 10s ease-in-out infinite reverse;
    }
  }
}

@keyframes float {
  0%, 100% {
    transform: translateY(0px);
  }
  50% {
    transform: translateY(-30px);
  }
}
</style>
