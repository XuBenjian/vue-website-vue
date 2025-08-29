<template>
  <header class="header" :class="{ 'header-scrolled': isScrolled, 'header-mobile-open': isMobileMenuOpen }">
    <div class="container">
      <div class="header-content">
        <!-- Logo -->
        <div class="logo">
          <router-link to="/" class="logo-link">
            <div class="logo-icon">
              <el-icon size="32" color="#667eea">
                <Platform />
              </el-icon>
            </div>
            <span class="logo-text">VueTech</span>
          </router-link>
        </div>

        <!-- 桌面端导航 -->
        <nav class="nav-desktop">
          <ul class="nav-list">
            <li v-for="item in navItems" :key="item.path" class="nav-item">
              <router-link 
                :to="item.path" 
                class="nav-link"
                :class="{ 'active': $route.path === item.path }"
                @click="closeMobileMenu"
              >
                <el-icon class="nav-icon">
                  <component :is="item.icon" />
                </el-icon>
                {{ item.name }}
              </router-link>
            </li>
          </ul>
        </nav>

        <!-- 右侧操作区 -->
        <div class="header-actions">
          <el-button type="primary" class="cta-button" @click="scrollToContact">
            联系我们
          </el-button>
          
          <!-- 移动端菜单按钮 -->
          <button 
            class="mobile-menu-toggle"
            @click="toggleMobileMenu"
            :aria-expanded="isMobileMenuOpen"
          >
            <span class="hamburger-line" :class="{ 'active': isMobileMenuOpen }"></span>
            <span class="hamburger-line" :class="{ 'active': isMobileMenuOpen }"></span>
            <span class="hamburger-line" :class="{ 'active': isMobileMenuOpen }"></span>
          </button>
        </div>
      </div>

      <!-- 移动端导航菜单 -->
      <nav class="nav-mobile" :class="{ 'open': isMobileMenuOpen }">
        <ul class="nav-mobile-list">
          <li v-for="item in navItems" :key="item.path" class="nav-mobile-item">
            <router-link 
              :to="item.path" 
              class="nav-mobile-link"
              :class="{ 'active': $route.path === item.path }"
              @click="closeMobileMenu"
            >
              <el-icon class="nav-mobile-icon">
                <component :is="item.icon" />
              </el-icon>
              {{ item.name }}
            </router-link>
          </li>
        </ul>
      </nav>
    </div>

    <!-- 背景装饰 -->
    <div class="header-bg-decoration">
      <div class="decoration-circle decoration-circle-1"></div>
      <div class="decoration-circle decoration-circle-2"></div>
      <div class="decoration-circle decoration-circle-3"></div>
    </div>
  </header>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { Platform, House, InfoFilled, Service, Picture, Message } from '@element-plus/icons-vue'

const router = useRouter()
const isScrolled = ref(false)
const isMobileMenuOpen = ref(false)

// 导航项配置
const navItems = [
  { name: '首页', path: '/', icon: 'House' },
  { name: '关于我们', path: '/about', icon: 'InfoFilled' },
  { name: '服务', path: '/services', icon: 'Service' },
  { name: '作品集', path: '/portfolio', icon: 'Picture' },
  { name: '联系我们', path: '/contact', icon: 'Message' }
]

// 滚动监听
const handleScroll = () => {
  isScrolled.value = window.scrollY > 50
}

// 移动端菜单控制
const toggleMobileMenu = () => {
  isMobileMenuOpen.value = !isMobileMenuOpen.value
  document.body.style.overflow = isMobileMenuOpen.value ? 'hidden' : ''
}

const closeMobileMenu = () => {
  isMobileMenuOpen.value = false
  document.body.style.overflow = ''
}

// 滚动到联系我们
const scrollToContact = () => {
  if (router.currentRoute.value.path !== '/contact') {
    router.push('/contact')
  }
  // 滚动到页面顶部
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

// 生命周期
onMounted(() => {
  window.addEventListener('scroll', handleScroll)
})

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll)
  document.body.style.overflow = ''
})
</script>

<style lang="scss" scoped>
.header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 1000;
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(20px);
  border-bottom: 1px solid rgba(255, 255, 255, 0.2);
  transition: all $transition-base;
  
  &.header-scrolled {
    background: rgba(255, 255, 255, 0.98);
    box-shadow: $shadow-lg;
    border-bottom-color: rgba(102, 126, 234, 0.1);
  }
}

.header-content {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: $spacing-md 0;
  position: relative;
  z-index: 2;
}

// Logo 样式
.logo {
  .logo-link {
    display: flex;
    align-items: center;
    gap: $spacing-sm;
    text-decoration: none;
    color: $text-primary;
    
    &:hover {
      color: $primary-color;
    }
  }
  
  .logo-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 40px;
    height: 40px;
    background: $gradient-primary;
    border-radius: 50%;
    box-shadow: $shadow-md;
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

// 桌面端导航
.nav-desktop {
  @media (max-width: $breakpoint-lg) {
    display: none;
  }
  
  .nav-list {
    display: flex;
    gap: $spacing-lg;
    align-items: center;
  }
  
  .nav-item {
    position: relative;
  }
  
  .nav-link {
    display: flex;
    align-items: center;
    gap: $spacing-xs;
    padding: $spacing-sm $spacing-md;
    border-radius: $border-radius-md;
    font-weight: 500;
    transition: all $transition-base;
    position: relative;
    
    &:hover {
      color: $primary-color;
      background: rgba(102, 126, 234, 0.1);
    }
    
    &.active {
      color: $primary-color;
      background: rgba(102, 126, 234, 0.1);
      
      &::after {
        content: '';
        position: absolute;
        bottom: -2px;
        left: 50%;
        transform: translateX(-50%);
        width: 20px;
        height: 2px;
        background: $gradient-primary;
        border-radius: 1px;
      }
    }
  }
  
  .nav-icon {
    font-size: 18px;
  }
}

// 右侧操作区
.header-actions {
  display: flex;
  align-items: center;
  gap: $spacing-md;
  
  .cta-button {
    @media (max-width: $breakpoint-md) {
      display: none;
    }
  }
}

// 移动端菜单按钮
.mobile-menu-toggle {
  display: none;
  flex-direction: column;
  gap: 4px;
  padding: $spacing-sm;
  border-radius: $border-radius-sm;
  transition: all $transition-base;
  
  @media (max-width: $breakpoint-lg) {
    display: flex;
  }
  
  &:hover {
    background: rgba(102, 126, 234, 0.1);
  }
  
  .hamburger-line {
    width: 24px;
    height: 2px;
    background: $text-primary;
    border-radius: 1px;
    transition: all $transition-base;
    
    &.active {
      &:nth-child(1) {
        transform: rotate(45deg) translate(6px, 6px);
      }
      
      &:nth-child(2) {
        opacity: 0;
      }
      
      &:nth-child(3) {
        transform: rotate(-45deg) translate(6px, -6px);
      }
    }
  }
}

// 移动端导航
.nav-mobile {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  background: rgba(255, 255, 255, 0.98);
  backdrop-filter: blur(20px);
  border-top: 1px solid rgba(102, 126, 234, 0.1);
  transform: translateY(-100%);
  opacity: 0;
  visibility: hidden;
  transition: all $transition-base;
  
  @media (min-width: $breakpoint-lg) {
    display: none;
  }
  
  &.open {
    transform: translateY(0);
    opacity: 1;
    visibility: visible;
  }
  
  .nav-mobile-list {
    padding: $spacing-lg 0;
  }
  
  .nav-mobile-item {
    border-bottom: 1px solid rgba(102, 126, 234, 0.1);
    
    &:last-child {
      border-bottom: none;
    }
  }
  
  .nav-mobile-link {
    display: flex;
    align-items: center;
    gap: $spacing-md;
    padding: $spacing-lg $spacing-lg;
    font-weight: 500;
    transition: all $transition-base;
    
    &:hover {
      background: rgba(102, 126, 234, 0.05);
      color: $primary-color;
    }
    
    &.active {
      background: rgba(102, 126, 234, 0.1);
      color: $primary-color;
    }
  }
  
  .nav-mobile-icon {
    font-size: 20px;
  }
}

// 背景装饰
.header-bg-decoration {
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
    opacity: 0.1;
    
    &.decoration-circle-1 {
      width: 100px;
      height: 100px;
      top: -50px;
      right: 10%;
      animation: float 6s ease-in-out infinite;
    }
    
    &.decoration-circle-2 {
      width: 60px;
      height: 60px;
      top: 20px;
      left: 5%;
      animation: float 8s ease-in-out infinite reverse;
    }
    
    &.decoration-circle-3 {
      width: 40px;
      height: 40px;
      top: 60px;
      right: 20%;
      animation: float 10s ease-in-out infinite;
    }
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

// 响应式调整
@media (max-width: $breakpoint-md) {
  .header-content {
    padding: $spacing-sm 0;
  }
  
  .logo .logo-text {
    font-size: $font-size-lg;
  }
  
  .logo .logo-icon {
    width: 32px;
    height: 32px;
  }
}
</style>
