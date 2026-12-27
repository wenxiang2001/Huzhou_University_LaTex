\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hznu-thesis}[2026/12/27 Huzhou University master thesis template]

% ==============================================================================
% 1. 引擎检查与基类加载
% ==============================================================================
\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{hznu-thesis}{This class must be compiled with XeLaTeX}{Use: xelatex main.tex}
\fi

\LoadClass[UTF8,zihao=-4,twoside,openany,fontset=none]{ctexbook}

% ==============================================================================
% 2. 宏包依赖
% ==============================================================================
\RequirePackage{geometry}
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{setspace}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage{makecell}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{tocloft}
\RequirePackage{fancyhdr}
\RequirePackage{xcolor}
\RequirePackage{enumitem}
\RequirePackage{etoolbox}
\RequirePackage[numbers,sort&compress,super]{natbib}
\RequirePackage[hidelinks]{hyperref}

\setcitestyle{super,open={[},close={]}}
\pdfstringdefDisableCommands{%
  \def\quad{ }%
  \def\qquad{ }%
  \def\hspace#1{}%
}

% ==============================================================================
% 3. 页面几何与边距（参照《湖州师范大学硕士学位论文撰写模版（信工2026年4月版）》）
% 纸张：A4；上下边距：2.54cm；左右边距：3.17cm；页眉距顶端：1.5cm；页脚距底端：1.75cm
% ==============================================================================
\geometry{
  a4paper,
  top=2.54cm,
  bottom=2.54cm,
  left=3.17cm,
  right=3.17cm,
  headheight=15pt,
  headsep=0.54cm,
  footskip=0.72cm
}

% ==============================================================================
% 4. 字体与字号体系
% ==============================================================================
\defaultfontfeatures{Ligatures=TeX}

\setmainfont[
  Path=fonts/,
  UprightFont=times.ttf,
  BoldFont=timesbd.ttf,
  ItalicFont=timesi.ttf,
  BoldItalicFont=timesbi.ttf
]{Times New Roman}

\newfontfamily\hznutimes[
  Path=fonts/,
  UprightFont=times.ttf,
  BoldFont=timesbd.ttf,
  ItalicFont=timesi.ttf,
  BoldItalicFont=timesbi.ttf
]{Times New Roman}

% 宋体加粗通过 AutoFakeBold 实现（二/三级标题与表头要求宋体加粗，一级标题显式用黑体）
\newcommand{\hznusongboldfactor}{4.5}
\newfontfamily\hznusonglatin[
  Path=fonts/,
  FontIndex=0,
  AutoFakeBold=\hznusongboldfactor
]{simsun.ttc}

\setCJKmainfont[
  Path=fonts/,
  UprightFont=simsun.ttc,
  UprightFeatures={FontIndex=0},
  AutoFakeBold=\hznusongboldfactor,
  ItalicFont=simkai.ttf
]{SimSun}

\setCJKfamilyfont{hznusong}[Path=fonts/,FontIndex=0,AutoFakeBold=\hznusongboldfactor,ItalicFont=simkai.ttf]{simsun.ttc}
\setCJKfamilyfont{hznuhei}[Path=fonts/,AutoFakeBold=2.5]{simhei.ttf}
\setCJKfamilyfont{hznukai}[Path=fonts/,AutoFakeBold=3.5]{simkai.ttf}
\setCJKfamilyfont{hznufang}[Path=fonts/,AutoFakeBold=2.5]{simfang.ttf}
\setCJKmonofont[Path=fonts/,FontIndex=0]{simsun.ttc}

\providecommand{\songti}{}
\providecommand{\heiti}{}
\providecommand{\kaishu}{}
\providecommand{\fangsong}{}
\renewcommand{\songti}{\CJKfamily{hznusong}}
\renewcommand{\heiti}{\CJKfamily{hznuhei}}
\renewcommand{\kaishu}{\CJKfamily{hznukai}}
\renewcommand{\fangsong}{\CJKfamily{hznufang}}
\newcommand{\songticu}{\songti\bfseries}

% 对外公开的可定制字体命令（与 README.md 保持兼容）
% Word 小四号 1.5 倍行距对应基线距约 23.4bp，ctex 小四基础行距 14.4pt * 1.625 = 23.4pt
\newcommand{\hznulinefactor}{1.625}
\newcommand{\hznubodyfont}{\hznutimes\songti\zihao{-4}\setstretch{\hznulinefactor}}
\newcommand{\hznuchapterfont}{\hznutimes\heiti\bfseries\zihao{-3}}
\newcommand{\hznusectionfont}{\hznutimes\songticu\zihao{4}}
\newcommand{\hznusubsectionfont}{\hznutimes\songticu\zihao{-4}}
\newcommand{\hznusubsubsectionfont}{\hznutimes\songticu\zihao{-4}}
\newcommand{\hznucaptionfont}{\hznutimes\songti\zihao{5}\setstretch{1.2}}
\newcommand{\hznutocchapterfont}{\hznutimes\songticu\zihao{-4}}
\newcommand{\hznucovermetafont}{\hznutimes\songticu\zihao{-4}}
\newcommand{\hznucoverthesisfont}{\kaishu\bfseries\fontsize{34bp}{40bp}\selectfont}
\newcommand{\hznucovertitlefont}{\hznutimes\heiti\bfseries\fontsize{18bp}{24bp}\selectfont}
\newcommand{\hznucoverentitlefont}{\hznutimes\bfseries\fontsize{16bp}{20bp}\selectfont}
\newcommand{\hznucoverinfofont}{\hznutimes\kaishu\zihao{3}}
\newcommand{\hznucoverlabelfont}{\hznutimes\kaishu\bfseries\zihao{3}}
\newcommand{\hznucnabstractfont}{\hznutimes\songti\zihao{-4}\setstretch{\hznulinefactor}}
\newcommand{\hznuenabstractfont}{\hznutimes\zihao{-4}\setstretch{\hznulinefactor}}
\newcommand{\hznutablefont}{\hznutimes\songti\zihao{5}\setstretch{1}}
\newcommand{\hznutableheadfont}{\hznutimes\songticu\zihao{5}\setstretch{1}}
\newcommand{\hznutablehead}[1]{{\hznutableheadfont #1}}

% ==============================================================================
% 5. 论文元数据字段定义
% ==============================================================================
\makeatletter
\newcommand{\hznu@classification}{TP39}
\newcommand{\hznu@udc}{}
\newcommand{\hznu@schoolcode}{10347}
\newcommand{\hznu@secretlevel}{公开}
\newcommand{\hznu@title}{论文题目}
\newcommand{\hznu@entitle}{Thesis Title}
\newcommand{\hznu@author}{}
\newcommand{\hznu@studentid}{}
\newcommand{\hznu@supervisor}{}
\newcommand{\hznu@degreetype}{}
\newcommand{\hznu@major}{}
\newcommand{\hznu@researchfield}{}
\newcommand{\hznu@college}{信息工程学院}
\newcommand{\hznu@submitdate}{20\quad 年\quad 月\quad 日}
\newcommand{\hznu@schoolnamepic}{pics/school-name.pdf}
\newcommand{\hznu@logopic}{pics/logo.pdf}

\renewcommand{\title}[1]{\gdef\hznu@title{#1}\hypersetup{pdftitle={#1}}}
\renewcommand{\author}[1]{\gdef\hznu@author{#1}\hypersetup{pdfauthor={#1}}}
\newcommand{\entitle}[1]{\gdef\hznu@entitle{#1}}
\newcommand{\classification}[1]{\gdef\hznu@classification{#1}}
\newcommand{\udc}[1]{\gdef\hznu@udc{#1}}
\newcommand{\schoolcode}[1]{\gdef\hznu@schoolcode{#1}}
\newcommand{\secretlevel}[1]{\gdef\hznu@secretlevel{#1}}
\newcommand{\studentid}[1]{\gdef\hznu@studentid{#1}}
\newcommand{\supervisor}[1]{\gdef\hznu@supervisor{#1}}
\newcommand{\degreetype}[1]{\gdef\hznu@degreetype{#1}}
\newcommand{\major}[1]{\gdef\hznu@major{#1}}
\newcommand{\researchfield}[1]{\gdef\hznu@researchfield{#1}}
\newcommand{\college}[1]{\gdef\hznu@college{#1}}
\newcommand{\submitdate}[1]{\gdef\hznu@submitdate{#1}}
\newcommand{\schoolnamepic}[1]{\gdef\hznu@schoolnamepic{#1}}
\newcommand{\logopic}[1]{\gdef\hznu@logopic{#1}}

% ==============================================================================
% 6. 段落与各级章节标题版式
% 一级标题：小三黑体/Times加粗居中，标号后空2格（1em），段前段后各空1行，1.5倍行距
% 二级标题：四号宋体/Times加粗左起顶格，标号后空2格，1.5倍行距
% 三级标题：小四宋体/Times加粗左起顶格，标号后空2格，1.5倍行距
% ==============================================================================
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\raggedbottom

\ctexset{
  chapter={
    name={,},
    number=\arabic{chapter},
    format=\centering\hznuchapterfont,
    aftername=\hspace{1em},
    beforeskip=1.0\baselineskip,
    afterskip=1.0\baselineskip,
    fixskip=true
  },
  section={
    format=\raggedright\hznusectionfont,
    aftername=\hspace{1em},
    beforeskip=0.35\baselineskip,
    afterskip=0.25\baselineskip
  },
  subsection={
    format=\raggedright\hznusubsectionfont,
    aftername=\hspace{1em},
    beforeskip=0.30\baselineskip,
    afterskip=0.20\baselineskip
  },
  subsubsection={
    format=\raggedright\hznusubsubsectionfont,
    aftername=\hspace{1em},
    beforeskip=0.25\baselineskip,
    afterskip=0.15\baselineskip
  }
}

\renewcommand{\contentsname}{目\quad 录}
\renewcommand{\listfigurename}{插图清单}
\renewcommand{\listtablename}{附表清单}
\renewcommand{\bibname}{参考文献}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}

% ==============================================================================
% 7. 目录、插图清单与附表清单格式（小四宋体/Times，1.5倍行距，一级目录加粗）
% ==============================================================================
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

\renewcommand{\cfttoctitlefont}{\hfill\hznuchapterfont}
\renewcommand{\cftaftertoctitle}{\hfill}
\renewcommand{\cftloftitlefont}{\hfill\hznuchapterfont}
\renewcommand{\cftafterloftitle}{\hfill}
\renewcommand{\cftlottitlefont}{\hfill\hznuchapterfont}
\renewcommand{\cftafterlottitle}{\hfill}
\setlength{\cftbeforetoctitleskip}{0.5\baselineskip}
\setlength{\cftaftertoctitleskip}{1.0\baselineskip}
\setlength{\cftbeforeloftitleskip}{0.5\baselineskip}
\setlength{\cftafterloftitleskip}{1.0\baselineskip}
\setlength{\cftbeforelottitleskip}{0.5\baselineskip}
\setlength{\cftafterlottitleskip}{1.0\baselineskip}

\renewcommand{\cftchapfont}{\hznutocchapterfont}
\renewcommand{\cftchappagefont}{\hznutimes\bfseries\zihao{-4}}
\renewcommand{\cftsecfont}{\hznutimes\songti\zihao{-4}}
\renewcommand{\cftsecpagefont}{\hznutimes\zihao{-4}}
\renewcommand{\cftsubsecfont}{\hznutimes\songti\zihao{-4}}
\renewcommand{\cftsubsecpagefont}{\hznutimes\zihao{-4}}
\renewcommand{\cftfigfont}{\hznutimes\songti\zihao{-4}}
\renewcommand{\cftfigpagefont}{\hznutimes\zihao{-4}}
\renewcommand{\cfttabfont}{\hznutimes\songti\zihao{-4}}
\renewcommand{\cfttabpagefont}{\hznutimes\zihao{-4}}

\setlength{\cftchapindent}{0em}
\setlength{\cftsecindent}{2em}
\setlength{\cftsubsecindent}{4em}
\setlength{\cftchapnumwidth}{1.8em}
\setlength{\cftsecnumwidth}{2.4em}
\setlength{\cftsubsecnumwidth}{3.2em}

% 插图清单与附表清单左起顶格，标号后空 2 格
\setlength{\cftfigindent}{0em}
\setlength{\cfttabindent}{0em}
\renewcommand{\cftfigpresnum}{图~}
\renewcommand{\cfttabpresnum}{表~}
\setlength{\cftfignumwidth}{4.2em}
\setlength{\cfttabnumwidth}{4.2em}

\setlength{\cftbeforechapskip}{0pt}
\setlength{\cftbeforesecskip}{0pt}
\setlength{\cftbeforesubsecskip}{0pt}
\setlength{\cftbeforefigskip}{0pt}
\setlength{\cftbeforetabskip}{0pt}

% 引导点线与右对齐页码（不使用白底覆盖，避免半截圆点粘连页码）
\newcommand{\hznulightdotfill}{%
  \leaders\hbox to 0.30em{\hss\textcolor{black!82}{\normalfont .}\hss}\hfill
}
\newcommand{\hznutocdarkdotfill}{%
  \leaders\hbox to 0.30em{\hss\textcolor{black!90}{\normalfont\bfseries .}\hss}\hfill
}
\newcommand{\hznu@tocpagenum}[2]{%
  \hspace{0.35em}{#1#2}%
}

\renewcommand{\cftchapleader}{\hznutocdarkdotfill}
\renewcommand{\cftsecleader}{\hznulightdotfill}
\renewcommand{\cftsubsecleader}{\hznulightdotfill}
\renewcommand{\cftfigleader}{\hznulightdotfill}
\renewcommand{\cfttableader}{\hznulightdotfill}

\renewcommand{\cftchapfillnum}[1]{%
  {\cftchapleader}\nobreak\hznu@tocpagenum{\cftchappagefont}{#1}\cftchapafterpnum\par
}
\renewcommand{\cftsecfillnum}[1]{%
  {\cftsecleader}\nobreak\hznu@tocpagenum{\cftsecpagefont}{#1}\cftsecafterpnum\par
}
\renewcommand{\cftsubsecfillnum}[1]{%
  {\cftsubsecleader}\nobreak\hznu@tocpagenum{\cftsubsecpagefont}{#1}\cftsubsecafterpnum\par
}
\renewcommand{\cftfigfillnum}[1]{%
  {\cftfigleader}\nobreak\hznu@tocpagenum{\cftfigpagefont}{#1}\cftfigafterpnum\par
}
\renewcommand{\cfttabfillnum}[1]{%
  {\cfttableader}\nobreak\hznu@tocpagenum{\cfttabpagefont}{#1}\cfttabafterpnum\par
}

% ==============================================================================
% 8. 图表浮动体、题注与三线表格式
% 规范要求：图、表前后各空一行；图题在图下、表题在表上，宋体/Times五号居中，标号后空2格
% 三线表：顶底线 1.5pt，栏目线 0.5pt，表内内容五号字单倍行距（上下约3pt内边距）
% ==============================================================================
\def\fps@figure{htbp}
\def\fps@table{htbp}

\DeclareCaptionFont{hznucaption}{\hznucaptionfont}
\DeclareCaptionLabelFormat{hznucontinued}{#1~#2（续）}

\captionsetup{
  font=hznucaption,
  labelfont=hznucaption,
  labelsep=quad,
  justification=centering,
  singlelinecheck=false
}
\captionsetup[figure]{position=bottom,aboveskip=6pt,belowskip=0pt}
\captionsetup[subfigure]{position=bottom,aboveskip=4pt,belowskip=4pt,labelsep=space}
\captionsetup[table]{position=top,aboveskip=0pt,belowskip=6pt}

\newlength{\hznu@bodylinesep}
\setlength{\hznu@bodylinesep}{23.4pt}
\newcommand{\hznugeneralfloatsep}{0.65\hznu@bodylinesep}

% 兼容旧版文档遗留的空命令接口
\newcommand{\hznutablebelowtextsep}{0pt}
\newcommand{\hznutablefollowedbytext}{}
\newcommand{\hznutablebelowheadingsep}{0pt}
\newcommand{\hznutablefollowedbyheading}{}

% 三线表样式参数
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{0.5pt}
\setlength{\cmidrulewidth}{0.5pt}
\setlength{\extrarowheight}{0pt}

\newcommand{\hznutablearraystretch}{1.35}
\newcommand{\hznutableabbrevarraystretch}{1.67}
\newcommand{\hznu@threelinetable@setup}{%
  \renewcommand{\arraystretch}{\hznutablearraystretch}%
  \setlength{\aboverulesep}{0.35ex}%
  \setlength{\belowrulesep}{0.55ex}%
}

\AtBeginEnvironment{figure}{%
  \setstretch{1}%
}
\AtEndEnvironment{figure}{%
  \vspace{-4pt}%
}
\AtBeginEnvironment{table}{%
  \hznutablefont
  \hznu@threelinetable@setup
}

\newsavebox{\hznu@threelinebox}
\newenvironment{hznuthreelinetable}[1]{%
  \begin{lrbox}{\hznu@threelinebox}%
  \hznu@threelinetable@setup
  \begin{tabular*}{1.00\textwidth}{@{\hspace{0.8em}\extracolsep{\fill}}#1@{\hspace{0.8em}}}
}{%
  \end{tabular*}%
  \end{lrbox}%
  \noindent\makebox[\textwidth][c]{\usebox{\hznu@threelinebox}}%
}

\newenvironment{hznulongthreelinetable}[4]{%
  \begingroup
  \hznutablefont
  \hznu@threelinetable@setup
  \setlength{\LTleft}{0pt plus 1fill}%
  \setlength{\LTright}{0pt plus 1fill}%
  \setlength{\LTpre}{0.65\hznu@bodylinesep}%
  \setlength{\LTpost}{0.65\hznu@bodylinesep}%
  \begin{longtable}{@{\hspace{0.8em}}#3@{\hspace{0.8em}}}
  \caption{#1}\label{#2}\\
  \toprule
  #4\\
  \midrule
  \endfirsthead
  \captionsetup{labelformat=hznucontinued,labelsep=none}%
  \caption[]{}\\
  \toprule
  #4\\
  \midrule
  \endhead
  \bottomrule
  \endfoot
  \bottomrule
  \endlastfoot
}{%
  \end{longtable}%
  \endgroup
}

\newcommand{\hznutablenote}[1]{%
  \par\vspace{0.35em}%
  \begingroup
  \leftskip=0pt\relax
  \rightskip=0pt\relax
  \parfillskip=0pt plus 1fil\relax
  \parindent=2em\relax
  \hznutimes\songti\zihao{5}\setstretch{1.35}%
  \indent #1\par
  \endgroup
}

\numberwithin{equation}{chapter}

\setlist{nosep}
\setlist[enumerate,1]{label=\arabic*.,leftmargin=2em,itemindent=0pt}
\setlist[itemize,1]{leftmargin=2em}

% ==============================================================================
% 9. 页眉页脚与前后置章节切换
% 前置部分：无页眉，罗马数字页码（Times五号居中）
% 正文及后置部分：五号宋体页眉（奇：湖州师范大学硕士学位论文；偶：论文题目），页脚 — 1 —
% ==============================================================================
\fancypagestyle{hznu@front}{%
  \fancyhf{}%
  \fancyfoot[C]{\hznutimes\zihao{5}\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{hznu@main}{%
  \fancyhf{}%
  \fancyhead[CO]{\hznutimes\songti\zihao{5}湖州师范大学硕士学位论文}%
  \fancyhead[CE]{\hznutimes\songti\zihao{5}\hznu@title}%
  \fancyfoot[C]{\hznutimes\zihao{5}\textemdash\ \thepage\ \textemdash}%
  \renewcommand{\headrulewidth}{0.5pt}%
  \renewcommand{\headrule}{%
    {\color{black}\hrule width\headwidth height\headrulewidth}%
    \vskip-\headrulewidth
  }%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{hznu@empty}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\newcommand{\hznu@blankpage}{%
  \clearpage
  \thispagestyle{empty}%
  \null
  \clearpage
}

\newcommand{\hznu@cleartooddpage}{%
  \clearpage
  \if@twoside
    \ifodd\c@page\else
      \hbox{}%
      \thispagestyle{empty}%
      \newpage
      \if@twocolumn\hbox{}\newpage\fi
    \fi
  \fi
}

\renewcommand{\frontmatter}{%
  \hznu@cleartooddpage
  \@mainmatterfalse
  \pagenumbering{Roman}%
  \pagestyle{hznu@front}%
  \let\ps@plain\ps@hznu@front
}

\renewcommand{\mainmatter}{%
  \hznu@cleartooddpage
  \@mainmattertrue
  \pagenumbering{arabic}%
  \pagestyle{hznu@main}%
  \let\ps@plain\ps@hznu@main
}

\renewcommand{\backmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagestyle{hznu@main}%
  \let\ps@plain\ps@hznu@main
}

% ==============================================================================
% 10. 封面、声明页、摘要、缩略词表、附录、参考文献与文档初始化
% ==============================================================================
\newcommand{\hznu@coverline}[2]{%
  \makebox[3.0cm][l]{{\hznucoverlabelfont #1}} &
  \makebox[8.5cm][c]{{\hznucoverinfofont #2}}\\[-0.55ex]\cline{2-2}\\[-0.1ex]
}

\newcommand{\makecover}{%
  \clearpage
  \begin{titlepage}
    \thispagestyle{empty}
    \songti\setstretch{1}
    \noindent
    \begin{minipage}[t]{0.47\textwidth}
      \hznucovermetafont
      中图分类号：\underline{\makebox[2.2cm][c]{\hznu@classification}}\par
      \vspace{0.7em}
      UDC 分类号：\underline{\makebox[2.2cm][c]{\hznu@udc}}
    \end{minipage}\hfill
    \begin{minipage}[t]{0.39\textwidth}
      \hznucovermetafont
      学校代码：\underline{\makebox[2.2cm][c]{\hznu@schoolcode}}\par
      \vspace{0.7em}
      密\qquad 级：\underline{\makebox[2.2cm][c]{\hznu@secretlevel}}
    \end{minipage}

    \vspace{1.2cm}
    \begin{center}
      \includegraphics[width=7.4cm]{\hznu@schoolnamepic}\par
      \vspace{0.55cm}
      {\hznucoverthesisfont 硕\;\;士\;\;学\;\;位\;\;论\;\;文}\par
      \vspace{0.75cm}
      \includegraphics[width=2.25cm]{\hznu@logopic}\par
      \vspace{1.7cm}
      \begin{minipage}{\textwidth}
        \setlength{\emergencystretch}{2em}
        \centering
        {\hznucovertitlefont \hznu@title\par}
        \vspace{0.2em}\hrule height 0.75pt
        \vspace{0.28em}
        {\hznucoverentitlefont \hznu@entitle\par}
        \vspace{0.18em}\hrule height 0.75pt
      \end{minipage}
    \end{center}

    \vfill
    \begin{center}
      {\hznucoverinfofont
      \begin{tabular}{@{}p{3.0cm}@{}p{8.5cm}@{}}
        \hznu@coverline{论文作者：}{\hznu@author}
        \hznu@coverline{学\qquad 号：}{\hznu@studentid}
        \hznu@coverline{指导教师：}{\hznu@supervisor}
        \hznu@coverline{学位类型：}{\hznu@degreetype}
        \hznu@coverline{学科专业：}{\hznu@major}
        \hznu@coverline{研究方向：}{\hznu@researchfield}
        \hznu@coverline{培养单位：}{\hznu@college}
        \hznu@coverline{提交日期：}{\hznu@submitdate}
      \end{tabular}}
    \end{center}
  \end{titlepage}
  \setcounter{page}{2}%
  \hznu@cleartooddpage
}

\newcommand{\makedeclaration}{%
  \clearpage
  \thispagestyle{empty}
  \hznubodyfont
  \begin{center}
    {\hznuchapterfont 湖州师范大学学位论文原创性声明}
  \end{center}
  \vspace{0.8em}

  本人声明所呈交的学位论文是本人在导师指导下进行的研究工作及取得的研究成果。除了文中特别加以标注和致谢的地方外，论文中不包含其他人已经发表或撰写过的研究成果，也不包含为获得\underline{\textbf{\;湖州师范大学\;}}或其他教育机构的学位或证书而使用过的材料。与我一同工作的同志对本研究所做的任何贡献均已在论文中作了明确的说明并表示谢意。

  \vspace{3.2em}
  \noindent\makebox[0.48\textwidth][l]{\textbf{论文作者签名：}}
  \makebox[0.48\textwidth][l]{\textbf{签字日期：}\quad 年\quad 月\quad 日}

  \vspace{5.5em}
  \begin{center}
    {\hznuchapterfont 湖州师范大学学位论文版权使用授权书}
  \end{center}
  \vspace{0.8em}

  本学位论文作者完全了解\underline{\textbf{\;湖州师范大学\;}}有权保留并向国家有关部门或机构送交本论文的复印件和磁盘，允许论文被查阅和借阅。本人授权\underline{\textbf{\;湖州师范大学\;}}可以将学位论文的全部或部分内容编入有关数据库进行检索和传播，可以采用影印、缩印或扫描等复制手段保存、汇编学位论文。

  本学位论文属于（请在以下相应方框内打“√”）

  \noindent\hspace*{2em}$\square$ 保密，在\underline{\makebox[3em]{}}年解密后适用本授权书。

  \noindent\hspace*{2em}$\square$ 不保密。

  \vspace{3.2em}
  \noindent\makebox[0.48\textwidth][l]{\textbf{论文作者签名：}}
  \makebox[0.48\textwidth][l]{\textbf{指导教师签名：}}

  \noindent\makebox[0.48\textwidth][l]{\textbf{签字日期：}\quad 年\quad 月\quad 日}
  \makebox[0.48\textwidth][l]{\textbf{签字日期：}\quad 年\quad 月\quad 日}
  \hznu@cleartooddpage
}

\newcommand{\hznu@frontchapter}[1]{%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
}

\newenvironment{cnabstract}{%
  \hznu@frontchapter{摘\quad 要}%
  \hznucnabstractfont
}{\clearpage}

\newenvironment{enabstract}{%
  \hznu@frontchapter{Abstract}%
  \hznuenabstractfont
}{\clearpage}

\newcommand{\cnkeywords}[1]{%
  \par\vspace{1em}\noindent\hspace*{2em}{\songticu 关键词：}{\songti #1}\par
}

\newcommand{\enkeywords}[1]{%
  \par\vspace{1em}{\hznutimes\hyphenpenalty=10000\exhyphenpenalty=10000\setlength{\emergencystretch}{3em}\noindent\hspace*{2em}{\bfseries Key Words: }#1\par}%
}

% 缩略词表：小四宋体/Times，单倍行距，行高约 0.85cm（14.4pt * 1.67 ≈ 24.05pt ≈ 0.85cm）
\newenvironment{abbreviations}{%
  \hznu@frontchapter{缩略词表}%
  \begingroup
  \hznutimes\songti\zihao{-4}\setstretch{1}%
  \renewcommand{\arraystretch}{\hznutableabbrevarraystretch}%
  \setlength{\aboverulesep}{0.35ex}%
  \setlength{\belowrulesep}{0.55ex}%
  \setlength{\LTleft}{0pt plus 1fill}%
  \setlength{\LTright}{0pt plus 1fill}%
  \setlength{\LTpre}{0pt}%
  \setlength{\LTpost}{0pt}%
  \begin{longtable}{%
    @{\hspace{0.6em}}%
    >{\raggedright\arraybackslash\hznutimes}p{0.14\textwidth}%
    >{\raggedright\arraybackslash\hznutimes}p{0.47\textwidth}%
    >{\raggedright\arraybackslash\songti}p{0.29\textwidth}%
    @{\hspace{0.6em}}%
  }
  \toprule
  \multicolumn{1}{@{\hspace{0.6em}}c}{{\songticu\zihao{-4}缩略词}} & \multicolumn{1}{c}{{\songticu\zihao{-4}英文全称}} & \multicolumn{1}{c@{\hspace{0.6em}}}{{\songticu\zihao{-4}中文全称}}\\
  \midrule
  \endfirsthead
  \toprule
  \multicolumn{1}{@{\hspace{0.6em}}c}{{\songticu\zihao{-4}缩略词}} & \multicolumn{1}{c}{{\songticu\zihao{-4}英文全称}} & \multicolumn{1}{c@{\hspace{0.6em}}}{{\songticu\zihao{-4}中文全称}}\\
  \midrule
  \endhead
  \bottomrule
  \endfoot
  \bottomrule
  \endlastfoot
}{%
  \end{longtable}%
  \endgroup
  \clearpage
}

\newcommand{\makefigureslist}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{插图清单}%
  \begingroup
  \hznubodyfont
  \listoffigures
  \endgroup
  \clearpage
}

\newcommand{\maketableslist}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{附表清单}%
  \begingroup
  \hznubodyfont
  \listoftables
  \endgroup
  \clearpage
}

\newcommand{\beginappendices}{%
  \clearpage
  \appendix
  \@mainmattertrue
  \addtocontents{toc}{\protect\setlength{\protect\cftchapnumwidth}{4.2em}}%
  \ctexset{
    chapter={
      name={附录\ ,},
      number=\Alph{chapter},
      aftername=\hspace{1em}
    }
  }%
}

\newcommand{\resumechapter}{%
  \chapter*{作者简历及在学期间取得的创新性成果}%
  \addcontentsline{toc}{chapter}{作者简历及在学期间取得的创新性成果}%
  \markboth{作者简历及在学期间取得的创新性成果}{作者简历及在学期间取得的创新性成果}%
}

\newcommand{\acknowledgements}{%
  \chapter*{致\quad 谢}%
  \addcontentsline{toc}{chapter}{致\quad 谢}%
  \markboth{致\quad 谢}{致\quad 谢}%
}

\renewcommand{\bibnumfmt}[1]{[#1]\hspace{0pt plus 1fill}}
\renewcommand{\bibfont}{%
  \hznutimes\songti\zihao{-4}\setstretch{\hznulinefactor}%
  \spaceskip=0.25em plus 0.2em minus 0.08em\relax
  \interlinepenalty=10000\relax
}
\setlength{\bibsep}{0pt}
\renewcommand{\bibsection}{%
  \chapter*{\bibname}%
  \addcontentsline{toc}{chapter}{\bibname}%
  \markboth{\bibname}{\bibname}%
}
\IfFileExists{gbt7714-hznu-numerical.bst}{%
  \bibliographystyle{gbt7714-hznu-numerical}%
}{%
  \bibliographystyle{gbt7714-numerical}%
}

% 统一文档初始化：以正文基线距标定浮动体前后间距，落实“图表前后各空一行”
\AtBeginDocument{%
  \hznubodyfont
  \setlength{\hznu@bodylinesep}{\baselineskip}%
  \setlength{\intextsep}{0.58\hznu@bodylinesep plus 0.12\hznu@bodylinesep minus 0.08\hznu@bodylinesep}%
  \setlength{\textfloatsep}{0.58\hznu@bodylinesep plus 0.12\hznu@bodylinesep minus 0.08\hznu@bodylinesep}%
  \setlength{\floatsep}{0.75\hznu@bodylinesep plus 0.12\hznu@bodylinesep minus 0.08\hznu@bodylinesep}%
  \setlength{\@fptop}{0pt plus 1fil}%
  \setlength{\@fpsep}{0.80\hznu@bodylinesep plus 2fil}%
  \setlength{\@fpbot}{0pt plus 1fil}%
  \hypersetup{
    pdfcreator={XeLaTeX with hznu-thesis class},
    pdfsubject={湖州师范大学硕士学位论文}
  }%
}
\makeatother
