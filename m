From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 4/4] hugetlb: add per node hstate attributes
Date: Fri, 14 Aug 2009 16:53:16 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.0908141649500.26836@chino.kir.corp.google.com>
References: <20090729181139.23716.85986.sendpatchset@localhost.localdomain> <20090729181205.23716.25002.sendpatchset@localhost.localdomain> <9ec263480907301239i4f6a6973m494f4b44770660dc@mail.gmail.com> <20090731103632.GB28766@csn.ul.ie>
 <1249067452.4674.235.camel@useless.americas.hpqcorp.net> <alpine.DEB.2.00.0908141532510.23204@chino.kir.corp.google.com> <20090814160830.e301d68a.akpm@linux-foundation.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1250294003; bh=/8cEKZyn/2fFcRi8y+pI3nyHAlc=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=mTESMc8eT5Uwpo88HfBGsz2LDY4N9DD
	vUg7TsgRAcoT2Myf9SaYPuv64UhZr9as8FaQ3Yvaif77fpInLCYWksA==
In-Reply-To: <20090814160830.e301d68a.akpm@linux-foundation.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lee Schermerhorn <Lee.Schermerhorn@hp.com>, Mel Gorman <mel@csn.ul.ie>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Greg Kroah-Hartman <gregkh@suse.de>, nacc@us.ibm.com, Andi Kleen <andi@firstfloor.org>, agl@us.ibm.com, apw@canonical.com, eric.whitney@hp.com

On Fri, 14 Aug 2009, Andrew Morton wrote:

> On Fri, 14 Aug 2009 15:38:43 -0700 (PDT)
> David Rientjes <rientjes@google.com> wrote:
> 
> > Andrew, Lee, what's the status of this patchset?
> 
> All forgotten about as far as I'm concerned.  It was v1, it had "rfc"
> in there and had an "Ick, no, please don't do that" from Greg.  I
> assume Greg's OK with the fixed-up version.
> 
> 

I think Greg's concerns were addressed in the latest revision of the 
patchset, specifically http://marc.info/?l=linux-mm&m=124906676520398.

Maybe the more appropriate question to ask is if Mel has any concerns 
about adding the per-node hstate attributes either as a substitution or as 
a complement to the mempolicy-based allocation approach.  Mel?

Lee, do you have plans to resend the patchset including the modified kobj 
handling?
