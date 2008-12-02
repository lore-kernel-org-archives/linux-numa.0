From: Andi Kleen <andi@firstfloor.org>
Subject: Re: Kernel sees incorrect topology on 4-node Opteron
Date: Tue, 2 Dec 2008 12:20:37 +0100
Message-ID: <20081202112037.GB6703@one.firstfloor.org>
References: <20081202093636.GB16085@anakin.ifi.uio.no>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20081202093636.GB16085@anakin.ifi.uio.no>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Zeljko Vrba <zvrba@ifi.uio.no>
Cc: linux-numa@vger.kernel.org

> The topology configuration has also been experimentally confirmed.

The kernel only reports/uses what the BIOS reports through the ACPI
SLIT table. Or in your case it might be also a fallback for no or incorrect 
information.  You're should complain to your system vendor.

-Andi

-- 
ak@linux.intel.com
