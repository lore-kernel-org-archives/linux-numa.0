From: Neil Horman <nhorman@tuxdriver.com>
Subject: Re: numactl download site hosed?
Date: Fri, 15 Oct 2010 20:27:29 -0400
Message-ID: <20101016002729.GB6986@localhost.localdomain>
References: <20101015200753.GE22294@hmsreliant.think-freely.org>
 <20101015202039.GD25620@basil.fritz.box>
 <20101015233003.GA2691@localhost.localdomain>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20101015233003.GA2691@localhost.localdomain>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: cpw@sgi.com, linux-numa@vger.kernel.org

On Fri, Oct 15, 2010 at 07:30:03PM -0400, Neil Horman wrote:
> On Fri, Oct 15, 2010 at 10:20:39PM +0200, Andi Kleen wrote:
> > On Fri, Oct 15, 2010 at 04:07:53PM -0400, Neil Horman wrote:
> > > Hey guys-
> > > 	Is something up with the d/l site for numactl/libnuma?
> > > 
> > > ftp://oss.sgi.com/www/projects/libnuma/download
> > > 
> > > Seems to be completely non-responsive and has been for a few days.  Any ETA on a
> > > fix?
> > 
> > Neil,
> > 
> > I just downloaded a file from there and it works fine for me.
> > Could it be a problem on your end?
> > 
> It could be, but Its been like this for several days (about 4), and I've gotten
> the error from 2 locations now.  I'll see if I can pin down the error a little
> better
> Neil
> 
Please ignore me.  figured out my problem.  Turns out the ftp clients in firefox
and chrome aren't speaking to oss.sgi.com properly.  A command line client works
just fine.

Sorry for the noise
Neil

> > -Andi
> > -- 
> > ak@linux.intel.com -- Speaking for myself only.
> > --
> > To unsubscribe from this list: send the line "unsubscribe linux-numa" in
> > the body of a message to majordomo@vger.kernel.org
> > More majordomo info at  http://vger.kernel.org/majordomo-info.html
> > 
> --
> To unsubscribe from this list: send the line "unsubscribe linux-numa" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html
> 
