From: David Rientjes <rientjes@google.com>
Subject: Re: [patch] mm: clear node in N_HIGH_MEMORY and stop kswapd when
 all memory is offlined
Date: Wed, 7 Oct 2009 12:53:28 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910071251080.1928@chino.kir.corp.google.com>
References: <20091006031739.22576.5248.sendpatchset@localhost.localdomain> <20091006031924.22576.35018.sendpatchset@localhost.localdomain> <alpine.DEB.1.00.0910070043140.16136@chino.kir.corp.google.com>
 <1254934087.4483.227.camel@useless.americas.hpqcorp.net>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1254945214; bh=WkZE79LEXiqd9AgNjwbYNG7KFag=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=cpSQGHZwEspLWJ1biuD8xL4sdSPcXOo
	Wco3qieiHTYxMF/f7O+9AIEk0vEImzVMredGOGuj2v7JLi2lyuuFpDg==
In-Reply-To: <1254934087.4483.227.camel@useless.americas.hpqcorp.net>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, Christoph Lameter <cl@linux-foundation.org>, eric.whitney@hp.com, Yasunori Goto <y-goto@jp.fujitsu.com>

On Wed, 7 Oct 2009, Lee Schermerhorn wrote:

> What shall we do with this for the huge pages controls series?  
> 
> Options:
> 
> 1) leave series as is, and note that it depends on this patch?
> 
> 2) Include this patch [or the subset that clears the N_HIGH_MEMORY node
> state--maybe leave the kswapd handling separate?] in the series?
> 

Probably do the same thing as my "nodemask: make NODEMASK_ALLOC more 
general" patch: add it to your series as a predecessor to v9's patch 11 in 
v10 with

	From: David Rientjes <rientjes@google.com>

as the very first line and pick up my sign-off.  Please cc the same people 
that I did on this patch and add a couple more for the kswapd review that 
Christoph requested:

	Cc: Rafael J. Wysocki <rjw@sisk.pl>
	Cc: Rik van Riel <riel@redhat.com>

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
