From: Cyrill Gorcunov <gorcunov@openvz.org>
Subject: Re: [patch -mm] acpi: remove NID_INVAL
Date: Wed, 28 Oct 2009 17:53:25 +0300
Message-ID: <20091028145325.GA5316@lenovo>
References: <20091008162454.23192.91832.sendpatchset@localhost.localdomain> <20091008162533.23192.71981.sendpatchset@localhost.localdomain> <alpine.DEB.1.10.0910081616040.8030@gentwo.org> <alpine.DEB.1.00.0910081325200.6998@chino.kir.corp.google.com> <alpine.DEB.2.00.0910271442250.30270@chino.kir.corp.google.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:received:sender:received:date:from:to
         :cc:subject:message-id:references:mime-version:content-type
         :content-disposition:in-reply-to:user-agent;
        bh=xjKbgGznXRXBNH+hp8Skep63h019M73e214ao8iGGl8=;
        b=wJC83SzgqteKsfvoCo5FvJkPbB2LFrQkqJjveJkWAQOZJiX/5nw3vab7uphfkeCUR5
         s214qgOinnK+v1YZ3BXgkwovxHDe80WdIW0InJphVpSL6lIkSpCtHUtyJUMH3QfRrHH2
         gYqgCtQ3Lg3n2L/8JCxnrudVHkjxVD/y4svNs=
Content-Disposition: inline
In-Reply-To: <alpine.DEB.2.00.0910271442250.30270@chino.kir.corp.google.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: David Rientjes <rientjes@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Lee Schermerhorn <lee.schermerhorn@hp.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org, Len Brown <lenb@kernel.org>, Christoph Lameter <cl@linux-foundation.org>

[David Rientjes - Tue, Oct 27, 2009 at 02:44:14PM -0700]
| NUMA_NO_NODE has been exported globally and thus it can replace NID_INVAL
| in the acpi code.
| 
| Also removes the unused acpi_unmap_pxm_to_node() function.
| 
| Cc: Len Brown <lenb@kernel.org>
| Cc: Cyrill Gorcunov <gorcunov@openvz.org>
| Cc: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
| Signed-off-by: David Rientjes <rientjes@google.com>
| ---
|  Depends on Lee Schermerhorn's hugetlb patchset in mmotm-10132113.
| 

Thanks David! My Ack if needed.

	-- Cyrill
