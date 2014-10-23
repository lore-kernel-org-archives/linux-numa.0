From: Elena Ufimtseva <ufimtseva@gmail.com>
Subject: Re: numa_alloc_onnode does not allocate on node passed as argument
Date: Thu, 23 Oct 2014 09:15:45 -0400
Message-ID: <CAEr7rXg_j5U4cHDW4Wr6LXB4BUAeL2rd=DswxO0Q10U5sPAOqQ@mail.gmail.com>
References: <4C5E806F-54BD-45A7-B771-F141EEA26400@stanford.edu>
	<CAEr7rXgFUmQqLVPzy_8rA92yXVzfMhs11SEh2oC5v_TAW6uZOA@mail.gmail.com>
	<DA1209BB-CC64-4647-854A-24DBB2EDC5E7@stanford.edu>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :cc:content-type:content-transfer-encoding;
        bh=cwPFm4sXi5u7OHBNY0OaDGqRAP0hxLieAtqPwZDwx9M=;
        b=CZB8NJ4fm2zPMT1JWSGQn/AUysYl24bhvYFW+S2ykk3C++5I1fdFUjwfYNY+vIyxbK
         O93Bs8a149Ya3kYxLgTV6AUsfC5H/o/v5YgVuiiiNNfh825RRJVM/VcjqUU1pwF5JOzy
         gadLwxdi7talE7gYRpqkqolmv+gc4ZJ+G1gjeLTD5kF1R4FMMdKuzmvev6CtN5RYkSW4
         hFof44Ztw2cHMBdN1sn3FDGaZxvKPsyuPATcrDCXh0v61xpXTP24pPMOp+aH33Av1mX7
         qZRzfpc/+mdXCQOjHv9YtOlRfbU72jfQLT4BENyx05oZeHQzQ+Mhex1vG5eRIh2Gnp9k
         dQPw==
In-Reply-To: <DA1209BB-CC64-4647-854A-24DBB2EDC5E7@stanford.edu>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: =?UTF-8?Q?Andres_N=C3=B6tzli?= <noetzli@stanford.edu>
Cc: linux-numa@vger.kernel.org

Hi Andres

I will poke around this on the weekend on my NUMA machine.
Can you also attach your kernel config please?

Thank you.

On Wed, Oct 22, 2014 at 12:40 PM, Andres N=C3=B6tzli <noetzli@stanford.=
edu> wrote:
> Hi Elena,
>
> Thank you very much for your quick reply! numa_set_strict(1) and numa=
_set_strict(0) both result in the wrong output. I did not change the de=
fault policy.
>
> numa_get_membind returns 1 for all nodes before and after numa_run_on=
_node.
> numa_get_interleave_mask returns 0 for all nodes.
> numa_get_run_node_mask is all 1s before and 0010 after numa_run_on_no=
de.
>
> The machine config (the CPUs are all Intel(R) Xeon(R) CPU E5-4657L v2=
 @ 2.40GHz):
>
> $ numactl --hardware
> available: 4 nodes (0-3)
> node 0 cpus: 0 1 2 3 4 5 6 7 8 9 10 11 48 49 50 51 52 53 54 55 56 57 =
58 59
> node 0 size: 262093 MB
> node 0 free: 966 MB
> node 1 cpus: 12 13 14 15 16 17 18 19 20 21 22 23 60 61 62 63 64 65 66=
 67 68 69 70 71
> node 1 size: 262144 MB
> node 1 free: 82 MB
> node 2 cpus: 24 25 26 27 28 29 30 31 32 33 34 35 72 73 74 75 76 77 78=
 79 80 81 82 83
> node 2 size: 262144 MB
> node 2 free: 102 MB
> node 3 cpus: 36 37 38 39 40 41 42 43 44 45 46 47 84 85 86 87 88 89 90=
 91 92 93 94 95
> node 3 size: 262144 MB
> node 3 free: 113 MB
> node distances:
> node   0   1   2   3
>   0:  10  20  30  20
>   1:  20  10  20  30
>   2:  30  20  10  20
>   3:  20  30  20  10
>
> Thanks again,
> Andres
>
>> On 22 Oct 2014, at 06:12, Elena Ufimtseva <ufimtseva@gmail.com> wrot=
e:
>>
>> On Tue, Oct 21, 2014 at 11:47 PM, Andres N=C3=B6tzli <noetzli@stanfo=
rd.edu> wrote:
>>> Hi everyone,
>>>
>>> I am experiencing a weird problem. When using numa_alloc_onnode rep=
eatedly to allocate memory, it does not allocate memory on the node pas=
sed as an argument.
>>>
>>> Sample code:
>>> #include <numa.h>
>>> #include <numaif.h>
>>> #include <iostream>
>>> using namespace std;
>>>
>>> void find_memory_node_for_addr(void* ptr) {
>>>   int numa_node =3D -1;
>>>   if(get_mempolicy(&numa_node, NULL, 0, ptr, MPOL_F_NODE | MPOL_F_A=
DDR) < 0)
>>>      cout << "WARNING: get_mempolicy failed" << endl;
>>>   cout << numa_node << endl;
>>> }
>>>
>>> int main() {
>>>   int64_t* x;
>>>   int64_t n =3D 5000;
>>>   //numa_set_preferred(1);
>>>
>>>   numa_run_on_node(2);
>>>   for(int i =3D 0; i < 20; i++) {
>>>      size_t s =3D n * sizeof(int64_t);
>>>      x =3D (int64_t*)numa_alloc_onnode(s, 1);
>>>      for(int j =3D 0; j < n; j++)
>>>         x[j] =3D j + i;
>>>      find_memory_node_for_addr(x);
>>>   }
>>>
>>>   return 0;
>>> }
>>>
>>> Output:
>>> 1
>>> 1
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>> 1
>>> 2
>>>
>>> When uncommenting the line "numa_set_preferred(1);=E2=80=9D, the ou=
tput is all 1s as expected. Am I doing something wrong? Have you seen s=
imilar issues?
>>>
>>> I am running Ubuntu 12.04.5 LTS:
>>> $ cat /proc/version
>>> Linux version 3.2.0-29-generic (buildd@allspice) (gcc version 4.6.3=
 (Ubuntu/Linaro 4.6.3-1ubuntu5) ) #46-Ubuntu SMP Fri Jul 27 17:03:23 UT=
C 2012
>>>
>>> I am using libnuma 2.0.10 but I=E2=80=99ve had the same problem wit=
h 2.0.8~rc3-1.
>>>
>>> Thank you very much,
>>> Andres
>>> --
>>> To unsubscribe from this list: send the line "unsubscribe linux-num=
a" in
>>> the body of a message to majordomo@vger.kernel.org
>>> More majordomo info at  http://vger.kernel.org/majordomo-info.html
>>
>> Hi Andres
>>
>> Can you try to use strict policy by calling numa_set_strict?
>>
>> If you comment out setting the preferred node, the default policy is
>> in action (I assume you did no change it, not for the process, not
>> system wide) which is preferred also.
>> But here you set preferred to a specific node and manual says, the
>> default for process is to allocate on the node it runs.
>> So I wonder what is the cpu affinity for this process looks like...
>> Also maybe just to confirm you can check the policy from within your
>> running code?
>>
>> Can you also post the machine NUMA config?
>>
>> --
>> Elena
>
>



--=20
Elena
