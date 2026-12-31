suppressMessages(library(ggplot2))
suppressMessages(library(openxlsx))
suppressMessages(library(RColorBrewer))
suppressMessages(library(scales))
suppressMessages(library(ggsci))
suppressMessages(library(data.table))
suppressMessages(library(tibble))
suppressMessages(library(stringr))
suppressMessages(library(dplyr))
suppressMessages(library(ggpubr))
suppressMessages(library(tidyverse))
suppressMessages(library(ggthemes))
suppressMessages(library(patchwork))
suppressMessages(library(readxl))
suppressMessages(library(pheatmap))

#=======D heatmap=========
setwd('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/heatmap')
dat <- read.xlsx('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/heatmap/ori2.xlsx')
head(dat)
dat <- dat %>%
  tibble::column_to_rownames('Compound.Name.(nmol/g.protein)')
keymeta <- c(
  "Succinic acid",
  "3-Hydroxybutyric acid",
  "Orotic acid",
  "Glutathione",
  "Uridine diphosphate glucose",
  "Alanine",
  "L-Lactic acid",
  "Glycine",
  "Cytosine",
  "Hypoxanthine",
  "Sedoheptulose 7-phosphate",
  "Lysine",
  "Tryptophan",
  "Histidine",
  "Asparagine",
  "Nicotinamide riboside",
  "Adenosine 5'-diphosphoribose",
  "Uridine 5'-monophosphate",
  "2-Ketobutyric acid",
  "Trehalose-6-phosphate"
)
mat <- dat[keymeta, ]
mat <- as.matrix(mat)
sample_group <- data.frame(
  Group = factor(c("Ctrl","Ctrl","Ctrl","PLC","PLC","PLC"))
)
rownames(sample_group) <- colnames(mat)
ann_colors <- list(
  Group = c(Ctrl = "#ee1f24", PLC = "#0066ff")
)
p <- pheatmap(
  mat,
  annotation_col = sample_group,
  annotation_colors = ann_colors,
  scale = "row",
  color = colorRampPalette(c("#0000cc", "#ffffff", "#cc0000"))(100),
  show_rownames = TRUE,
  show_colnames = FALSE,
  cluster_rows = TRUE,
  cluster_cols = FALSE,
  treeheight_row = 20,
  treeheight_col = 0,
  main = "",
  border_color = NA,
  fontsize_row = 9,
  cellwidth = 10, cellheight = 10
)
ggsave('D.heatmap.pdf', p, width = 5, height = 5)


#============I heatmap============
setwd('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/heatmap')
dat <- read.xlsx('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/heatmap/ori.xlsx')
head(dat)

mat <- dat %>%
  select(-Formula) %>%
  tibble::column_to_rownames('Compound.Name') %>%
  as.matrix()

sample_group <- data.frame(
  Group = factor(c("Ctrl","Ctrl","Ctrl","PLC","PLC","PLC"))
)
rownames(sample_group) <- colnames(mat)
ann_colors <- list(
  Group = c(Ctrl = "#33cccc", PLC = "#f59988")
)

p <- pheatmap(
  mat,
  annotation_col = sample_group,
  annotation_colors = ann_colors,
  scale = "row",
  color = colorRampPalette(c("#0000cc", "#ffffff", "#cc0000"))(100),
  show_rownames = TRUE,
  show_colnames = FALSE,
  cluster_rows = TRUE,
  cluster_cols = FALSE,
  treeheight_row = 20,
  treeheight_col = 0,
  main = "",
  border_color = NA,
  fontsize_row = 9,
  cellwidth = 10, cellheight = 10
)
ggsave('I.heatmap.pdf', p, width = 5, height = 5)

#===========A volcano==============
setwd('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/volcano')
df <- read.xlsx('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/volcano/Differentially Expressed Metabolites.xlsx',
  sheet = 'Aged_CL')
colnames(df)
fc_cut <- 1
p_cut  <- 0.05
df <- df %>%
  mutate(
    Status = case_when(
      `P-VALUE` < p_cut & LOG_FOLDCHANGE > fc_cut  ~ "up-regulated",
      `P-VALUE` < p_cut & LOG_FOLDCHANGE < -fc_cut ~ "down-regulated",
      TRUE ~ "not significant"
    ),
    y = -log10(`P-VALUE`)
  )
stat_info <- df %>% count(Status)
up_n   <- stat_info %>% filter(Status == "up-regulated") %>% pull(n)
down_n <- stat_info %>% filter(Status == "down-regulated") %>% pull(n)
ggplot(df, aes(x = LOG_FOLDCHANGE, y = y)) +
  geom_point(aes(color = Status, size = VIP), alpha = 0.7) +
  # 阈值虚线
  geom_vline(xintercept = c(0), linetype = "dashed", color = "grey60") +
  geom_hline(yintercept = -log10(p_cut), linetype = "dashed", color = "grey60") +
  # 配色和原图保持一致
  scale_color_manual(
    values = c(
      "down-regulated" = "#3388ff",
      "not significant" = "#aaaaaa",
      "up-regulated" = "#ff6666"
    )
  ) +
  scale_size_continuous(range = c(1, 2), breaks = c(0, max(df$VIP)), limit = c(0, max(df$VIP))) +
  labs(
    x = "log2 Fold Change",
    y = "-log10 P-value",
    title = "Mid-aged / Mid-aged+CL"
  ) +
  xlim(-max(df$LOG_FOLDCHANGE), max(df$LOG_FOLDCHANGE)) +
  annotate("text", x = 3, y = 5, label = paste0("Up: ", up_n), hjust = 0) +
  annotate("text", x = 3, y = 4.7, label = paste0("Down: ", down_n), hjust = 0) +
  theme_base(base_size = 14) +
  theme(
    plot.title = element_text(hjust = 0.5, face = 'bold'),
    legend.position = "right"
  )
ggsave('volcano.pdf', width = 6, height = 4)


#========双圈饼图=============
library(formattable)
library(ggpubr)
library(dplyr)
library(RColorBrewer)
library(scales)
mycolors <- brewer.pal(9, 'Set3')[c(1,3:7)]
show_col(mycolors)

subname <- c("Mid-aged / Mid-aged+CL")
df <- data.frame(
  subclass = c(
    "Fatty Acyls",
    "Purine nucleotides",
    "Hydroxy acids and derivatives",
    "Carboxylic acids and derivatives",
    "Diazines",
    "Others"
  ),
  numb <- c(1429, 1429, 1429, 2855, 1429, 1429)
)

data1 <- df
colnames(data1) <- c('group1', 'value')
data1 <- aggregate(value ~ group1, data1, sum)
data1$Rel <- data1$value/sum(data1$value)
data1$per <- percent (data1$Rel,0.01)
data1$group1 <- factor(data1$group1, levels = df$subclass)
data1 <- data1[order(data1$group1),]
data1$ymax<-cumsum(data1$Rel)
data1$ymin<-c(0,head(data1$ymax,n=-1))
data1$labelposition<-(data1$ymax + data1$ymin)/2
data1$group1 <- paste(data1$group1, '(', data1$per, ')', sep = '')
data1

df <- data.frame(
  superclass = c(
    "Lipids and lipid-like molecules",
    "Nucleosides, nucleotides, and analogues",
    "Organic acids and derivatives",
    "Organoheterocyclic compounds",
    "Others"
  ),
  numb = c(1429, 1429, 4284, 1429, 1429))
data2 <- df
colnames(data2) <- c('group2', 'value')
data2 <- aggregate(value ~ group2, data2, sum)
data2$Rel <- data2$value/sum(data2$value)
data2$per <- percent(data2$Rel,0.01)
data2$group2 <- factor(data2$group2, levels = df$superclass)
data2 <- data2[order(data2$group2),]
data2$ymax<-cumsum(data2$Rel)
data2$ymin<-c(0,head(data2$ymax,n=-1))
data2$labelposition<-(data2$ymax + data2$ymin)/2
data2$group2 <- paste(data2$group2, '(', data2$per, ')', sep = '')
colnames(data2)[1] <- 'Super Class'
data2
pal <- c(
  "#e8f4a6",
  "#ffe497",
  "#f17043",
  "#b7d7c7",
  "#d5e5f1",
  "#800040",
  "#f1a297",
  "#67b7a0",
  "#5b4798",
  "#c7c7af",
  "#f8b775"
)
p3 <- ggplot()+
  geom_rect(data=data2,aes(ymax=ymax,ymin=ymin,
                           xmax=7,xmin=5.5,
                           fill= `Super Class`),
            color="white",linewidth=1, alpha = 0.8)+
  geom_rect(data=data1,aes(ymax=ymax,ymin=ymin,
                           xmax=9,xmin=7,
                           fill=group1),
            color="white",linewidth=1,alpha=0.8)+
  xlim(0,9)+
  coord_polar(theta="y")+
  theme_void()+
  ggtitle(subname[i])+
  theme(legend.position = "right",
        plot.title = element_text(hjust=0.5)) +
  scale_fill_manual(values = pal)
p3
setwd('/mnt/data1/TL003/wuyy_project/56.Aged_LA/4.metabolite/pie')
ggsave('pie.pdf', p3, width = 6.5, height =6.5)


