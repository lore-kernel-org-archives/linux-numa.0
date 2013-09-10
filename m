From: Cliff Wickman <cpw@sgi.com>
Subject: Re: [PATCH 0/2] follow-up patches for new --all option
Date: Tue, 10 Sep 2013 13:25:04 -0500
Message-ID: <20130910182504.GA11685@sgi.com>
References: <1378818797-32280-1-git-send-email-pholasek@redhat.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <1378818797-32280-1-git-send-email-pholasek@redhat.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Petr Holasek <pholasek@redhat.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

Hi Petr,

On Tue, Sep 10, 2013 at 03:13:15PM +0200, Petr Holasek wrote:
> Hi all,
> 
> Following two patches add description of new numa_run_on_node_mask all function
> to library manpage and unit test for regression testsuite.
> 
> Patches are on top of 2.0.9-rc4.

Okay thanks.  
I tested on medium sized x86_64 and ia64 systems.

These two are applied and published in 2.0.9-rc5.

-Cliff
> 
> Petr Holasek (2):
>   libnuma: new function numa_run_on_node_mask_all added to library
>     manpage
>   libnuma: added regression test for new --all option
> 
>  numa.3          |  12 ++++++-
>  test/bind_range | 104 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  test/regress2   |   1 +
>  3 files changed, 116 insertions(+), 1 deletion(-)
>  create mode 100755 numactl-2.0.9-rc4/test/bind_range
> 
> -- 
> 1.8.1.4

-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
