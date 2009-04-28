From: Cliff Wickman <cpw@sgi.com>
Subject: Re: [PATCH 0/8] numactl/libnuma - Fixes and Cleanup
Date: Tue, 28 Apr 2009 14:38:39 -0500
Message-ID: <20090428193839.GA13452@sgi.com>
References: <20090428163621.24945.95516.sendpatchset@localhost.localdomain>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20090428163621.24945.95516.sendpatchset@localhost.localdomain>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <lee.schermerhorn@hp.com>
Cc: Cliff Wickman <cpi@sgi.com>, Kornilios Kourtis <kkourt@cslab.ece.ntua.gr>, Brice Goglin <Brice.Goglin@inria.fr>, linux-numa@vger.kernel.org, eric.whitney@hp.com

Hi Lee,

On Tue, Apr 28, 2009 at 12:36:21PM -0400, Lee Schermerhorn wrote:
> This is a series of patches to the numactl/libnuma package, against
> numactl-2.0.3-rc2.  A couple of these patches include hunks that may
> be or are already in the Cliff's tree--see the patch descriptions. 
> I've included them here as these are what I've tested with.
> 
> + libnuma:  
> ++  fix apparent bitmask memory leaks;
> ++  always return freeable bitmask pointers, instead of pointers to
>     libnuma exported masks such as numa_no_nodes_ptr
> ++  fix parsing of /proc/self/status cpu and node masks in
>     set_thread_constraints.
> 
> + numademo:
> ++  add extra loop in memtest() to eliminate page allocation overhead
>     from bandwidth stats.
> 
> + Makefile:
> ++ define LIBNUMA_SO and use throughout the Makefile to support
>    multiple versions on a system.
> 
> + test/checkaffinity:
> ++  fix test expression to work if numactl should fail.
> 
> 
> Pick and choose as you see fit, Cliff.

Thanks for all the clean-up.

I have applied your patches and tested on ia64 (8 nodes).
patch1: (but not the hunks that Kornilios had supplied)
patch2: bitmask memory leaks numa_tonode_memory()
        numa_get_interleave_mask_v1() numa_run_on_node_mask_v2()
patch3: leaks in numa_get_membind_v1() numa_get_run_node_mask_v1()
        numa_get_run_node_mask_v1() numa_get_run_node_mask_v2 numa_run_on_node()
patch4: return freeable bitmasks
patch5: parsing of /proc/self (extends Brice's)
patch6: numademo memtest page allocation overhead
patch8: test/checkaffinity script

I did not apply patch 7.  I think you and Andi agreed on that.


The tarball is
ftp://oss.sgi.com/www/projects/libnuma/download/numactl-2.0.3-rc3.tar.gz


-Cliff
-- 
Cliff Wickman
Silicon Graphics, Inc.
cpw@sgi.com
(651) 683-3824
