From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 7/12] hugetlb:  add per node hstate attributes
Date: Fri, 9 Oct 2009 15:10:15 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910091507350.12760@chino.kir.corp.google.com>
References: <20091008162454.23192.91832.sendpatchset@localhost.localdomain> <20091008162539.23192.3642.sendpatchset@localhost.localdomain> <alpine.DEB.1.00.0910081339391.4765@chino.kir.corp.google.com>
 <1255093027.14370.35.camel@useless.americas.hpqcorp.net>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1255126223; bh=6CYflP7TLxgaVVSDwyvsgI3h+NE=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=SO8DRiZSclsx/03Cxm/J2SFRkhWlZOL
	ILLvNgIzdO/kgrHzBIWtz5pFCgI0hVNzscKkWLmM7Hi3d5Adw6MycFA==
In-Reply-To: <1255093027.14370.35.camel@useless.americas.hpqcorp.net>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: linux-mm@kvack.org, linux-numa@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Andi Kleen <andi@firstfloor.org>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com

On Fri, 9 Oct 2009, Lee Schermerhorn wrote:

> > > +static void hugetlb_register_all_nodes(void)
> > > +{
> > > +	int nid;
> > > +
> > > +	for (nid = 0; nid < nr_node_ids; nid++) {
> > > +		struct node *node = &node_devices[nid];
> > > +		if (node->sysdev.id == nid)
> > > +			hugetlb_register_node(node);
> > > +	}
> > 
> > This looks like another use of for_each_node_mask over N_HIGH_MEMORY.  I 
> > previously asked if the check for node->sysdev.id == nid is still 
> > necessary at this point?
> 
> 
> Sorry.  The check for sysdev.id == nid is there to ensure that this node
> sysdev has been registered when this function is called.  nr_node_ids is
> the maximum node id seen so far, but we can't assume that all nodes
> 0..nr_node_ids are present/on-line.  
> 
> As for using for_each_node_mask:  I think that would be OK.  This code
> works because hugetlb_register_node() filters out nodes w/o memory; so
> only visiting nodes with memory should work as well.  We can change this
> [for consistency] with an incremental patch, if you like.  
> 
> I'd hate to respin V11 for just this.  But, if we have to for other
> reasons, I'll [try to remember to] do this.
> 

I don't think it's necessary for a v11, I'd like to see this patchset 
(perhaps minus patch 12/12 until we figure out whether it's actually 
needed or not) added to -mm and then work on it there.  This particular 
case is only a small cleanup, but my curiosity really laid more in why 
node->sysdev.id == nid was necessary instead of simply using 
for_each_node_mask(nid, node_states[N_HIGH_MEMORY]) since that should 
certainly be a subset of for_each_online_node(nid).

Thanks for the clarification, we can do an incremental patch on -mm once 
it's merged.

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
