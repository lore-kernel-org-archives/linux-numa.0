From: Elena Ufimtseva <ufimtseva@gmail.com>
Subject: Re: numa_alloc_onnode does not allocate on node passed as argument
Date: Wed, 22 Oct 2014 09:12:38 -0400
Message-ID: <CAEr7rXgFUmQqLVPzy_8rA92yXVzfMhs11SEh2oC5v_TAW6uZOA@mail.gmail.com>
References: <4C5E806F-54BD-45A7-B771-F141EEA26400@stanford.edu>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type:content-transfer-encoding;
        bh=w6uAZafdhyC4683/tAmzSuBuB4gc7BDQZgIAJC6o9aU=;
        b=XmH0ZOKxx/bRxbg1xYjvuxHxB2Qk6wwhmZOJ6aMjfpHAqdt3tkxgeU12kNxDigw0TL
         gBVBoBUm86qkMRI+v33dA5MNNGseSUED8QJ3vW6JLpJxea6+cfZquFqPtXC3k95B0TC+
         0/TL3eFF9E3K3jUaB5Q/NZVgeMRopvoS4BZ+Nh3tJIU7vRY+UEDhMpz3PscsFWrbYFjV
         xoaoy+TUYSdVkXD+MlAEUNlKL0JhYE0BGZc/fr8mPEZCLGCFaR2joVGMcwewiPR2v693
         ops4jiN6xjLNzr6cg4X37Da1UWaAM2J2rVqcYrXSKj8PzQYxJX795IDMaqTw5Uimx77O
         N5XA==
In-Reply-To: <4C5E806F-54BD-45A7-B771-F141EEA26400@stanford.edu>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: =?UTF-8?Q?Andres_N=C3=B6tzli?= <noetzli@stanford.edu>
Cc: linux-numa@vger.kernel.org

On Tue, Oct 21, 2014 at 11:47 PM, Andres N=C3=B6tzli <noetzli@stanford.=
edu> wrote:
> Hi everyone,
>
> I am experiencing a weird problem. When using numa_alloc_onnode repea=
tedly to allocate memory, it does not allocate memory on the node passe=
d as an argument.
>
> Sample code:
> #include <numa.h>
> #include <numaif.h>
> #include <iostream>
> using namespace std;
>
> void find_memory_node_for_addr(void* ptr) {
>    int numa_node =3D -1;
>    if(get_mempolicy(&numa_node, NULL, 0, ptr, MPOL_F_NODE | MPOL_F_AD=
DR) < 0)
>       cout << "WARNING: get_mempolicy failed" << endl;
>    cout << numa_node << endl;
> }
>
> int main() {
>    int64_t* x;
>    int64_t n =3D 5000;
>    //numa_set_preferred(1);
>
>    numa_run_on_node(2);
>    for(int i =3D 0; i < 20; i++) {
>       size_t s =3D n * sizeof(int64_t);
>       x =3D (int64_t*)numa_alloc_onnode(s, 1);
>       for(int j =3D 0; j < n; j++)
>          x[j] =3D j + i;
>       find_memory_node_for_addr(x);
>    }
>
>    return 0;
> }
>
> Output:
> 1
> 1
> 1
> 2
> 1
> 2
> 1
> 2
> 1
> 2
> 1
> 2
> 1
> 2
> 1
> 2
> 1
> 2
> 1
> 2
>
> When uncommenting the line "numa_set_preferred(1);=E2=80=9D, the outp=
ut is all 1s as expected. Am I doing something wrong? Have you seen sim=
ilar issues?
>
> I am running Ubuntu 12.04.5 LTS:
> $ cat /proc/version
> Linux version 3.2.0-29-generic (buildd@allspice) (gcc version 4.6.3 (=
Ubuntu/Linaro 4.6.3-1ubuntu5) ) #46-Ubuntu SMP Fri Jul 27 17:03:23 UTC =
2012
>
> I am using libnuma 2.0.10 but I=E2=80=99ve had the same problem with =
2.0.8~rc3-1.
>
> Thank you very much,
> Andres
> --
> To unsubscribe from this list: send the line "unsubscribe linux-numa"=
 in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html

Hi Andres

Can you try to use strict policy by calling numa_set_strict?

If you comment out setting the preferred node, the default policy is
in action (I assume you did no change it, not for the process, not
system wide) which is preferred also.
But here you set preferred to a specific node and manual says, the
default for process is to allocate on the node it runs.
So I wonder what is the cpu affinity for this process looks like...
Also maybe just to confirm you can check the policy from within your
running code?

Can you also post the machine NUMA config?

--=20
Elena
