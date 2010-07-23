From: Andi Kleen <andi@firstfloor.org>
Subject: Re: time for libnuma/numactl 2.0.4 release
Date: Fri, 23 Jul 2010 17:06:31 +0200
Message-ID: <20100723150631.GD8127@basil.fritz.box>
References: <E1OcIHL-0007Oq-IU@eag09.americas.sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <E1OcIHL-0007Oq-IU@eag09.americas.sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: linux-numa@vger.kernel.org

On Fri, Jul 23, 2010 at 08:27:07AM -0500, Cliff Wickman wrote:
> 
> Hi linux-numa members,
> 
> The last release of libnuma and numactl was 2.0.3, in June 2009.
> Since then there have been 11 patches, in the period Aug2009-May2010.
> 
> ftp://oss.sgi.com/www/projects/libnuma/download/numactl-2.0.4-rc3.tar.gz
> 
> The patch list since last release:
> 0908 Anton Blanchard  libnuma: Fix issue with numactl --hardware on sparse cpumaps
> 0908 Neil Horman      libnuma: introduce DSO destructor to free allocated memory
> 0912 Andi Kleen       Fix make clean for tests in numactl-2.0.4-rc1
> 1001 Sharyathi Nagesh Fix to numa_node_to_cpus_v2
> 1002 Ian Wienand      correct and clarify the numa_node_to_cpus() man page
> 1002 Mike MacCana     Correct terminology. ('physical cpus')
> 1004 Lee Schermerhorn Fix libnuma numa_num_{task vs thread}_{cpu|node}s() naming discrepancy
> 1004 Cliff Wickman    removed trailing spaces
> 1005 Thomas Renninger Fix CPUless nodes numactl --hardware output
> 1006 Jan Beulich      libnuma: enumerate CPUs correctly
> 1006 Jan Beulich      libnuma: fix memory corruption
> 
> Any missing?  Anything to add?

I did a quick test build of the RC and it seems to work. Not done a lot 
of testing though.

-Andi

-- 
ak@linux.intel.com -- Speaking for myself only.
