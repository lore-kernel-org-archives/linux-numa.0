From: David Rientjes <rientjes@google.com>
Subject: Re: move_pages fails on 2 node system
Date: Wed, 17 Sep 2014 13:26:31 -0700 (PDT)
Message-ID: <alpine.DEB.2.02.1409171324430.28545@chino.kir.corp.google.com>
References: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com> <alpine.DEB.2.02.1409161322250.27041@chino.kir.corp.google.com> <CADU+-uBRSNurUQt0SKun+7WO9uyiPuLmQJGrRjJ1Gyr=BXS8xQ@mail.gmail.com> <alpine.DEB.2.02.1409161538240.971@chino.kir.corp.google.com>
 <CAFpQJXXViCbqcWxtHa2A1dN-gNOLg3_n7Q+HAXU14bv3S2LuVw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:to:cc:subject:in-reply-to:message-id:references
         :user-agent:mime-version:content-type;
        bh=ghsai+cbZpaxXM3v1O15TS+QmzeTnG5UByscqCzxhtg=;
        b=WQxd49BmjvcwDJW6XICsAKtTNuwH4pJzCZQlGoSF5BUP0RVFPbXjRiHiagDaBdXof9
         JdHwZWgvDLgB2vkQHMosA/xHFvnYxsulus6muxcESKUPHSWZmWq9Nx6gsBo2ZkkLbhF1
         sbN7J9b+kfnTT7BXT1Y0ZhwTUr2u35aLNK28dUn4t7aGP6n7BrZA2MtXo58YPn0P+8pI
         YS6W6zGkmGg0d61nT/Xwxt9RX+B/qdFiIp1WGr95GZQZZVDL+Eg3ic1OoQJze85HqZuc
         TJM/LWC4E4ZZGlcWITMWaVRq7XIeQbUq/dnq38amovJKe13CNZAKLuNU+nVtWczq/z5n
         eIlg==
In-Reply-To: <CAFpQJXXViCbqcWxtHa2A1dN-gNOLg3_n7Q+HAXU14bv3S2LuVw@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Cc: Filipe Brandenburger <filbranden@google.com>, linux-numa@vger.kernel.org

On Wed, 17 Sep 2014, Ganapatrao Kulkarni wrote:

> yes, one more bug(likely), if no nodes, this function should return
> -1, but it returns 0.
> for no nodes case, if function returns -1, then +1 makes sense for all cases.
> --- libnuma.c.orig      2014-09-17 08:58:21.119671188 +0530
> +++ libnuma.c   2014-09-17 08:59:14.731333190 +0530
> @@ -330,7 +330,7 @@
> 
>         d = opendir("/sys/devices/system/node");
>         if (!d) {
> -               maxconfigurednode = 0;
> +               maxconfigurednode = -1;
>         } else {
>                 while ((de = readdir(d)) != NULL) {
>                         int nd;
> 

It would probably be helpful to just create a new num_nodes() function and 
comment all this so it's clear.  There's also the possibility of 
memoryless nodes on both powerpc and x86, so if the context is strictly 
counting nodes that include memory, a num_mem_nodes() function would also 
be helpful.
