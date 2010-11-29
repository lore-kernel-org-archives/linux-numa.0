From: Cliff Wickman <cpw@sgi.com>
Subject: Re: numa_get_mems_allowed bug
Date: Mon, 29 Nov 2010 15:09:01 -0600
Message-ID: <20101129210901.GA9364@sgi.com>
References: <AANLkTi=hURt9Sq7ZB3YMtb_B3mpedbbyyu6GLTLcGEOg@mail.gmail.com> <AANLkTi=2atfbYrA7+ffB4yJthCkFxKw72vYz1g9qQvFD@mail.gmail.com> <20101129193510.GC15763@basil.fritz.box>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20101129193510.GC15763@basil.fritz.box>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: michael.m.spiegel@gmail.com
Cc: andi@firstfloor.org, linux-numa@vger.kernel.org

On Mon, Nov 29, 2010 at 08:35:11PM +0100, Andi Kleen wrote:
> On Mon, Nov 29, 2010 at 02:19:29PM -0500, Michael Spiegel wrote:
> > To stimulate some discussion, here is the patch file for the issue.
> > It does the appropriate error checking.  The patch does not use
> > getpol(), my question was whether it should call the function or not.
> 
> Patch looks good to me. getpol() is just a utility function.
> -Andi

Okay, thanks for the patch Michael.   And Andi's review.

It's rolled into ftp://oss.sgi.com/www/projects/libnuma/download/
    numactl-2.0.6-rc4.tar.gz

Version 2.0.6 is awaiting a new feature from Andi.  It includes Tim
Pepper's fixes.  See the CHANGES file for a list.

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
