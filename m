From: "Odzioba, Lukasz" <lukasz.odzioba@intel.com>
Subject: RE: Kernel crashes in __migration_entry_wait
Date: Mon, 14 Nov 2016 11:19:49 +0000
Message-ID: <D6EDEBF1F91015459DB866AC4EE162CC024B80D7@IRSMSX103.ger.corp.intel.com>
References: <23B7B563BA4E9446B962B142C86EF24A3DCF87@CNMAILEX03.lenovo.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <23B7B563BA4E9446B962B142C86EF24A3DCF87@CNMAILEX03.lenovo.com>
Content-Language: en-US
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: Dashi DS1 Cao <caods1@lenovo.com>
Cc: "'linux-x86_64@vger.kernel.org'" <linux-x86_64@vger.kernel.org>, "'linux-numa@vger.kernel.org'" <linux-numa@vger.kernel.org>

On Sunday, November 13, 2016 1:40 PM Dashi Cao wrote:
> A X86_64 server repeatedly dumps once a while with the following signature:
> (snip)
>
>      KERNEL: vmlinux
>    DUMPFILE: 127.0.0.1-2016-10-03-09:59:36/vmcore  [PARTIAL DUMP]
>        CPUS: 32
>        DATE: Mon Oct  3 10:13:22 2016
>     UPTIME: 4 days, 17:04:52
> LOAD AVERAGE: 0.49, 0.26, 0.24
>       TASKS: 657
>    NODENAME: node04-priv
>     RELEASE: 3.10.0-327.el7.x86_64
> (snip)
>
> It seems that this is a bug. I'm not sure if it has been identified and removed, but it cannot be found on the web. The customer was adviced to disable numa balancing to work around and I'm waiting for the latest results from them.

Hi Dashi,
Thank you for your report ,but this seems to be kernel from RedHat 7.2 not our latest one nor stable, so I am not sure how many people here may be interested in your issue. If you don't get answer you can talk to RH support. Also this kernel is not the latest  available for 7.2 so you may just try to update it.

Thanks,
Lukas
