# Vault操作手册
# 结构说明
- daily/：每日笔记，按YYYY-MM-DD命名
- notes/：知识笔记，扁平存放，靠标签和链接分类
- projects/：进行中的项目，一个项目一个子文件夹
- archive/：已完成的项目和过时笔记
# frontmatter规范
每条笔记必须包含：title, tags, created, type, summary
type取值：fleeting / literature / permanent
# 术语表
- 统一用「RAG」，不用「检索增强生成」
- 统一用「LLM」，不用「大模型」
- 统一用「vault」，不用「知识库」
# 操作规则
- notes/下的文件是我的原始笔记，未经确认不要修改内容
- 可以修改frontmatter（补充缺失的tags、summary等）
- 新建笔记时必须包含完整frontmatter
- 项目完成后移入archive/
- Output每次新建一个笔记时，同时更新相应Vault的Index文件
