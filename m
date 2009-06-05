From: Andi Kleen <andi@firstfloor.org>
Subject: Re: [PATCH] numactl: Support dumping nodes of pages in shared memory segments
Date: Fri, 5 Jun 2009 20:37:55 +0200
Message-ID: <20090605183755.GK1065@one.firstfloor.org>
References: <20090605093324.GA6159@basil.nowhere.org> <20090605135425.GA30770@sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20090605135425.GA30770@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

On Fri, Jun 05, 2009 at 08:54:25AM -0500, Cliff Wickman wrote:
> 
> Thanks Andi.  I tested and applied your patch.
> It's part of numactl-2.0.3-rc4.tar.gz
> (ftp://oss.sgi.com/www/projects/libnuma/download/)
> 
> 
> 
> It's been a year(!) since the 2.0.2 release.
> 
> I think it's about time to release the current libnuma/numactl as 2.0.3.
> Does anyone have other fixes or enhancements forthcoming?

I got a request to display large pages in --hardware. Haven't had time
to code that up yet. I'll be also gone for the next two weeks.

You probably don't want to delay a release for that long, i can submit it after
I'm back.

-Andi

-- 
ak@linux.intel.com -- Speaking for myself only.
