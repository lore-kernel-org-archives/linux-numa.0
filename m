From: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Subject: Re: move_pages fails on 2 node system
Date: Wed, 17 Sep 2014 09:01:09 +0530
Message-ID: <CAFpQJXXViCbqcWxtHa2A1dN-gNOLg3_n7Q+HAXU14bv3S2LuVw@mail.gmail.com>
References: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com>
	<alpine.DEB.2.02.1409161322250.27041@chino.kir.corp.google.com>
	<CADU+-uBRSNurUQt0SKun+7WO9uyiPuLmQJGrRjJ1Gyr=BXS8xQ@mail.gmail.com>
	<alpine.DEB.2.02.1409161538240.971@chino.kir.corp.google.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type;
        bh=dsJfsOx5uePzy2rQtvFg1DTzwjGlCzFLkNI6nyzeVm4=;
        b=ZnFtGnLGBxMAEgdFWG0J/ru2vc1wW5mJ6Fy1jfW6ZSCQ+aees6mOXp09E1+tI1iNCL
         wFAiI8p685f66EQi/3uQJ+wl8I02b7RC0hNYKrMpI+LoqlezVeY66T/0s7oEjJCCVMHi
         3td2+TKRDEp2O4/bi9FfhDEwxqRoc+Ol0kVXNGQdLA2BF13Ff946kSbPc5SQHWE2KncS
         Qxg2AQ/4dTbkJsIEffKsOuzQEAmVUaGg1gQ9Ye5+fM6VG18RPrk4ZYhEPliByxF7DOyd
         nOf9paUi+0KCPDsNZaxKTwNsEKtIY1kNkSS7aAoA3vgXp+XXHYi7CymXchh78FNVRJdm
         nXww==
In-Reply-To: <alpine.DEB.2.02.1409161538240.971@chino.kir.corp.google.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: David Rientjes <rientjes@google.com>
Cc: Filipe Brandenburger <filbranden@google.com>, linux-numa@vger.kernel.org

On Wed, Sep 17, 2014 at 4:08 AM, David Rientjes <rientjes@google.com> wrote:
> On Tue, 16 Sep 2014, Filipe Brandenburger wrote:
>
>> On Tue, Sep 16, 2014 at 1:22 PM, David Rientjes <rientjes@google.com> wrote:
>> > If this patch fixes it, then why is numa_max_node() returning 1 on a 2
>> > node system?
>>
>> Because the node ids are 0 and 1 :-)
>>
>> Patch makes sense to me. In particular, both test/migrate_pages.c and
>> test/mbind_mig_pages.c have "nr_nodes = numa_max_node()+1;" in them.
>>
>
> Patch makes no sense to me if there's no node 0.
yes, one more bug(likely), if no nodes, this function should return
-1, but it returns 0.
for no nodes case, if function returns -1, then +1 makes sense for all cases.
--- libnuma.c.orig      2014-09-17 08:58:21.119671188 +0530
+++ libnuma.c   2014-09-17 08:59:14.731333190 +0530
@@ -330,7 +330,7 @@

        d = opendir("/sys/devices/system/node");
        if (!d) {
-               maxconfigurednode = 0;
+               maxconfigurednode = -1;
        } else {
                while ((de = readdir(d)) != NULL) {
                        int nd;



thanks
Ganapat
