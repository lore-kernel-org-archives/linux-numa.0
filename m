From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 6/6] hugetlb:  update hugetlb documentation for mempolicy
 based management.
Date: Mon, 14 Sep 2009 12:15:43 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0909141214170.14000@chino.kir.corp.google.com>
References: <20090908200451.GA6481@csn.ul.ie> <alpine.DEB.1.00.0909081307100.13678@chino.kir.corp.google.com> <20090908214109.GB6481@csn.ul.ie> <alpine.DEB.1.00.0909081527320.26432@chino.kir.corp.google.com> <20090909081631.GB24614@csn.ul.ie>
 <alpine.DEB.1.00.0909091335050.7764@chino.kir.corp.google.com> <20090910122641.GA31153@csn.ul.ie> <alpine.DEB.1.00.0909111507540.22083@chino.kir.corp.google.com> <20090914133329.GC11778@csn.ul.ie> <1252937748.17132.111.camel@useless.americas.hpqcorp.net>
 <20090914154112.GD11778@csn.ul.ie>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1252955749; bh=m20fw0tdh/gSGS+XCxvA1W5UKb8=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=XHlsI1lp8rg9YBn7uiIHJI7UfFD7WcQ
	NmYEaGQA/Qd4NMeb8fCnfdZ3zD0/VMySKPlErg1gX6wlV+LtmlfZtOQ==
In-Reply-To: <20090914154112.GD11778@csn.ul.ie>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Mel Gorman <mel@csn.ul.ie>
Cc: Lee Schermerhorn <Lee.Schermerhorn@hp.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, Nishanth Aravamudan <nacc@us.ibm.com>, linux-numa@vger.kernel.org, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, Eric Whitney <eric.whitney@hp.com>, Randy Dunlap <randy.dunlap@oracle.com>

On Mon, 14 Sep 2009, Mel Gorman wrote:

> > > > > diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> > > > > index 83decd6..68abef0 100644
> > > > > --- a/mm/hugetlb.c
> > > > > +++ b/mm/hugetlb.c
> > > > > @@ -1244,6 +1244,7 @@ static int adjust_pool_surplus(struct hstate *h, nodemask_t *nodes_allowed,
> > > > >  	return ret;
> > > > >  }
> > > > >  
> > > > > +#define NUMA_NO_NODE_OBEY_MEMPOLICY (-2)
> > 
> > How about defining NUMA_NO_NODE_OBEY_MEMPOLICY as (NUMA_NO_NODE - 1)
> > just to ensure that it's different.  Not sure it's worth an enum at this
> > point.  NUMA_NO_NODE_OBEY_MEMPOLICY is private to hugetlb at this time.
> > 
> 
> That seems reasonable.
> 

If the nodemask allocation is moved to the sysctl handler and nodemask_t 
is passed into set_max_huge_pages() instead of nid, you don't need 
NUMA_NO_NODE_OBEY_MEMPOLICY at all, though.
