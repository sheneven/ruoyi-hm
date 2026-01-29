/*
 * Copyright (c) 2024 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

export class CommonConstants {
  /**
   * Full percent.
   */
  static readonly FULL_PERCENT: string = '100%';
  /**
   * Font weight 500.
   */
  static readonly FONT_WEIGHT_500: number = 500;
  /**
   * Text opacity.
   */
  static readonly TEXT_OPACITY: number[] = [1, 0.4, 0.6, 0.05];
  /**
   * Window util list.
   */
  static readonly WINDOW_UTIL_LIST: string[] = ['windowUtil', 'secondWindowUtil'];
  /**
   * Default window width.
   */
  static readonly DEFAULT_WINDOW_WIDTH: number = 331;
  /**
   * Lg sidebar width.
   */
  static readonly LG_SIDEBAR_WIDTH: number = 96;
  /**
   * Two.
   */
  static readonly TWO: number = 2;
  /**
   * Three.
   */
  static readonly THREE: number = 3;
  /**
   * Four.
   */
  static readonly FOUR: number = 4;
  /**
   * Five.
   */
  static readonly FIVE: number = 5;
  /**
   * Width unit.
   */
  static readonly WIDTH_UNIT: string = 'vp';
  /**
   * Constant for screen dpi.
   */
  static readonly SCREEN_DPI_CONSTANT: number = 160;
  /**
   * Device types.
   */
  static readonly DEVICE_TYPES: string[] = ['2in1', 'tablet'];
  /**
   * Tab bar height for sm and md.
   */
  static readonly TAB_BAR_HEIGHT: number = 56;
  /**
   * Bottom rect height.
   */
  static readonly BOTTOM_RECT_HEIGHT: number = 24;
  /**
   * Bind sheet page type list.
   */
  static readonly BIND_SHEET_PAGE_TYPES: string[] = ['ShopBag', 'PayCard', 'ProductDetail', 'detailPayCard'];
  /**
   * Idle state of avPlayer.
   */
  static readonly AV_PLAYER_IDLE_STATE: string = 'idle';
  /**
   * Initialized state of avPlayer.
   */
  static readonly AV_PLAYER_INITIALIZED_STATE: string = 'initialized';
  /**
   * Prepared state of avPlayer.
   */
  static readonly AV_PLAYER_PREPARED_STATE: string = 'prepared';
  /**
   * Playing state of avPlayer.
   */
  static readonly AV_PLAYER_PLAYING_STATE: string = 'playing';
  /**
   * Pause state of avPlayer.
   */
  static readonly AV_PLAYER_PAUSED_STATE: string = 'paused';
  /**
   * Completed state of avPlayer.
   */
  static readonly AV_PLAYER_COMPLETED_STATE: string = 'completed';
  /**
   * Stopped state of avPlayer.
   */
  static readonly AV_PLAYER_STOPPED_STATE: string = 'stopped';
  /**
   * Release state of avPlayer.
   */
  static readonly AV_PLAYER_RELEASE_STATE: string = 'released';
  /**
   * Error state of avPlayer.
   */
  static readonly AV_PLAYER_ERROR_STATE: string = 'error';
  /**
   * Live video name.
   */
  static readonly LIVE_VIDEO_NAME: string = 'live.mp4';
  /**
   * Pip window util.
   */
  static readonly PIP_WINDOW_UTIL: string = 'pipWindowUtil';
  /**
   * Av player util.
   */
  static readonly AV_PLAYER_UTIL: string = 'avPlayerUtil';
}

export class ClassifyConstants {
  /**
   * Navigation list.
   */
  static readonly NAV_ROUTER_LIST: string[] =
    ['手机', '穿戴', '平板', '笔记本', '台显打印', '耳机音响', '智慧屏', '门锁路由',
      '出行车品', '数码配件', '华为服务', '数字内容', '商用终端', '华为智选', '家用电器'];
  /**
   * Shop Matrix.
   */
  static readonly SHOP_MATRIX: Array<Array<string>> = [
    ['Mate 60 Pro+', 'Mate 60', 'Mate 60 Pro', 'Mate X5'],
    ['Mate 60 Pro+', 'Mate 60', 'Mate 60 Pro', 'Mate X5', 'Mate X3', 'Mate 50', 'Mate 50 Pro', 'Mate Xs 2', 'Mate 50E',
      'Mate 50 RS'],
    ['P60 ', 'P60 Pro', 'P60 Art ', 'P50 Pro', 'P50E', 'P50 Pocket']];
  /**
   * Shop title list.
   */
  static readonly SHOP_TITLE_LIST: Array<string> = ['新品上市', 'HUAWEI Mate系列', 'HUAWEI P系列'];
  /**
   * Shop matrix image.
   */
  static readonly SHOP_MATRIX_IMAGE: Array<Array<Resource>> = [
    [$r('app.media.classify_product_1'), $r('app.media.classify_product_2'), $r('app.media.classify_product_3'),
      $r('app.media.classify_product_4')],
    [$r('app.media.classify_product_1'), $r('app.media.classify_product_2'), $r('app.media.classify_product_3'),
      $r('app.media.classify_product_4'), $r('app.media.classify_product_5'), $r('app.media.classify_product_6'),
      $r('app.media.classify_product_7'), $r('app.media.classify_product_8'), $r('app.media.classify_product_9'),
      $r('app.media.classify_product_10')],
    [$r('app.media.classify_product_11'), $r('app.media.classify_product_12'), $r('app.media.classify_product_13'),
      $r('app.media.classify_product_14'), $r('app.media.classify_product_15'), $r('app.media.classify_product_16')]];
  /**
   * Banner images.
   */
  static readonly BANNER_IMAGE: Array<Resource> = [$r('app.media.classify_banner1'), $r('app.media.classify_banner2'),
    $r('app.media.classify_banner3')];
  /**
   * Banner image scale.
   */
  static readonly BANNER_IMAGE_RATIO: number = 2.32;
  /**
   * Number of pictures displayed in the banner.
   */
  static readonly SWIPER_DISPLAY_COUNT: number[] = [1, 2, 3];
  /**
   * Interval of swiper.
   */
  static readonly SWIPER_ITEM_SPACE: number[] = [0, 12, 16];
  /**
   * Interval of swiper.
   */
  static readonly SWIPER_DIVIDER_WIDTH: string = '2vp';
  /**
   * Input prompt.
   */
  static readonly INPUT_PROMPT_STRING: string = '搜索';
  /**
   * Grid row gutters.
   */
  static readonly GRID_ROW_GUTTERS: number[] = [24, 8, 16, 12];
  /**
   * Page info list.
   */
  static readonly PAGE_INFO_LIST: string[] = ['liveHome', 'moreDetail', 'productHome'];
}

export class DetailConstants {
  /**
   * Living.
   */
  static readonly LIVING: string = '直播中';
  /**
   * Product detail resources.
   */
  static readonly PRODUCT_DETAIL_RESOURCES: Resource[] = [$r('app.media.product_detail_1'),
    $r('app.media.product_detail_2'), $r('app.media.product_detail_2'), $r('app.media.product_detail_2'),
    $r('app.media.product_detail_3')];
  /**
   * Product small resources.
   */
  static readonly PRODUCT_SMALL_RESOURCES: Resource[] = [$r('app.media.product_small_1'),
    $r('app.media.product_small_2'), $r('app.media.product_small_2'), $r('app.media.product_small_2'),
    $r('app.media.product_small_3')];
  /**
   * Gradient color list.
   */
  static readonly GRADIENT_COLORS: string[] = ['#FF6354', '#CF0A2C', '#FAE8E0', '#FFC9C9'];
  /**
   * Product color selection.
   */
  static readonly PRODUCT_COLOR_SELECTION: Resource[] = [$r('app.media.product_small_1'),
    $r('app.media.product_small_2'), $r('app.media.product_small_3')];
  /**
   * Recommended config products.
   */
  static readonly RECOMMENDED_CONFIG_PRODUCTS: Resource[] = [$r('app.media.recommended_config_1'),
    $r('app.media.recommended_config_2'), $r('app.media.recommended_config_3'), $r('app.media.recommended_config_4')];
  /**
   * Param string list.
   */
  static readonly PARAM_STRING_LIST: string[] = ['shoppingBag', 'customerService'];
  /**
   * Customer service contents.
   */
  static readonly CUSTOMER_SERVICE_CONTENTS: string[] = ['华为官方旗舰店', '￥12999', '￥13999', '购买',
    'HUAWEI Mate X5 12GB+512GB 幻影紫 超轻薄四曲折叠 超高清高分辨率临境双屏 超智慧灵犀通信',
    '您好！想咨询一下今年秋季最新发布的手机～',
    '您好，智能客服助手为您服务！',
    '欢迎光临华为官方商城，为提升服务质量，您的咨询可能会被记录。目前店铺客服数量较少，建议您优先通过商品详情页或华为官网获取商品信息，若智能客服无法解决您的问题，您可以输入“人工”联系人工客服。感谢您的理解和支持～'];
  /**
   * Product color list.
   */
  static readonly COLOR_SELECT_NAME_LIST: string[] = ['幻影紫', '羽砂黑', '羽砂白', '青山黛'];
  /**
   * Product name list.
   */
  static readonly CAPACITY_SELECT_NAME_LIST: string[] = ['12GB+512GB', '12GB+1T'];
  /**
   * Product type list.
   */
  static readonly TYPE_SELECT_NAME_LIST: string[] = ['官方标配'];
  /**
   * Product select type list.
   */
  static readonly SELECT_NAME_LIST: string[] = ['机身颜色', '储存容量', '套餐类型'];
  /**
   * Product image list.
   */
  static readonly COLOR_SELECT_IMAGE_LIST: Resource[] = [$r('app.media.pay_product_1'),
    $r('app.media.pay_product_2'), $r('app.media.pay_product_3'), $r('app.media.pay_product_4')];
  /**
   * Button names.
   */
  static readonly BUTTON_NAMES: string[] = ['加入购物袋', '购买'];
  /**
   * Pay address and contact.
   */
  static readonly PAY_INFO: string[] =
    ['XXXX大道XXXXX楼XX单元XX号', '联系人  +8610000000000', '华为钱包支付', '立即支付'];
  /**
   * Product config list.
   */
  static readonly PRODUCT_CONFIG_NAMES: string[] = ['已选', '幻影紫·512GB·现货速发', '搭配', '推荐', '回收',
    '高价回收送多重新补贴', '满48元包邮', '由华为终端提供商品、发货开票及售后服务'];
  /**
   * User comment list.
   */
  static readonly USER_COMMENT_NAMES: string[] = ['用户评价（1500+）', '最热门77', '有内容858', '有图217', '几**********',
    '华为手机续航很好，拍照清晰，运行畅快，功能也很强大，关键是颜值出众，非常值得推荐！', '全部评价',
    '曜金黑，256GB，现货速发'];
  /**
   * List space.
   */
  static readonly PRODUCT_CONFIG_LIST_SPACE: number = 12;
  /**
   * Y position of live row.
   */
  static readonly LIVE_ROW_Y_POSITION: number = 12;
  /**
   * Live stack aspect ratio.
   */
  static readonly LIVE_STACK_ASPECT_RATIO: number[] = [1.2, 2.2];
  /**
   * Picture number.
   */
  static readonly PICTURE_INDICATOR: string[] = ['/5', '3D', '机型对比'];
  /**
   * Picture list space list.
   */
  static readonly PICTURE_LIST_SPACES: string[] = ['8vp', '12vp', '16vp'];
  /**
   * Product discount name list.
   */
  static readonly PRODUCT_DISCOUNT_NAMES: string[] = ['【现货速发】HUAWEI Mate X5 12GB+512GB 幻影紫',
    '【华为超级新品季】1.限量买赠价值299元智能视窗保护套 2.学生认证优惠100元（下拉了了解详情）3.以旧换新至高补贴500元｜更多甄选手机点击了解>>超清临镜双屏｜超轻薄四曲折叠',
    'Mate X5:', '限量赠无限耳机活力版'];
  /**
   * Product price name list.
   */
  static readonly PRODUCT_PRICE_NAMES: string[] = ['￥', '12999', '￥13999', '距离结束还剩', '07', ':', '14', ':', '50',
    '最高可享12期0分期利息', '精品', '限时直降800元', '以旧换新补贴', '优惠', '广东 深圳市 龙岗区', '现货'];
  /**
   * 80 percent.
   */
  static readonly EIGHTY_PERCENT: string = '80%';
  /**
   * Comments list.
   */
  static readonly COMMENTS_LIST: number[] = [1, 2];
  /**
   * Navigation id.
   */
  static readonly NAVIGATION_ID: string = 'navId';
}

export class HomeConstants {
  /**
   * Footer tab topics.
   */
  static readonly FOOTER_TOPIC_LIST: string[] = ['首页', '分类', '发现', '购物袋', '我的'];
  /**
   * Footer topic icons.
   */
  static readonly FOOTER_TOPIC_ICONS: Resource[] = [$r('app.media.tab_home'), $r('app.media.tab_classification'),
    $r('app.media.tab_discovery'), $r('app.media.tab_shopping_bag'), $r('app.media.tab_mine')];
  /**
   * Footer topic icons.
   */
  static readonly FOOTER_TOPIC_ICONS_SELECTED: Resource[] = [$r('app.media.tab_home_selected'),
    $r('app.media.tab_classification_selected'), $r('app.media.tab_discovery_selected'),
    $r('app.media.tab_shopping_bag_selected'), $r('app.media.tab_mine_selected')];
  /**
   * Top bar text list.
   */
  static readonly TOP_BAR_TEXTS: string[] = ['华为', 'AITO汽车', '华为智选', '生态周边'];
  /**
   * Search placeholder.
   */
  static readonly SEARCH_PLACEHOLDER: string = '搜索...';
  /**
   * Recommended product list.
   */
  static readonly RECOMMENDED_PRODUCTS: Resource[] = [$r('app.media.recommended_product_1'),
    $r('app.media.recommended_product_2'), $r('app.media.recommended_product_3'),
    $r('app.media.recommended_product_4')];
  /**
   * Recommended product is living list.
   */
  static readonly RECOMMENDED_PRODUCT_LIVING: boolean[] = [true, false, true, false];
  /**
   * Good categories.
   */
  static readonly GOOD_CATEGORIES: string[] =
    ['智慧办公', '智慧家居', '华为手机', '影音娱乐', '运动健康', 'AITO汽车', '华为智选',
      '鸿蒙智联', '企业商用', '全屋智能'];
  /**
   * Good category images.
   */
  static readonly GOOD_CATEGORY_IMG: Resource[] = [$r('app.media.categories_1'), $r('app.media.categories_2'),
    $r('app.media.categories_3'), $r('app.media.categories_4'), $r('app.media.categories_5'),
    $r('app.media.categories_6'), $r('app.media.categories_7'), $r('app.media.categories_8'),
    $r('app.media.categories_9'), $r('app.media.categories_10')];
  /**
   * Category list space list.
   */
  static readonly CATEGORY_LIST_SPACES: string[] = ['0', '36vp', '72vp'];
  /**
   * Category divider stroke width.
   */
  static readonly CATEGORY_DIVIDER_STROKE_WIDTH: string = '4vp';
  /**
   * Category list item width list.
   */
  static readonly CATEGORY_LIST_ITEM_WIDTHS: string[] = ['20%', '64vp', '68vp'];
  /**
   * Recommended product item space list.
   */
  static readonly RECOMMENDED_PRODUCT_ITEM_SPACES: string[] = ['16vp', '12vp'];
  /**
   * Recommended product view margin list.
   */
  static readonly RECOMMENDED_PRODUCT_VIEW_SPACES: number[] = [12, 16, 24, 32];
  /**
   * Welfare products.
   */
  static readonly WELFARE_PRODUCTS: string[] = ['1299', '899', '599', '2499', '6988', '1799', '988', '6999'];
  /**
   * Welfare product images.
   */
  static readonly WELFARE_PRODUCT_IMG: Resource[] = [$r('app.media.welfare_product_1'),
    $r('app.media.welfare_product_2'), $r('app.media.welfare_product_3'), $r('app.media.welfare_product_4'),
    $r('app.media.welfare_product_5'), $r('app.media.welfare_product_6'), $r('app.media.welfare_product_7'),
    $r('app.media.welfare_product_8')];
  /**
   * Price unit.
   */
  static readonly PRICE_UNIT: string[] = ['￥', '起'];
  /**
   * Home title list.
   */
  static readonly HOME_TITLES: string[] = ['福利专区', '甄选推荐', '限时秒杀'];
  /**
   * Home button text list.
   */
  static readonly BUTTON_TEXTS: string[] = ['立即领券', '立即购买'];
  /**
   * Welfare tip text.
   */
  static readonly TIP_TEXTS: string[] = ['用券价', '更多', '新品'];
  /**
   * Gradient color list.
   */
  static readonly GRADIENT_COLORS: string[] = ['#4DEDAA68', '#33FFE9C1', '#FF6354', '#EA1559'];
  /**
   * Section product image list.
   */
  static readonly SECTION_PRODUCT_IMAGES: Resource[] = [$r('app.media.section_product_1'),
    $r('app.media.section_product_2'), $r('app.media.section_product_3'), $r('app.media.section_product_4'),
    $r('app.media.section_product_5')];
  /**
   * Section products title list.
   */
  static readonly SECTION_PRODUCTS_TITLES: string[][] = [['MateBook X Pro 12代'], ['HUAWEI Mate 50', '新品'],
    ['Sound X NEW'], ['HUAWEI MatePad Air'], ['HUAWEI MateBook 14s']];
  /**
   * Section products info list.
   */
  static readonly SECTION_PRODUCTS_INFO: string[] = ['', '北斗卫星消息 | 低电量应急模式', '',
    '144Hz高割全面屏', '32GB大内存 | 13代酷睿处理器 | 超级终端'];
  /**
   * Section products price list.
   */
  static readonly SECTION_PRODUCTS_PRICES: string[] = ['￥10999', '￥4999', '￥2499', '￥2599', '￥8399'];
  /**
   * Section products feature list.
   */
  static readonly SECTION_PRODUCTS_FEATURES: string[][] =
    [['V1-V5优惠400元/12期免息'], ['新一代直屏旗舰机'], ['最高省100'],
      ['限时直降300'], ['最高省300']];
  /**
   * Section products comment list.
   */
  static readonly SECTION_PRODUCTS_COMMENTS: string = '2571人评论 95%好评';
  /**
   * Welfare grid column gutter list.
   */
  static readonly WELFARE_GRID_COL_GUTTERS: number[] = [10, 12, 8, 4];
  /**
   * Selection image aspect ratio.
   */
  static readonly SELECTION_IMG_ASPECT_RATIO: number = 1.29;
  /**
   * Flash sale product image list.
   */
  static readonly FLASH_SALE_PRODUCT_IMAGES: Resource[] = [$r('app.media.flash_sale_product_1'),
    $r('app.media.flash_sale_product_2'), $r('app.media.flash_sale_product_3'), $r('app.media.flash_sale_product_4'),
    $r('app.media.flash_sale_product_4'), $r('app.media.flash_sale_product_4')];
  /**
   * Flash sale product title list.
   */
  static readonly FLASH_SALE_PRODUCT_TITLES: string[][] = [['HUAWEI Mate 50'], ['Mate Xs 2'],
    ['HUAWEI nova \u200B1\u200B0', '热销爆款'], ['MateBook E Go', '新品上市'], ['MateBook E Go', '新品上市'],
    ['MateBook E Go', '新品上市']];
  /**
   * Flash sale product info list.
   */
  static readonly FLASH_SALE_PRODUCT_INFO: string[] = ['北斗卫星消息 | 低电量应急模式', '超轻薄 | 超平整 | 超可靠',
    '前置6000万超广角镜头', '2.5K高刷护眼屏 | 轻薄长续航', '2.5K高刷护眼屏 | 轻薄长续航',
    '2.5K高刷护眼屏 | 轻薄长续航'];
  /**
   * Flash sale product feature list.
   */
  static readonly FLASH_SALE_PRODUCT_FEATURES: string[][] = [['新一代直屏旗舰机', '赠积分'], ['限时享6期免息'],
    ['V1-V5优惠100 | 赠经典耳机'], ['性能版新品预定立省200'], ['性能版新品预定立省200'], ['性能版新品预定立省200']];
  /**
   * Flash sale product price list.
   */
  static readonly FLASH_SALE_PRODUCT_PRICES: string[] = ['￥4999', '￥9999', '￥2949', '￥4899', '￥4899', '￥4899'];
  /**
   * Flash sale original price list.
   */
  static readonly FLASH_SALE_PRODUCT_ORIGINAL_PRICES: string[] = ['￥5488', '', '￥2999', '￥4999', '￥4999', '￥4999'];
  /**
   * Flash sale image percent.
   */
  static readonly FLASH_SALE_IMAGE_PERCENT: number[] = [0.41, 0.44];
  /**
   * Flash sale introduction column height.
   */
  static readonly FLASH_SALE_INTRO_COL_HEIGHT: number = 134;
  /**
   * Home header list spaces.
   */
  static readonly HOME_HEADER_LIST_SPACES: number[] = [14, 16, 32];
  /**
   * Nine.
   */
  static readonly NINE: number = 9;
}

export class ShoppingBagConstants {
  /**
   * Product names.
   */
  static readonly PRODUCT_NAME_LIST:string[] = ['HUAWEI Mate 50 Pro 256GB 冰霜银（昆仑玻璃）',
    'HUAWEI Mate 60 12GB+1TB 雅丹黑（官方标配）', '【现货速发】HUAWEI Mate X5 12GB+512GB 幻影紫',
    'HUAWEI Mate 50 Pro 256GB 冰霜银（昆仑玻璃）'];

  /**
   * Product types.
   */
  static readonly PRODUCT_TYPE_LIST:string[] = ['冰霜银（昆仑玻璃）256GB 官方标配（含充电套装），现货速发',
    '雅丹黑，12GB+1TB，官方标配（含充电套装），可提前预定', '幻影紫，512GB+12GB，官方标配（含充电套装），现货速发',
    '冰霜银（昆仑玻璃）256GB 官方标配（含充电套装），现货速发'];

  /**
   * Product images.
   */
  static readonly PRODUCT_IMAGE_LIST:Resource[] = [$r('app.media.shopping_card_1'),
    $r('app.media.shopping_card_2'), $r('app.media.shopping_card_3'), $r('app.media.shopping_card_1')];

  /**
   * Product preferential list.
   */
  static readonly PRODUCT_PREFERENTIALList_LIST:Array<Array<string>> = [['0分期利息', '限时特惠'], ['新一代直屏旗舰机',
    '赠积分'], ['0分期利息','赠积分'], ['0分期利息', '限时特惠']];

  /**
   * Product price list.
   */
  static readonly PRODUCT_PRICE_LIST:number[] = [6199, 6999, 6099, 6199];

  /**
   * Product original price list.
   */
  static readonly PRODUCT_ORIGINAL_PRICE_LIST:number[] = [6999, -1, 6999, 6999];

  /**
   * Product present list.
   */
  static readonly PRODUCT_PRESENT_LIST:string[] = ['HUAWEI FreeLace 无限耳机 …', 'HUAWEI Mate 60 环闪保护壳（黑色）',
    'HUAWEI Mate 50 环闪保护壳（银色）', 'HUAWEI FreeLace 无限耳机 …'];

  /**
   * Product service list.
   */
  static readonly PRODUCT_SERVICE_LIST:string[] = ['无忧服务', '无忧服务', '无忧服务', '无忧服务'];

  /**
   * Preference details title.
   */
  static readonly PREFERENCE_DETAILS_TITLE:string[] = ['商品总价', '活动优惠', '优惠券', '共优惠', '合计'];

  /**
   * Preference details price.
   */
  static readonly PREFERENCE_DETAILS_PRICE:string[] = ['13999', '-800', '-200', '-1000', '12999'];

  /**
   * Shopping bag layout weight list.
   */
  static readonly SHOPPING_BAG_LAYOUT_WEIGHTS: number[] = [35, 24];

  /**
   * Shopping bag titles.
   */
  static readonly SHOPPING_BAG_TITLES: string[] = ['购物袋', '管理', '华为官方旗舰店'];

  /**
   * Shopping discount title list.
   */
  static readonly SHOPPING_DISCOUNT_TITLES: string[] = ['优惠明细', '实际优惠金额请以下单页面为准', '配送', '标注配送',
    '商品总价', '电子普通发票-个人'];

  /**
   * Shopping card foot title list.
   */
  static readonly SHOPPING_CARD_FOOT_TITLES: string[] = ['全选', '总计：', '￥', '1299', '已优惠 ￥1000', '领券结算(1)'];

  /**
   * Shopping card name list.
   */
  static readonly SHOPPING_CARD_NAMES: string[] = ['￥', '-', '1', '+', '【赠品】', '【服务】'];
}

export class LiveConstants {
  /**
   * Live product image list.
   */
  static readonly LIVE_PRODUCT_IMAGE_LIST: Resource[] = [$r('app.media.live_product_1'), $r('app.media.live_product_2'),
    $r('app.media.live_product_3'), $r('app.media.live_product_4'), $r('app.media.live_product_5'),
    $r('app.media.live_product_6'), $r('app.media.live_product_7'), $r('app.media.live_product_8')];

  /**
   * Live product name list.
   */
  static readonly LIVE_PRODUCT_NAME_LIST: string[] = ['HUAWEI Mate 60 Pro', 'XXXXXXXXXXX', 'XXXXXXXXXXX', 'XXXXXXXXXXX',
    'XXXXXXXXXXX','XXXXXXXXXXX','XXXXXXXXXXX','XXXXXXXXXXX'];

  /**
   * Live product price list.
   */
  static readonly LIVE_PRODUCT_PRICE_LIST: string[] = ['￥ 6999', 'XXXX', 'XXXX', 'XXXX', 'XXXX', 'XXXX', 'XXXX','XXXX'];

  /**
   * Shop car product image list.
   */
  static readonly SHOP_CAR_PRODUCT_IMAGE_LIST: Resource[] = [$r('app.media.live_bag_product_1'),
    $r('app.media.live_bag_product_2'), $r('app.media.live_bag_product_3'), $r('app.media.live_bag_product_4')];

  /**
   * Shop car product name list.
   */
  static readonly SHOP_CAR_PRODUCT_NAME_LIST: string[] = ['HUAWEI Mate 60 Pro', 'Mate Xs 2', 'MateBook E Go',
    'HUAWEI Mate 50'];

  /**
   * Shop car product remark list.
   */
  static readonly SHOP_CAR_PRODUCT_REMARK_LIST: string[] = ['北斗卫星消息｜低电量应急模式', '超轻薄｜超平整｜超可靠',
    '2.5K高刷护眼屏｜轻薄长续航', '北斗卫星消息｜低电量应急模式'];

  /**
   * Shop car product discounts list.
   */
  static readonly SHOP_CAR_PRODUCT_DISCOUNTS_LIST: string[][] = [['赠积分', '新一代直屏旗舰机'], ['新一代直屏旗舰机'],
    ['性能版新品预定立省200'], ['赠积分', '新一代直屏旗舰机']];

  /**
   * Shop car product price list.
   */
  static readonly SHOP_CAR_PRODUCT_PRICE_LIST: number[] = [6999, 9999, 4899, 4999];

  /**
   * Shop car icon resources.
   */
  static readonly SHOP_CAR_ICON_RESOURCES: Resource[] = [$r('app.media.icon_bag'), $r('app.media.icon_search'),
    $r('app.media.icon_order')];

  /**
   * Shop car icon names.
   */
  static readonly SHOP_CAR_ICON_NAMES: string[] = ['购物袋', '搜索', '订单'];

  /**
   * Shop car tab list.
   */
  static readonly SHOP_CAR_TABS: string[] = ['全部', '手机', '平板', '笔记本', '手表', '耳机'];

  /**
   * Live Comments.
   */
  static readonly LIVE_COMMENTS_LIST: string[] = ['远见卓识，智见万象。华为Mate60 Pro系列新品发布精彩回顾。',
    '123XXXXXX发表评论发表评论发表评论发表评论！', '恭喜123XXXXXX获得官方秒杀优惠！'];

  /**
   * Comments layout weight.
   */
  static readonly COMMENTS_WIDTH: string[] = ['228vp', '400vp', '290vp']

  /**
   * Shopping list interval.
   */
  static readonly SHOPPING_LIST_SPACE: string[] = ['12vp', '10vp'];

  /**
   * Currency symbol.
   */
  static readonly CURRENCY_SYMBOL: string = "￥ ";

  /**
   * Eight.
   */
  static readonly EIGHT: number = 8;

  /**
   * Ninety percent.
   */
  static readonly NINETY_PERCENT: string = '90%';

  /**
   * Pay button text.
   */
  static readonly PAY_BUTTON_TEXT: string = '立即购买';

  /**
   * X component params.
   */
  static readonly X_COMPONENT_PARAMS: string[] = ['live', 'surface'];

  /**
   * X component aspect ratio.
   */
  static readonly X_COMPONENT_ASPECT_RATIO: number = 0.56;
}