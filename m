From: Cliff Wickman <cpw@sgi.com>
Subject: 2.0.10 release of libnuma/numactl
Date: Mon, 6 Oct 2014 08:08:47 -0500
Message-ID: <20141006130847.GA25279@sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

The current version of libnuma and numactl is now released as 2.0.10
  ftp://oss.sgi.com/www/projects/libnuma/download/numactl-2.0.10.tar.gz

There have only been a few changes in the past year:
- 131123 numactl: numactl check for NUMA available (Elena Ufimtseva)
- 140715 numactl: fix numactl --show  and preferrred node (Bill Gray)
- 140722 makefile: remove warning about missing .depend (Filipe Brandenburger)
- 140820 convert the build procedure to automake (Filipe Brandenburger)
Hardly enough to call a new 'release' perhaps.  But fixes that needed to
be released sometime.

Thanks to Filipe Brandenburger the source for numactl and libnuma is now
under git.  The tree can be cloned from https://github.com/numactl/numactl/

And the configure and make process are now built by automake.  See the
INSTALL file in the tree.

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651)683-7524 vnet 207524
(651)482-9347 home
