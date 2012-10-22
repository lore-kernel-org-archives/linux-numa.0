From: Jon Stanley <jonstanley@gmail.com>
Subject: Re: numactl using it's own affinity to determine CPU set
Date: Mon, 22 Oct 2012 16:12:45 -0400
Message-ID: <CALY6xnigpTnSM0rm9QZO4E7OZ-Qz0Wi0hi+61GpvFGU2NkB8Lg@mail.gmail.com>
References: <CALY6xnjEHtoTjiPU=jTDSppKkYdCqZMC-tnNYYf54zbMzhZeTQ@mail.gmail.com>
 <20121022194141.GT16230@one.firstfloor.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:from:date:message-id:subject:to
         :cc:content-type;
        bh=5O7DwPLrxLbOuZQvsQDLCzzunFtUdPmLKnyMWS+tQeI=;
        b=JrIHaN9TN2v6C7fLPBH/meUldH6rP9xrIiS6CJzPiCKkkF86xQzq1eKTHyMbsKECJv
         BWzYBDZShWvHkaAp4MRtUsEuD/vTYARuJALH4hnaouaFKR6PyuXnFUUMWQx+//eRCGg7
         j8B0cHghy7ZduhOg0WA+Uncli1Tfy1LCzjCX03zpqS8o8P+t2WT8nE3uzV9+JQ54Nqhn
         YK03QY6X3we62vgSLnQ4m3OlZwq0GU+ov04po4BIHaKrmK9GkEAvzUYMfJVepb/rMoXl
         Js8Ojd8VpY6XGpLiDcMQ/xkDtOoiikoTZUH4c57hjSwM2fiXgFPTeezPakYvpu3QB0rt
         8eIA==
In-Reply-To: <20121022194141.GT16230@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org, pholasek@redhat.com

On Mon, Oct 22, 2012 at 3:41 PM, Andi Kleen <andi@firstfloor.org> wrote:
> That was done intentional at some point to handle cpusets.
> numactl 1.0 or so didn't have that problem.

I'll happily admit to not being an expert here :)

However, I thought that the concept of cpusets was that if you
attempted to set affinity outside of your cpuset, that would silently
fail. I assume that the reason that libnuma didn't want to set outside
of it's own affinity mask is to avoid such a silent failure?

Also, I question the Real World(TM) prevalence of cpusets.

> However it's unclear if it's really bug.

Not sure if I'd call it a bug since it was intentional, but sure would
call it an unexpected change in behavior :)
