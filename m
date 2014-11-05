From: Elena Ufimtseva <ufimtseva@gmail.com>
Subject: Re: numa_alloc_onnode does not allocate on node passed as argument
Date: Tue, 4 Nov 2014 22:23:51 -0500
Message-ID: <CAEr7rXiyqy3WtRmqK5pYB9m_tLdzbYdwBCJOgF+t-7Yxp9BVtQ@mail.gmail.com>
References: <4C5E806F-54BD-45A7-B771-F141EEA26400@stanford.edu>
	<CAEr7rXgFUmQqLVPzy_8rA92yXVzfMhs11SEh2oC5v_TAW6uZOA@mail.gmail.com>
	<DA1209BB-CC64-4647-854A-24DBB2EDC5E7@stanford.edu>
	<CAEr7rXg_j5U4cHDW4Wr6LXB4BUAeL2rd=DswxO0Q10U5sPAOqQ@mail.gmail.com>
	<09EA0FAE-E285-46D5-B3CC-210744BB1005@stanford.edu>
	<CAEr7rXjJQUEQOL3re1G7JbaktZnF3Nqr6ZeTrNaLotAeuMC5Lg@mail.gmail.com>
	<60BFCD36-10B4-4051-8408-6388A8065F4F@stanford.edu>
	<CAGz0_-2xMa-kXWQLvORepH7+RymX2GOsyhJsS-RS12PJ2WCCUw@mail.gmail.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type:content-transfer-encoding;
        bh=kYJyJSdq1KUC9ufLR5JNmdsd0bXWgURvw6UppuwM/mw=;
        b=kUirZiTEnnf3YucO3iHrNKjif+8bujQlcftCAZ4Y1lJLTrQ7x37UyDLN52uYT8o5JS
         j2S/l8m2PLKQFUpKYEI7fJkOo6FCDoGlufCMQ92Qs9MdVA0d4xqNDKKP3V2pWn+lobm4
         SH+pNEWYBF90E/NHI+QPeCwOCIlCS18FwmfRb+bX6f4xCz2/4XTAgwir9ForN3y29gHZ
         lxZPbHOiz4itJEUQgkukGc/jPQpt+Ge6BxnNkJOkHV29CtdeUbxYeyYHRzke6d3fxcOk
         9EhAvq695HzmEftquc92IjdBIfFetu/NfbilYZQeJKTp91d+h31U5GBEkGJPjRdtNVu0
         gW1g==
In-Reply-To: <CAGz0_-2xMa-kXWQLvORepH7+RymX2GOsyhJsS-RS12PJ2WCCUw@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: Andreas Hollmann <hollmann@in.tum.de>
Cc: =?UTF-8?Q?Andres_N=C3=B6tzli?= <noetzli@stanford.edu>, linux-numa <linux-numa@vger.kernel.org>

Andres

So more pieces if information.

My suspicion regarding influence of shared libraries and their access
pattern from numa nodes was confirmed by this article:
http://lwn.net/Articles/568870/
(I did not get into the code yet to understand it better)

So in case if we use MPOL_DEFAULT system makes decision on its own how
best to place memory and if memory should be migrated.
Also, mbind returns an error when using MPOL_DEFAULT and having
nonempty nodemask (as in your code without preferred node setting).
see man mbind on EINVAL.

So looks like its better to set the policy if you want to have some
predictable result as the default policy can have such results.
Though as recently was claimed, automatic numa placement is getting
closer to the performance in case of manual setting.

Andreas

Just few thoughts.
Maybe the success of you test is related to node workloads? available
memory? shared libraries placement?
Maybe you can show numa_maps for pid?
Non default system policy?
I wonder why in your test case mbind does not give an error - Invalid a=
rgument..


Thank you
Elena


On Fri, Oct 31, 2014 at 6:35 AM, Andreas Hollmann <hollmann@in.tum.de> =
wrote:
> Have you build numactl yourself and tried to run the tests included?
>
> This is what I've tried on my machine and the test succeeded.
>
> wget ftp://oss.sgi.com/www/projects/libnuma/download/numactl-2.0.10.t=
ar.gz
> tar xvf numactl-2.0.10.tar.gz
> cd numactl-2.0.10/
> ./configure
> make
> make test
>
> 2014-10-31 0:21 GMT+01:00 Andres N=C3=B6tzli <noetzli@stanford.edu>:
>> Hi Elena,
>>
>> Thank you so much for looking into this issue. It is good to hear th=
at you are getting the same strange result.
>>
>> I posted the output of /proc/pid/numa_maps here: https://gist.github=
=2Ecom/4tXJ7f/5e89f466e29cd1f7f1aa
>>
>> I hope this helps.
>>
>> Thanks again,
>> Andres
>>
>>> On 29 Oct 2014, at 21:33, Elena Ufimtseva <ufimtseva@gmail.com> wro=
te:
>>>
>>> Hello Andres
>>>
>>> I looked at the example you gave, had multiple variations running a=
nd
>>> have same strange results.
>>> The default local policy should be in use when there is no other po=
licy defined.
>>> The only thing what comes to my mind its the shared library libnuma
>>> which has its data on different node then the node I try to run
>>> the test process on.
>>> Can you take a look and check what node is used by libnuma in
>>> /proc/pid/numa_maps?
>>>
>>> I will keep searching for an answer, its rather interesting topic.
>>> Or maybe someone else will give more details on this.
>>>
>>> Thank you!
>>>
>>>
>>> On Thu, Oct 23, 2014 at 1:17 PM, Andres N=C3=B6tzli <noetzli@stanfo=
rd.edu> wrote:
>>>> Hi Elena,
>>>>
>>>> That would be great! I created a gist with the kernel config (cat =
/boot/config-$(uname -r)): https://gist.github.com/4tXJ7f/408a562abe5d4=
f28656d
>>>>
>>>> Please let me know if you need anything else.
>>>>
>>>> Thank you very much,
>>>> Andres
>>>>
>>>>> On 23 Oct 2014, at 06:15, Elena Ufimtseva <ufimtseva@gmail.com> w=
rote:
>>>>>
>>>>> Hi Andres
>>>>>
>>>>> I will poke around this on the weekend on my NUMA machine.
>>>>> Can you also attach your kernel config please?
>>>>>
>>>>> Thank you.
>>>>>
>>>>> On Wed, Oct 22, 2014 at 12:40 PM, Andres N=C3=B6tzli <noetzli@sta=
nford.edu> wrote:
>>>>>> Hi Elena,
>>>>>>
>>>>>> Thank you very much for your quick reply! numa_set_strict(1) and=
 numa_set_strict(0) both result in the wrong output. I did not change t=
he default policy.
>>>>>>
>>>>>> numa_get_membind returns 1 for all nodes before and after numa_r=
un_on_node.
>>>>>> numa_get_interleave_mask returns 0 for all nodes.
>>>>>> numa_get_run_node_mask is all 1s before and 0010 after numa_run_=
on_node.
>>>>>>
>>>>>> The machine config (the CPUs are all Intel(R) Xeon(R) CPU E5-465=
7L v2 @ 2.40GHz):
>>>>>>
>>>>>> $ numactl --hardware
>>>>>> available: 4 nodes (0-3)
>>>>>> node 0 cpus: 0 1 2 3 4 5 6 7 8 9 10 11 48 49 50 51 52 53 54 55 5=
6 57 58 59
>>>>>> node 0 size: 262093 MB
>>>>>> node 0 free: 966 MB
>>>>>> node 1 cpus: 12 13 14 15 16 17 18 19 20 21 22 23 60 61 62 63 64 =
65 66 67 68 69 70 71
>>>>>> node 1 size: 262144 MB
>>>>>> node 1 free: 82 MB
>>>>>> node 2 cpus: 24 25 26 27 28 29 30 31 32 33 34 35 72 73 74 75 76 =
77 78 79 80 81 82 83
>>>>>> node 2 size: 262144 MB
>>>>>> node 2 free: 102 MB
>>>>>> node 3 cpus: 36 37 38 39 40 41 42 43 44 45 46 47 84 85 86 87 88 =
89 90 91 92 93 94 95
>>>>>> node 3 size: 262144 MB
>>>>>> node 3 free: 113 MB
>>>>>> node distances:
>>>>>> node   0   1   2   3
>>>>>> 0:  10  20  30  20
>>>>>> 1:  20  10  20  30
>>>>>> 2:  30  20  10  20
>>>>>> 3:  20  30  20  10
>>>>>>
>>>>>> Thanks again,
>>>>>> Andres
>>>>>>
>>>>>>> On 22 Oct 2014, at 06:12, Elena Ufimtseva <ufimtseva@gmail.com>=
 wrote:
>>>>>>>
>>>>>>> On Tue, Oct 21, 2014 at 11:47 PM, Andres N=C3=B6tzli <noetzli@s=
tanford.edu> wrote:
>>>>>>>> Hi everyone,
>>>>>>>>
>>>>>>>> I am experiencing a weird problem. When using numa_alloc_onnod=
e repeatedly to allocate memory, it does not allocate memory on the nod=
e passed as an argument.
>>>>>>>>
>>>>>>>> Sample code:
>>>>>>>> #include <numa.h>
>>>>>>>> #include <numaif.h>
>>>>>>>> #include <iostream>
>>>>>>>> using namespace std;
>>>>>>>>
>>>>>>>> void find_memory_node_for_addr(void* ptr) {
>>>>>>>> int numa_node =3D -1;
>>>>>>>> if(get_mempolicy(&numa_node, NULL, 0, ptr, MPOL_F_NODE | MPOL_=
=46_ADDR) < 0)
>>>>>>>>    cout << "WARNING: get_mempolicy failed" << endl;
>>>>>>>> cout << numa_node << endl;
>>>>>>>> }
>>>>>>>>
>>>>>>>> int main() {
>>>>>>>> int64_t* x;
>>>>>>>> int64_t n =3D 5000;
>>>>>>>> //numa_set_preferred(1);
>>>>>>>>
>>>>>>>> numa_run_on_node(2);
>>>>>>>> for(int i =3D 0; i < 20; i++) {
>>>>>>>>    size_t s =3D n * sizeof(int64_t);
>>>>>>>>    x =3D (int64_t*)numa_alloc_onnode(s, 1);
>>>>>>>>    for(int j =3D 0; j < n; j++)
>>>>>>>>       x[j] =3D j + i;
>>>>>>>>    find_memory_node_for_addr(x);
>>>>>>>> }
>>>>>>>>
>>>>>>>> return 0;
>>>>>>>> }
>>>>>>>>
>>>>>>>> Output:
>>>>>>>> 1
>>>>>>>> 1
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>> 1
>>>>>>>> 2
>>>>>>>>
>>>>>>>> When uncommenting the line "numa_set_preferred(1);=E2=80=9D, t=
he output is all 1s as expected. Am I doing something wrong? Have you s=
een similar issues?
>>>>>>>>
>>>>>>>> I am running Ubuntu 12.04.5 LTS:
>>>>>>>> $ cat /proc/version
>>>>>>>> Linux version 3.2.0-29-generic (buildd@allspice) (gcc version =
4.6.3 (Ubuntu/Linaro 4.6.3-1ubuntu5) ) #46-Ubuntu SMP Fri Jul 27 17:03:=
23 UTC 2012
>>>>>>>>
>>>>>>>> I am using libnuma 2.0.10 but I=E2=80=99ve had the same proble=
m with 2.0.8~rc3-1.
>>>>>>>>
>>>>>>>> Thank you very much,
>>>>>>>> Andres
>>>>>>>> --
>>>>>>>> To unsubscribe from this list: send the line "unsubscribe linu=
x-numa" in
>>>>>>>> the body of a message to majordomo@vger.kernel.org
>>>>>>>> More majordomo info at  http://vger.kernel.org/majordomo-info.=
html
>>>>>>>
>>>>>>> Hi Andres
>>>>>>>
>>>>>>> Can you try to use strict policy by calling numa_set_strict?
>>>>>>>
>>>>>>> If you comment out setting the preferred node, the default poli=
cy is
>>>>>>> in action (I assume you did no change it, not for the process, =
not
>>>>>>> system wide) which is preferred also.
>>>>>>> But here you set preferred to a specific node and manual says, =
the
>>>>>>> default for process is to allocate on the node it runs.
>>>>>>> So I wonder what is the cpu affinity for this process looks lik=
e...
>>>>>>> Also maybe just to confirm you can check the policy from within=
 your
>>>>>>> running code?
>>>>>>>
>>>>>>> Can you also post the machine NUMA config?
>>>>>>>
>>>>>>> --
>>>>>>> Elena
>>>>>>
>>>>>>
>>>>>
>>>>>
>>>>>
>>>>> --
>>>>> Elena
>>>>
>>>>
>>>
>>>
>>>
>>> --
>>> Elena
>>
>>
>> --
>> To unsubscribe from this list: send the line "unsubscribe linux-numa=
" in
>> the body of a message to majordomo@vger.kernel.org
>> More majordomo info at  http://vger.kernel.org/majordomo-info.html



--=20
Elena
