From: Andrea Arcangeli <aarcange@redhat.com>
Subject: [PATCH] numa_emulation fix
Date: Fri, 16 Mar 2012 20:28:10 +0100
Message-ID: <1331926091-22548-1-git-send-email-aarcange@redhat.com>
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-mm@kvack.org, linux-numa@vger.kernel.org
Cc: Andi Kleen <andi@firstfloor.org>, Johannes Weiner <jweiner@redhat.com>, Andrew Morton <akpm@linux-foundation.org>

Hi,

basically without this various debug checks in AutoNUMA triggers and
the kernel crashes because a CPU can't belong to more than one node,
can it?

I've been using this fix for some time to develop in virt with fake
numa without problems (like real hardware).

Andrea Arcangeli (1):
  numa_emulation: fix cpumask_of_node()

 arch/x86/mm/numa_emulation.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)
