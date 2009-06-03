From: David Rientjes <rientjes@google.com>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Wed, 3 Jun 2009 11:24:24 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.0906031119570.3366@chino.kir.corp.google.com>
References: <200905290230.16306.max@laiers.net> <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com> <alpine.DEB.1.10.0905282043390.32466@gentwo.org> <200905290309.33194.max@laiers.net> <alpine.DEB.1.10.0905290951340.17436@gentwo.org>
 <20090529150157.GT1065@one.firstfloor.org> <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org> <20090529163634.GW1065@one.firstfloor.org> <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org> <20090529182649.GZ1065@one.firstfloor.org>
 <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org> <alpine.DEB.2.00.0906021549450.8366@chino.kir.corp.google.com> <alpine.DEB.1.10.0906031003450.15621@gentwo.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1244053470; bh=smqa4juqULA3I1Je2YGX2yCTze4=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=HtIktXAYpsGedFzNnKWsRTTcOsFXmMn
	uURm31XsNF11YXNTfdPq0A3yb+nlHtTOlGGvC/dYfp1M/6+TKpoL5/Q==
In-Reply-To: <alpine.DEB.1.10.0906031003450.15621@gentwo.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Christoph Lameter <cl@linux-foundation.org>
Cc: Max Laier <max@laiers.net>, Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

On Wed, 3 Jun 2009, Christoph Lameter wrote:

> > I'm assuming that pgalloc_{zone} is being incremented correctly in
> > /proc/vmstat if you have CONFIG_VM_EVENT_COUNTERS enabled (and that you're
> > using a recent kernel, you never mentioned your version).
> >
> > Keep in mind the vm stat threshold which will purposefully neglect to
> > update ZVCs if it is not reached.
> 
> ZVCs will be updated after a second or so. The threshhold is to bound
> deviations within the ZVC update interval.
> 

The point is that you can see disagreement between NUMA_HIT and 
NR_FREE_PAGES depending on when you collect your statistics if the 
threshold has been reached for one ZVC and not another inside the 
interval.

This likely isn't the case for Max since it's easily reproducible; I would 
suggest checking the `count' for the allocating cpu's pcp from 
/proc/zoneinfo as I earlier described.
