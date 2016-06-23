This page lists technical papers and other documents that relate to past and current research on browser engines.

# Index

* [Concurrent/Parallel Browser Implementations](#concurrent/parallel-browser-implementations)

# Concurrent/Parallel Browser Implementations

* Mozilla on Servo
  * [Engineering the Servo Web Browser Engine using Rust](https://raw.githubusercontent.com/larsbergstrom/papers/master/icse16-servo-preprint.pdf)
     * 2016
  * [Experience Report: Developing the Servo Web Browser Engine using Rust](http://arxiv.org/abs/1505.07383)
     * 2015
* [ZOOMM: A Parallel Web Browser Engine for Multicore Mobile Devices](http://www.tinmith.net/papers/cascaval-ppopp-2013.pdf)
  * Qualcomm Research
  * ACM SIGPLAN Notices 2013

* [A Case for Parallelizing Web Pages](https://www.usenix.org/system/files/conference/hotpar12/hotpar12-final58.pdf)
  * UIUC + Valkyrie Computer Systems + Qualcomm Research 
  * HotPar 2012

* [The Multi-Principal OS Construction of the Gazelle Web Browser](http://research.microsoft.com/pubs/79655/gazelle.pdf)
  * Microsoft Research
  * USENIX Security Symposium 2009

## Rastislav Bodík (ParLab) on Parallel Browsers

* [Parallel Schedule Synthesis for Attribute Grammars](http://lmeyerov.github.io/projects/pbrowser/pubfiles/synthesizer2012.pdf)
  * PPoPP 2013

* [Fast and Parallel Webpage Layout](https://lmeyerov.github.io/projects/pbrowser/pubfiles/paper.pdf)
  * WWW 2010
  * [Notes](related-work-notes#fast-and-parallel-webpage-layout)

* [Parallel Layout Engines: Synthesis and Optimization of Tree Traversals](http://www.eecs.berkeley.edu/Pubs/TechRpts/2013/EECS-2013-242.pdf)
  * PhD Thesis of Leo Meyerovich

* [Rethinking Browser Performance](http://lmeyerov.github.io/projects/pbrowser/pubfiles/login.pdf)
  * 2009
  * [Notes](related-work-notes#rethinking-browser-performance)

* [Parallelizing the web browser](http://lmeyerov.github.io/projects/pbrowser/hotpar09/paper.pdf)
  * HotPar 2009
  * [Notes](related-work-notes#parallelizing-the-web-browser)

* Papers and resources on (parallel) attribute grammars
  * [A Survey of Parallel Attribute Evaluation Methods](http://download.springer.com/static/pdf/667/chp%253A10.1007%252F3-540-54572-7_9.pdf?originUrl=http%3A%2F%2Flink.springer.com%2Fchapter%2F10.1007%2F3-540-54572-7_9&token2=exp=1461703384~acl=%2Fstatic%2Fpdf%2F667%2Fchp%25253A10.1007%25252F3-540-54572-7_9.pdf%3ForiginUrl%3Dhttp%253A%252F%252Flink.springer.com%252Fchapter%252F10.1007%252F3-540-54572-7_9*~hmac=2f396366076c33e04265df94502ad4e1ca8d8b488c1919418ee6791fa7475dcb)
  * [Playlist on attribute grammars in the context of compilers](https://www.youtube.com/playlist?list=PL6tk8xkG6ZQfIVk-XUGc14xrK6ZftjrHi)

## Parallelizing Browser Tasks

* [Towards Parallelizing the Layout Engine of Firefox](https://www.usenix.org/legacy/event/hotpar10/tech/full_papers/Badea.pdf)
  * Intel + UC Irvine
  * HotPar 2010
  * [Notes](related-work-notes#towards-parallelizing-the-layout-engine-of-firefox)

* [HPar: A practical parallel parser for HTML--taming HTML complexities for parallel parsing](http://dl.acm.org/citation.cfm?id=2555301)
  * Mozilla + College of William and Mary
  * ACM TACO 2013
  * [Notes](related-work-notes#hpar-a-practical-parallel-parser-for-html-taming-html-complexities-for-parallel-parsing)

* [Parallel JavaScript Execution in Web Navigation Sequences](http://ieeexplore.ieee.org/xpl/articleDetails.jsp?arnumber=7396817)
  * Univ. of A Coruna
  * International Conference on Web Intelligence and Intelligent Agent Technology 2015
  * [Notes](related-work-notes#parallel-javascript-execution-in-web-navigation-sequences)

## Analyzing and Modeling Browser Tasks

* [Concurrency in Mobile Browser Engines](http://ieeexplore.ieee.org/xpls/abs_all.jsp?arnumber=7140678)
  * Qualcomm Research
  * IEEE Pervasive Computing 2015 (Journal)

* [An In-depth Study of Mobile Browser Performance](http://dl.acm.org/citation.cfm?id=2883014)
  * Stony Brook University
  * WWW 2016
  * [Notes](related-work-notes#an-in-depth-study-of-mobile-browser-performance)

* [Energy consumption and privacy in mobile Web browsing: Individual issues and connected solutions](http://www.sciencedirect.com/science/article/pii/S2210537916000081)
  * University of Salerno, Italy
  * Sustainable Computing: Informatics and Systems 2016 (Journal)

* [Why are Web Browers Slow on Smartphones?](http://dl.acm.org/citation.cfm?id=2184508)
  * Rice University + Texas Instruments
  * HotMobile 2011

* [Exploiting Webpage Characteristics for Energy-Efficient Mobile Web Browsing](http://ieeexplore.ieee.org/xpls/abs_all.jsp?arnumber=6327179)
  * UT Austin
  * IEEE Computer Architecture Letters 2014

* [High-Performance and Energy-Efficient Mobile Web Browsing on Big/Little Systems](http://3nity.io/~vj/downloads/publications/zhu10hpca.pdf)
  * UT Austin
  * HPCA 2013

* [WebCore: Architectural Support for Mobile Web Browsing](http://www.yuhaozhu.com/pubs/isca14.pdf)
  * UT Austin
  * ISCA 2014

* [A limit study of JavaScript parallelism](http://ieeexplore.ieee.org/xpls/abs_all.jsp?arnumber=5649419)
  * University of Washington
  * IISWC 2010
  * [Notes](related-work-notes#a-limit-study-of-javascript-parallelism)

* [Optimizing Web Browser on Many Core Architectures](http://ieeexplore.ieee.org/xpls/abs_all.jsp?arnumber=6118943)
  * Chinese Academy of Sciences + Wayne State University
  * ICPDC 2011
  * Terrible paper; so no notes

## Other Works on Improving Browser Task's Performance

* [Smart Caching for Web Browsers](http://delivery.acm.org/10.1145/1780000/1772741/p491-zhang.pdf?ip=169.234.16.99&id=1772741&acc=ACTIVE%20SERVICE&key=CA367851C7E3CE77%2EE385B6E260950907%2E4D4702B0C3E38B35%2E4D4702B0C3E38B35&CFID=773108184&CFTOKEN=96473062&__acm__=1461092571_faf3749e491f2a63796ae5bf811efc79)
  * University of Science and Technology Hefei, China + Microsoft Research Asia + Hong Kong University of Science and Technology
  * WWW 2010

* [Mobile Web Browser Optimizations in the Cloud Era: A Survey](http://ieeexplore.ieee.org/xpls/abs_all.jsp?arnumber=6525571&tag=1)
  * Peking University 
  * SOSE 2013

# Related Documents

* [Survey of Parallel Context-free Parsing Techniques](http://citeseerx.ist.psu.edu/viewdoc/download?doi=10.1.1.26.6650&rep=rep1&type=pdf)
  * A survey of parallel parsing algorithms by Delft University of Technology
  * 1997

* [Browsing web 3.0 in 3.0 watts](http://www.cs.berkeley.edu/~bodik/talks/multicore-workshop-April-2008.pdf)
  * A presentation on parallelizing lexing and parsing  (slide 44 onward)
  * This presentation also talks about why courses on languages and compilers are useful. It has some interesting findings. 

* [Measuring Browser Performance](http://download.microsoft.com/download/4/1/E/41E87D81-DA93-4FCF-A8C8-1C098F0B848C/Measuring%20Browser%20Performance.pdf)
  * Microsoft's white paper on benchmarking a browser's performance.
  * [Notes](related-work-notes#measuring-browser-performance)

* [Parallel Webpage Layout](http://parlab.eecs.berkeley.edu/sites/all/parlab/files/playout.pdf)
  * Presentation on parallelizing overall layout (styling + layout)

* [Chapter 2 of the ParLab-book](http://www.msr-waypoint.net/en-us/um/redmond/about/collaboration/Par-lab-book/Chapter-2.pdf)
  * Ras Bodik (ParLab)

* [Towards parallelizing the layout engine of firefox](https://www.usenix.org/legacy/event/hotpar10/tech/slides/badea.pdf)
  * UC Irvine + Intel
  * USENIX workshop in HotPar 2010

* [Adrenaline Web Browser Demo](https://www.youtube.com/watch?v=TBcurpe89PI)
  * [Presentation with audio](https://www.usenix.org/conference/hotpar12/workshop-program/presentation/mai)
     * UIUC + Valkyrie Computer Systems + Qualcomm Research
     * USENIX workshop in HotPar'12

* [Google's patent on MACHINE LEARNING METHOD TO IDENTIFY INDEPENDENT TASKS FOR PARALLEL LAYOUT IN WEB BROWSERS](https://docs.google.com/viewer?url=patentimages.storage.googleapis.com/pdfs/US8510237.pdf)