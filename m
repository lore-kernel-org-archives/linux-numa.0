From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 6/12] hugetlb:  add generic definition of NUMA_NO_NODE
Date: Thu, 8 Oct 2009 13:26:34 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910081325200.6998@chino.kir.corp.google.com>
References: <20091008162454.23192.91832.sendpatchset@localhost.localdomain> <20091008162533.23192.71981.sendpatchset@localhost.localdomain> <alpine.DEB.1.10.0910081616040.8030@gentwo.org>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1255033599; bh=SeymLeBDeuU118skgO8KM6FllZQ=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=aL6ae5lz55zQ6VLR0+gSSYz/LY9Tnvo
	XRDspqfGbBhEJLknJ0vLzxVDCh1yl12AYBumvpu7XS7ufVc1sKGW5bA==
In-Reply-To: <alpine.DEB.1.10.0910081616040.8030@gentwo.org>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Christoph Lameter <cl@linux-foundation.org>
Cc: Lee Schermerhorn <lee.schermerhorn@hp.com>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Andi Kleen <andi@firstfloor.org>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com

On Thu, 8 Oct 2009, Christoph Lameter wrote:

> 
> Would it not be good to convert all the uses of -1 to NUMA_NO_NODE as
> well?
> 

An obvious conversion that could immediately be made would be of NID_INVAL 
in the acpi code.  The x86 pci bus affinity handling also uses -1 to 
specify no node-specific affinity, so it sounds like a legitimate use case 
as well.

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
