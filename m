From: Cliff Wickman <cpw@sgi.com>
Subject: time for libnuma/numactl 2.0.4 release
Date: Fri, 23 Jul 2010 08:27:07 -0500
Message-ID: <E1OcIHL-0007Oq-IU@eag09.americas.sgi.com>
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org


Hi linux-numa members,

The last release of libnuma and numactl was 2.0.3, in June 2009.
Since then there have been 11 patches, in the period Aug2009-May2010.

ftp://oss.sgi.com/www/projects/libnuma/download/numactl-2.0.4-rc3.tar.gz

The patch list since last release:
0908 Anton Blanchard  libnuma: Fix issue with numactl --hardware on sparse cpumaps
0908 Neil Horman      libnuma: introduce DSO destructor to free allocated memory
0912 Andi Kleen       Fix make clean for tests in numactl-2.0.4-rc1
1001 Sharyathi Nagesh Fix to numa_node_to_cpus_v2
1002 Ian Wienand      correct and clarify the numa_node_to_cpus() man page
1002 Mike MacCana     Correct terminology. ('physical cpus')
1004 Lee Schermerhorn Fix libnuma numa_num_{task vs thread}_{cpu|node}s() naming discrepancy
1004 Cliff Wickman    removed trailing spaces
1005 Thomas Renninger Fix CPUless nodes numactl --hardware output
1006 Jan Beulich      libnuma: enumerate CPUs correctly
1006 Jan Beulich      libnuma: fix memory corruption

Any missing?  Anything to add?

If not, I'll declare a 2.0.4 release soon.
(yes, I said that in June, but I had an email problem and had not applied
 some patches, so delayed for some more test time)

Thanks.
-Cliff
