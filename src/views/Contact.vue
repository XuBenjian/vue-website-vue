<template>
  <div class="contact">
    <!-- 页面头部 -->
    <section class="page-header">
      <div class="container">
        <h1 class="page-title">联系我们</h1>
        <p class="page-subtitle">让我们一起讨论您的项目需求</p>
      </div>
    </section>

    <!-- 联系信息 -->
    <section class="contact-info">
      <div class="container">
        <div class="info-grid">
          <div class="info-card">
            <div class="info-icon">
              <el-icon size="48" color="#667eea">
                <Location />
              </el-icon>
            </div>
            <h3>公司地址</h3>
            <p>北京市朝阳区科技园区<br>创新大厦 15 层</p>
          </div>
          
          <div class="info-card">
            <div class="info-icon">
              <el-icon size="48" color="#764ba2">
                <Phone />
              </el-icon>
            </div>
            <h3>联系电话</h3>
            <p>400-888-8888<br>+86 138-8888-8888</p>
          </div>
          
          <div class="info-card">
            <div class="info-icon">
              <el-icon size="48" color="#f093fb">
                <Message />
              </el-icon>
            </div>
            <h3>邮箱地址</h3>
            <p>info@vuetech.com<br>support@vuetech.com</p>
          </div>
          
          <div class="info-card">
            <div class="info-icon">
              <el-icon size="48" color="#4ade80">
                <Clock />
              </el-icon>
            </div>
            <h3>工作时间</h3>
            <p>周一至周五: 9:00-18:00<br>周六: 9:00-12:00</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 联系表单 -->
    <section class="contact-form">
      <div class="container">
        <div class="form-container">
          <div class="form-header">
            <h2>发送消息</h2>
            <p>填写下面的表单，我们会尽快与您联系</p>
          </div>
          
          <el-form 
            ref="contactFormRef"
            :model="contactForm"
            :rules="formRules"
            label-width="100px"
            class="contact-form-el"
          >
            <el-row :gutter="24">
              <el-col :span="12">
                <el-form-item label="姓名" prop="name">
                  <el-input 
                    v-model="contactForm.name"
                    placeholder="请输入您的姓名"
                    size="large"
                  />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="公司" prop="company">
                  <el-input 
                    v-model="contactForm.company"
                    placeholder="请输入您的公司名称"
                    size="large"
                  />
                </el-form-item>
              </el-col>
            </el-row>
            
            <el-row :gutter="24">
              <el-col :span="12">
                <el-form-item label="邮箱" prop="email">
                  <el-input 
                    v-model="contactForm.email"
                    placeholder="请输入您的邮箱地址"
                    size="large"
                  />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="电话" prop="phone">
                  <el-input 
                    v-model="contactForm.phone"
                    placeholder="请输入您的联系电话"
                    size="large"
                  />
                </el-form-item>
              </el-col>
            </el-row>
            
            <el-form-item label="项目类型" prop="projectType">
              <el-select 
                v-model="contactForm.projectType"
                placeholder="请选择项目类型"
                size="large"
                style="width: 100%"
              >
                <el-option label="Web 应用开发" value="web" />
                <el-option label="移动应用开发" value="mobile" />
                <el-option label="企业系统开发" value="enterprise" />
                <el-option label="数据可视化" value="data" />
                <el-option label="AI 解决方案" value="ai" />
                <el-option label="其他" value="other" />
              </el-select>
            </el-form-item>
            
            <el-form-item label="预算范围" prop="budget">
              <el-select 
                v-model="contactForm.budget"
                placeholder="请选择预算范围"
                size="large"
                style="width: 100%"
              >
                <el-option label="10万以下" value="under-100k" />
                <el-option label="10-50万" value="100k-500k" />
                <el-option label="50-100万" value="500k-1m" />
                <el-option label="100万以上" value="over-1m" />
                <el-option label="待定" value="undecided" />
              </el-select>
            </el-form-item>
            
            <el-form-item label="项目描述" prop="description">
              <el-input 
                v-model="contactForm.description"
                type="textarea"
                :rows="6"
                placeholder="请详细描述您的项目需求、目标和期望..."
                size="large"
              />
            </el-form-item>
            
            <el-form-item>
              <el-button 
                type="primary" 
                size="large" 
                @click="submitForm"
                :loading="submitting"
                style="width: 200px"
              >
                发送消息
              </el-button>
            </el-form-item>
          </el-form>
        </div>
      </div>
    </section>

    <!-- 地图区域 -->
    <section class="map-section">
      <div class="container">
        <h2 class="section-title">我们的位置</h2>
        <div class="map-container">
          <div class="map-placeholder">
            <el-icon size="80" color="#667eea">
              <Location />
            </el-icon>
            <h3>地图加载中...</h3>
            <p>这里将显示公司位置的地图</p>
          </div>
        </div>
      </div>
    </section>

    <!-- FAQ 区域 -->
    <section class="faq-section">
      <div class="container">
        <h2 class="section-title">常见问题</h2>
        <div class="faq-container">
          <el-collapse v-model="activeNames">
            <el-collapse-item 
              v-for="faq in faqs" 
              :key="faq.id"
              :title="faq.question"
              :name="faq.id"
            >
              <p>{{ faq.answer }}</p>
            </el-collapse-item>
          </el-collapse>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { ElMessage, type FormInstance, type FormRules } from 'element-plus'
import { Location, Phone, Message, Clock } from '@element-plus/icons-vue'

// 表单引用
const contactFormRef = ref<FormInstance>()

// 表单数据
const contactForm = reactive({
  name: '',
  company: '',
  email: '',
  phone: '',
  projectType: '',
  budget: '',
  description: ''
})

// 表单验证规则
const formRules: FormRules = {
  name: [
    { required: true, message: '请输入姓名', trigger: 'blur' },
    { min: 2, max: 20, message: '姓名长度在 2 到 20 个字符', trigger: 'blur' }
  ],
  company: [
    { required: true, message: '请输入公司名称', trigger: 'blur' }
  ],
  email: [
    { required: true, message: '请输入邮箱地址', trigger: 'blur' },
    { type: 'email', message: '请输入正确的邮箱格式', trigger: 'blur' }
  ],
  phone: [
    { required: true, message: '请输入联系电话', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
  ],
  projectType: [
    { required: true, message: '请选择项目类型', trigger: 'change' }
  ],
  budget: [
    { required: true, message: '请选择预算范围', trigger: 'change' }
  ],
  description: [
    { required: true, message: '请输入项目描述', trigger: 'blur' },
    { min: 10, max: 1000, message: '项目描述长度在 10 到 1000 个字符', trigger: 'blur' }
  ]
}

// FAQ 数据
const faqs = [
  {
    id: 1,
    question: '项目开发周期一般是多久？',
    answer: '项目开发周期取决于项目的复杂度和规模。一般小型项目需要 1-3 个月，中型项目需要 3-6 个月，大型项目可能需要 6 个月以上。我们会在项目启动前提供详细的时间规划。'
  },
  {
    id: 2,
    question: '你们提供哪些售后服务？',
    answer: '我们提供全面的售后服务，包括系统维护、技术支持、功能更新、性能优化等。根据项目需求，我们可以提供 1-3 年的免费维护服务，以及长期的付费维护服务。'
  },
  {
    id: 3,
    question: '如何保证项目质量？',
    answer: '我们采用严格的项目管理流程和代码审查制度，每个阶段都有质量检查点。同时，我们使用自动化测试工具，确保代码质量和系统稳定性。项目交付前会进行全面的测试和验收。'
  },
  {
    id: 4,
    question: '支持哪些技术栈？',
    answer: '我们支持主流的前端技术栈（Vue、React、Angular），后端技术栈（Node.js、Python、Java、.NET），以及移动端开发（Flutter、React Native）。我们会根据项目需求选择最适合的技术方案。'
  },
  {
    id: 5,
    question: '项目费用如何计算？',
    answer: '项目费用主要根据项目复杂度、开发周期、团队规模等因素确定。我们会提供详细的报价方案，包括开发费用、维护费用等。我们也提供灵活的付费方式，可以分期付款。'
  }
]

// 响应式数据
const submitting = ref(false)
const activeNames = ref(['1'])

// 提交表单
const submitForm = async () => {
  if (!contactFormRef.value) return
  
  try {
    await contactFormRef.value.validate()
    submitting.value = true
    
    // 模拟提交
    await new Promise(resolve => setTimeout(resolve, 2000))
    
    ElMessage.success('消息发送成功！我们会尽快与您联系。')
    
    // 重置表单
    contactFormRef.value.resetFields()
    
  } catch (error) {
    console.error('表单验证失败:', error)
  } finally {
    submitting.value = false
  }
}
</script>

<style lang="scss" scoped>
.contact {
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

// 联系信息
.contact-info {
  padding: $spacing-2xl * 2 0;
  
  .info-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: $spacing-xl;
    
    .info-card {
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
      
      .info-icon {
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

// 联系表单
.contact-form {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .form-container {
    max-width: 800px;
    margin: 0 auto;
    background: white;
    padding: $spacing-2xl;
    border-radius: $border-radius-xl;
    box-shadow: $shadow-lg;
    
    .form-header {
      text-align: center;
      margin-bottom: $spacing-2xl;
      
      h2 {
        font-size: $font-size-3xl;
        font-weight: 700;
        margin-bottom: $spacing-md;
        color: $text-primary;
      }
      
      p {
        font-size: $font-size-lg;
        color: $text-secondary;
      }
    }
    
    .contact-form-el {
      :deep(.el-form-item__label) {
        font-weight: 600;
        color: $text-primary;
      }
      
      :deep(.el-input__wrapper) {
        border-radius: $border-radius-md;
      }
      
      :deep(.el-textarea__inner) {
        border-radius: $border-radius-md;
      }
      
      :deep(.el-select) {
        width: 100%;
      }
    }
  }
}

// 地图区域
.map-section {
  padding: $spacing-2xl * 2 0;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-2xl;
    color: $text-primary;
  }
  
  .map-container {
    .map-placeholder {
      height: 400px;
      background: $bg-secondary;
      border-radius: $border-radius-lg;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      color: $text-secondary;
      
      h3 {
        margin: $spacing-md 0;
        color: $text-primary;
      }
    }
  }
}

// FAQ 区域
.faq-section {
  padding: $spacing-2xl * 2 0;
  background: $bg-secondary;
  
  .section-title {
    text-align: center;
    font-size: $font-size-3xl;
    font-weight: 700;
    margin-bottom: $spacing-2xl;
    color: $text-primary;
  }
  
  .faq-container {
    max-width: 800px;
    margin: 0 auto;
    
    :deep(.el-collapse) {
      background: white;
      border-radius: $border-radius-lg;
      overflow: hidden;
      box-shadow: $shadow-md;
      
      .el-collapse-item__header {
        font-size: $font-size-lg;
        font-weight: 600;
        color: $text-primary;
        padding: $spacing-lg $spacing-xl;
        border-bottom: 1px solid $bg-secondary;
        
        &:hover {
          color: $primary-color;
        }
      }
      
      .el-collapse-item__content {
        padding: $spacing-lg $spacing-xl;
        color: $text-secondary;
        line-height: 1.6;
      }
    }
  }
}

// 响应式调整
@media (max-width: $breakpoint-md) {
  .form-container {
    padding: $spacing-xl !important;
    margin: 0 $spacing-md;
  }
  
  .info-grid {
    grid-template-columns: 1fr !important;
  }
}
</style>
