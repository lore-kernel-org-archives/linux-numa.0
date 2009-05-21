From: Cliff Wickman <cpw@sgi.com>
Subject: Re: numctl build fix with -Werror=format-security
Date: Thu, 21 May 2009 10:08:07 -0500
Message-ID: <20090521150807.GA2366@sgi.com>
References: <pan.2009.05.21.13.04.30@telenet.be>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <pan.2009.05.21.13.04.30@telenet.be>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Frederik Himpe <fhimpe@telenet.be>
Cc: linux-numa@vger.kernel.org

Hi Frederik,

The patch (fix to a printf in migspeed.c) compiles and works okay.  

It's now included in 2.0.3-rc3
(ftp://oss.sgi.com/www/projects/libnuma/download/)

Thanks.

On Thu, May 21, 2009 at 01:04:32PM +0000, Frederik Himpe wrote:
> On Mandriva, this patch is needed to build numa 2.0.3-rc3 with the -
> Werror=format-security gcc CFLAG.
> 
> http://svn.mandriva.com/cgi-bin/viewvc.cgi/packages/cooker/numactl/current/SOURCES/numactl-2.0.2-fix-fmt-errors.patch?view=co
> 
> Can you check this patch and include it if it's correct?
> 
> -- 
> Frederik Himpe

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
