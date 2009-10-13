From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 7/12] hugetlb:  add per node hstate attributes
Date: Mon, 12 Oct 2009 19:09:50 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910121906590.26949@chino.kir.corp.google.com>
References: <20091008162454.23192.91832.sendpatchset@localhost.localdomain> <20091008162539.23192.3642.sendpatchset@localhost.localdomain> <alpine.DEB.1.00.0910081339391.4765@chino.kir.corp.google.com> <1255096198.14370.65.camel@useless.americas.hpqcorp.net>
 <alpine.DEB.1.00.0910091511100.12760@chino.kir.corp.google.com> <1255362064.4344.105.camel@useless.americas.hpqcorp.net>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1255399798; bh=US5EDP0+hN6pyZvDXeJYvZzgn94=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=tgW8UnIMUj444BGiML8dxFdjM06O8xh
	G80HL78l7bdM60LLIfZ156ZARzvGOZTnuyAfYxTM3omTLLua9c5jdPg==
In-Reply-To: <1255362064.4344.105.camel@useless.americas.hpqcorp.net>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: linux-mm@kvack.org, linux-numa@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Andi Kleen <andi@firstfloor.org>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com

On Mon, 12 Oct 2009, Lee Schermerhorn wrote:

> > Hmm, does this really work for memory hot-remove?  If all memory is 
> > removed from a nid, does node_hstates[nid]->hstate_objs[] get updated 
> > appropriately?  I assume we'd never pass that particular kobj to 
> > kobj_to_node_hstate() anymore, but I'm wondering if the pointer would 
> > remain in the hstate_kobjs[] table.
> 
> Patch 11 is intended to address this.  The hotplug notifier, added by
> that patch, will call hugetlb_unregister_node() in the event all memory
> is removed from a node.  hugetlb_unregister_node() NULLs out the per
> node hstate_kobjs[] after freeing them.  This patch [7/12] handles node
> hot-plug--as opposed to memory hot-plug that transitions the node
> to/from the memoryless state.
> 

Ahh, I see it done in hugetlb_register_node(), thanks.

There's probably not much of a need to unregister the attributes if all 
memory is removed, anyway, subsequent allocation attempts on its node 
should simply fail.  It looks like your patches address node hotplug well, 
thanks for the clarification.

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
