From: Ananya Muddukrishna <ananya@kth.se>
Subject: How to make =?utf-8?b?Z2V0X21lbXBvbGljeQ==?= return a node id list for an address range?
Date: Mon, 9 Jan 2012 09:09:30 +0000 (UTC)
Message-ID: <loom.20120109T094056-260@post.gmane.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: linux-numa@vger.kernel.org

Hi,

Given a range of virtual addresses (begin and end) which are allocated using 
MPOL_INTERLEAVE, is there a quick way to know how this range is mapped to 
different NUMA nodes? In particular, I would like to have a weighted node-id 
list, where each node id in the list indicates how many address (or pages) are 
mapped to it, similar to what is seen in /proc/<proc_id>/numa_maps.

I am thinking of doing this by using get_mempolicy(MPOL_F_NODE|MPOL_F_ADDR) for 
every address in the range. This can be optimized for full correctness if I know 
the starting address of all pages contained in the range. Can you give me some 
tips on how to obtain that?

Thank you!
Best regards,
Ananya





