From: David Rientjes <rientjes@google.com>
Subject: Re: move_pages fails on 2 node system
Date: Tue, 16 Sep 2014 15:38:38 -0700 (PDT)
Message-ID: <alpine.DEB.2.02.1409161538240.971@chino.kir.corp.google.com>
References: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com> <alpine.DEB.2.02.1409161322250.27041@chino.kir.corp.google.com> <CADU+-uBRSNurUQt0SKun+7WO9uyiPuLmQJGrRjJ1Gyr=BXS8xQ@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:to:cc:subject:in-reply-to:message-id:references
         :user-agent:mime-version:content-type;
        bh=cCJnSERwmakRYccAO4qGZOBrMXAHVs3v+HcBW1Vyh4I=;
        b=n4JGZoOAYMmfWw+dCWP7gxtqXZxXu9/i1sH6Ju9nNBob74ISKuz06yQvGwBWa96bOI
         0vLTJaDBjwgleCBN9s2F5QizMFDMoklwgnI/4ewLns9NwvFPa0pPGDXLli4OA5tPTAtb
         7qdsNQQkQ+o+pgDzm8abrUJUEmX9IvD2P4YIxKh2c60keArKAJiNwcBmeHld38ktsFkm
         GBIw2kfTsyJsMGPGsjYJQ8gfGz5zH04Vs5qe3V3NzNPCiV4yKcM1Y/k5K5AzQcXZNGtk
         8fe7XLlmhhaeEI79/+V4JqxTgBBzYldvDh7k9EIRahTVcwikkUTGsTx7axTrqAIFjow0
         IPgw==
In-Reply-To: <CADU+-uBRSNurUQt0SKun+7WO9uyiPuLmQJGrRjJ1Gyr=BXS8xQ@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Filipe Brandenburger <filbranden@google.com>
Cc: Ganapatrao Kulkarni <gpkulkarni@gmail.com>, linux-numa@vger.kernel.org

On Tue, 16 Sep 2014, Filipe Brandenburger wrote:

> On Tue, Sep 16, 2014 at 1:22 PM, David Rientjes <rientjes@google.com> wrote:
> > If this patch fixes it, then why is numa_max_node() returning 1 on a 2
> > node system?
> 
> Because the node ids are 0 and 1 :-)
> 
> Patch makes sense to me. In particular, both test/migrate_pages.c and
> test/mbind_mig_pages.c have "nr_nodes = numa_max_node()+1;" in them.
> 

Patch makes no sense to me if there's no node 0.
