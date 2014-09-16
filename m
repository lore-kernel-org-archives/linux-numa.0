From: Filipe Brandenburger <filbranden@google.com>
Subject: Re: move_pages fails on 2 node system
Date: Tue, 16 Sep 2014 15:13:15 -0700
Message-ID: <CADU+-uBRSNurUQt0SKun+7WO9uyiPuLmQJGrRjJ1Gyr=BXS8xQ@mail.gmail.com>
References: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com>
	<alpine.DEB.2.02.1409161322250.27041@chino.kir.corp.google.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=PuDiOJXkKBHV2PlREkdpeBGfrrdSeZRwMMZgfBX6QPY=;
        b=ShfUrwrSemX7bqG/HSUM/K0nMO0CYCteG9XxNlgiwpuqJpGieQS7Df0mX/GmHqFXom
         GQWl9GAyHe0YgiI0IaFCQAFcetGiH21qUFfgEOInujui9nrAUfn585CC79BgOpHnDhwO
         ahFTzroJ6q733jlR5st+K/fghHFp4xhvifPZPXs6LrwCtKyN0wowW7e2Hqt6/kELHH26
         cM0igfpcaG/JSezjhvvop8myZogOxwe8XpfFGYFpeVcfnvfojfBx4Of1+wip/T6cmiCx
         0SL3rh9CcoYbWzypn7fE3rvnQb4i3XVNLtlP6Bpr/0GPeYsE13oke8sJmphiwXSN2YmO
         wx+w==
In-Reply-To: <alpine.DEB.2.02.1409161322250.27041@chino.kir.corp.google.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: David Rientjes <rientjes@google.com>, Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Cc: linux-numa@vger.kernel.org

On Tue, Sep 16, 2014 at 1:22 PM, David Rientjes <rientjes@google.com> wrote:
> If this patch fixes it, then why is numa_max_node() returning 1 on a 2
> node system?

Because the node ids are 0 and 1 :-)

Patch makes sense to me. In particular, both test/migrate_pages.c and
test/mbind_mig_pages.c have "nr_nodes = numa_max_node()+1;" in them.

Cheers,
Filipe
