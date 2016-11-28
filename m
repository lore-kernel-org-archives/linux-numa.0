From: Dashi DS1 Cao <caods1@lenovo.com>
Subject: RE: Kernel crashes in __migration_entry_wait
Date: Mon, 28 Nov 2016 12:46:52 +0000
Message-ID: <23B7B563BA4E9446B962B142C86EF24ADB3025@CNMAILEX03.lenovo.com>
References: <23B7B563BA4E9446B962B142C86EF24A3DCF87@CNMAILEX03.lenovo.com>
 <D6EDEBF1F91015459DB866AC4EE162CC024B80D7@IRSMSX103.ger.corp.intel.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <D6EDEBF1F91015459DB866AC4EE162CC024B80D7@IRSMSX103.ger.corp.intel.com>
Content-Language: zh-CN
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: "Odzioba, Lukasz" <lukasz.odzioba@intel.com>
Cc: "'linux-x86_64@vger.kernel.org'" <linux-x86_64@vger.kernel.org>, "'linux-numa@vger.kernel.org'" <linux-numa@vger.kernel.org>

Hi Lukas,
Thank you for your reply.
This frequent crash is due to a PTE with a value of 0xF000 CXXX XXXX C4BE. Total eight dumps were examined and all of them show the same format of PTE. I think the latest kernel may well still has this bug in it. But I have no idea how this entry come to exist.
Either the 0xF in the most significant nibble of a PTE is a bad one, or the "#define __swp_offset(x)  ((x).val >> SWP_OFFSET_SHIFT)" should mask off the most significant bits from M to 63, where M is the maximum number of physical address lines.
0xF in the most significant nibble of a PTE is probably valid, because of the NX bit and the Protection Key features of Intel paging entries.

Thanks.
Dashi Cao

-----Original Message-----
From: linux-x86_64-owner@vger.kernel.org [mailto:linux-x86_64-owner@vger.kernel.org] On Behalf Of Odzioba, Lukasz
Sent: Monday, November 14, 2016 7:20 PM
To: Dashi DS1 Cao <caods1@lenovo.com>
Cc: 'linux-x86_64@vger.kernel.org' <linux-x86_64@vger.kernel.org>; 'linux-numa@vger.kernel.org' <linux-numa@vger.kernel.org>
Subject: RE: Kernel crashes in __migration_entry_wait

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
--
To unsubscribe from this list: send the line "unsubscribe linux-x86_64" in the body of a message to majordomo@vger.kernel.org More majordomo info at  http://vger.kernel.org/majordomo-info.html
