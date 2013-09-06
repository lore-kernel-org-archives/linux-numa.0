From: Andi Kleen <andi@firstfloor.org>
Subject: Re: [PATCH 2/2] libnuma: new function numa_run_on_node_mask_all was added to libnuma
Date: Fri, 06 Sep 2013 12:24:43 -0700
Message-ID: <87mwnphhxg.fsf@tassilo.jf.intel.com>
References: <1378478037-14996-1-git-send-email-pholasek@redhat.com>
	<1378478037-14996-3-git-send-email-pholasek@redhat.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Petr Holasek <pholasek@redhat.com> writes:

> ---
>  libnuma.c         | 46 ++++++++++++++++++++++++++++++++++++++++++++++
>  numa.h            |  2 ++
>  versions.ldscript |  8 ++++++++
>  3 files changed, 56 insertions(+)

Can you add the new functions to the numa manpage too?

Other than that it looks good, although it would have been 
nice to share code a bit more.

-Andi

-- 
ak@linux.intel.com -- Speaking for myself only
