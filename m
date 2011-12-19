From: Cliff Wickman <cpw@sgi.com>
Subject: numactl/libnuma 2.0.8-rc3
Date: Mon, 19 Dec 2011 09:12:54 -0600
Message-ID: <20111219151254.GA16537@sgi.com>
References: <1323891518-1493-1-git-send-email-andi@firstfloor.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <1323891518-1493-1-git-send-email-andi@firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org, Andi Kleen <ak@linux.intel.com>


All 8 of Andi's recent patches are in numactl-2.0.8-rc3.tar.gz
  (ftp://oss.sgi.com/www/projects/libnuma/download/)

2.0.8-rc3
- 111214 Add "same" nodemask alias to numactl (Andi Kleen)
- 111214 Add constructors for numa_init/exit (Andi Kleen)
- 111214 Add use of glibc syscall stub where possible (Andi Kleen)
- 111214 Fix regress1 to show all the problems before exiting (Andi Kleen)
- 111214 Add IO affinity support (Andi Kleen)
- 111214 Clean regression test temp files (Andi Kleen)
- 111214 Add an option to memhog to disable transparent huge pages (Andi Kleen)
- 111214 Fix the test suite on systems that force THP, disable them (Andi Kleen)

Andi welcomes further testing.

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
