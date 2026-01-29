// ParticleStabilityTest.ets

import prompt from '@ohos.prompt';

type SimpleParticleOptions = ParticleOptions<
ParticleType,
ParticleUpdater,
ParticleUpdater,
ParticleUpdater,
ParticleUpdater,
ParticleUpdater,
ParticleUpdater
>;

// 创建默认配置的函数
function createDefaultConfig(count: number, emitRate: number): SimpleParticleOptions {
  return {
    emitter: {
      particle: {
        type: ParticleType.POINT,
        config: { radius: 3 },
        count: count,
        lifetime: 8000,
        lifetimeRange: 2000
      },
      emitRate: emitRate,
      shape: ParticleEmitterShape.RECTANGLE,
      position: ['0%', '0%'],
      size: ['100%', '100%'],
    },
    color: {
      range: [Color.Red, Color.Yellow],
      distributionType: DistributionType.UNIFORM
    },
    opacity: {
      range: [0.3, 1.0]
    },
    scale: {
      range: [0.5, 1.5]
    },
    velocity: {
      speed: [0.5, 2.0],
      angle: [0, 360]
    },
    acceleration: {
      speed: {
        range: [0.1, 0.5]
      },
      angle: {
        range: [0, 360]
      }
    }
  };
}

@Entry
@Component
struct ParticleStabilityTest {
  @State particleCount: number = 500; // 初始粒子数量
  @State emitRate: number = 50; // 每秒发射粒子数
  @State isRunning: boolean = true; // 控制粒子动画启停
  @State testScenario: string = 'normal'; // 测试场景
  @State animationStatus: string = '运行中';

  // 粒子配置
  @State particleConfig: SimpleParticleOptions = createDefaultConfig(500, 50);

  // 更新粒子配置
  updateParticleConfig(): void {
    try {
      this.particleConfig = createDefaultConfig(this.particleCount, this.emitRate);
    } catch (error) {
      console.error('更新粒子配置失败:', error);
      prompt.showToast({ message: '配置更新失败', duration: 2000 });
    }
  }

  // 切换运行状态
  toggleRunning(): void {
    this.isRunning = !this.isRunning;
    this.animationStatus = this.isRunning ? '运行中' : '已暂停';

    prompt.showToast({
      message: this.isRunning ? '粒子动画继续' : '粒子动画暂停',
      duration: 1000
    });
  }

  // 设置测试场景
  setTestScenario(scenario: string): void {
    this.testScenario = scenario;

    switch (scenario) {
      case 'light':
        this.particleCount = 300;
        this.emitRate = 30;
        break;
      case 'normal':
        this.particleCount = 500;
        this.emitRate = 50;
        break;
      case 'heavy':
        this.particleCount = 1000;
        this.emitRate = 100;
        break;
      case 'extreme':
        this.particleCount = 2000;
        this.emitRate = 200;
        break;
      default:
        this.particleCount = 500;
        this.emitRate = 50;
    }

    try {
      this.updateParticleConfig();
      prompt.showToast({
        message: `已切换到${this.testScenario.toUpperCase()}场景`,
        duration: 1500
      });
    } catch (error) {
      console.error('切换场景失败:', error);
      prompt.showToast({ message: '切换场景失败', duration: 2000 });
    }
  }

  // 重置到默认场景
  resetToDefault(): void {
    this.setTestScenario('normal');
    prompt.showToast({
      message: '已重置到标准场景',
      duration: 1500
    });
  }

  build() {
    Column() {
      // 标题
      Text('粒子系统稳定性测试')
        .fontSize(22)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .margin({ top: 30, bottom: 10 })

      // 测试信息面板
      Column({ space: 8 }) {
        // 测试信息
        Row() {
          Text('场景: ')
            .fontColor('#AAAAAA')
            .fontSize(14)
          Text(this.testScenario.toUpperCase())
            .fontColor(this.getScenarioColor())
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .margin({ right: 20 })

          Text('状态: ')
            .fontColor('#AAAAAA')
            .fontSize(14)
          Text(this.animationStatus)
            .fontColor(this.isRunning ? '#4CAF50' : '#FF9800')
            .fontSize(14)
        }

        // 粒子参数
        Row() {
          Text('粒子数量: ')
            .fontColor('#AAAAAA')
            .fontSize(14)
          Text(`${this.particleCount}`)
            .fontColor(this.getCountColor())
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .margin({ right: 20 })

          Text('发射速率: ')
            .fontColor('#AAAAAA')
            .fontSize(14)
          Text(`${this.emitRate}/秒`)
            .fontColor('#2196F3')
            .fontSize(14)
        }
      }
      .padding(15)
      .backgroundColor('#2A2A2A')
      .borderRadius(12)
      .margin({ bottom: 15 })
      .width('90%')

      // 粒子展示区域
      Stack() {
        // 深色背景
        Column()
          .width('100%')
          .height('100%')
          .backgroundColor('#0F1C2E')
          .borderRadius(16)

        // Particle组件
        Particle({
          particles: [this.particleConfig]
        })
          .width('100%')
          .height('100%')
          .onAppear(() => {
            console.info('Particle组件已显示');
          })
          .onDisAppear(() => {
            console.info('Particle组件已隐藏');
          })
          .onClick(() => {
            this.toggleRunning();
          })
      }
      .width('90%')
      .height(350)
      .margin({ bottom: 20 })

      // 场景选择按钮
      Column({ space: 8 }) {
        Text('测试场景选择:')
          .fontSize(16)
          .fontColor('#FFFFFF')
          .alignSelf(ItemAlign.Start)
          .margin({ left: 5, bottom: 5 })

        Row({ space: 10 }) {
          Button('轻度(300)')
            .onClick(() => this.setTestScenario('light'))
            .backgroundColor(this.testScenario === 'light' ? '#4CAF50' : '#3A3A3A')
            .fontColor(Color.White)
            .width(90)
            .height(40)

          Button('标准(500)')
            .onClick(() => this.setTestScenario('normal'))
            .backgroundColor(this.testScenario === 'normal' ? '#2196F3' : '#3A3A3A')
            .fontColor(Color.White)
            .width(90)
            .height(40)

          Button('重度(1000)')
            .onClick(() => this.setTestScenario('heavy'))
            .backgroundColor(this.testScenario === 'heavy' ? '#FF9800' : '#3A3A3A')
            .fontColor(Color.White)
            .width(90)
            .height(40)

          Button('极限(2000)')
            .onClick(() => this.setTestScenario('extreme'))
            .backgroundColor(this.testScenario === 'extreme' ? '#F44336' : '#3A3A3A')
            .fontColor(Color.White)
            .width(90)
            .height(40)
        }
      }
      .margin({ bottom: 15 })

      // 控制按钮
      Row({ space: 15 }) {
        Button(this.isRunning ? '⏸️ 暂停' : '▶️ 继续')
          .onClick(() => this.toggleRunning())
          .backgroundColor(this.isRunning ? '#F44336' : '#4CAF50')
          .fontColor(Color.White)
          .width(100)
          .height(40)

        Button('➕ 粒子+500')
          .onClick(() => {
            if (this.particleCount < 5000) {
              this.particleCount += 500;
              this.updateParticleConfig();
              prompt.showToast({
                message: `粒子数增加到${this.particleCount}`,
                duration: 1500
              });
            } else {
              prompt.showToast({
                message: '已达到最大粒子数限制',
                duration: 1500
              });
            }
          })
          .backgroundColor('#2196F3')
          .fontColor(Color.White)
          .width(110)
          .height(40)

        Button('➖ 粒子-500')
          .onClick(() => {
            if (this.particleCount > 100) {
              this.particleCount = Math.max(100, this.particleCount - 500);
              this.updateParticleConfig();
              prompt.showToast({
                message: `粒子数减少到${this.particleCount}`,
                duration: 1500
              });
            } else {
              prompt.showToast({
                message: '已达到最小粒子数限制',
                duration: 1500
              });
            }
          })
          .backgroundColor('#FF9800')
          .fontColor(Color.White)
          .width(110)
          .height(40)

        Button('🔄 重置')
          .onClick(() => this.resetToDefault())
          .backgroundColor('#9C27B0')
          .fontColor(Color.White)
          .width(80)
          .height(40)
      }
      .margin({ bottom: 20 })
      .padding(15)
      .backgroundColor('#2A2A2A')
      .borderRadius(12)
      .width('90%')

      Text('提示：点击粒子区域可以暂停/继续动画')
        .fontSize(12)
        .fontColor('#888888')
        .margin({ top: 10 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#1A1A1A')
    .alignItems(HorizontalAlign.Center)
  }

  // ========== 工具函数 ==========

  // 获取场景颜色
  private getScenarioColor(): string {
    switch (this.testScenario) {
      case 'light': return '#4CAF50';
      case 'normal': return '#2196F3';
      case 'heavy': return '#FF9800';
      case 'extreme': return '#F44336';
      default: return '#FFFFFF';
    }
  }

  // 获取粒子数量颜色
  private getCountColor(): string {
    if (this.particleCount < 500) return '#4CAF50';
    if (this.particleCount < 1000) return '#2196F3';
    if (this.particleCount < 2000) return '#FF9800';
    return '#F44336';
  }

  // 生命周期函数
  aboutToAppear(): void {
    console.info('粒子测试组件已加载');
  }

  aboutToDisappear(): void {
    console.info('粒子测试组件已卸载');
  }
}