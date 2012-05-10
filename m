From: <adrien@geekou.info>
Subject: Issues with =?UTF-8?Q?numa=5Falloc=5Finterleaved?=
Date: Thu, 10 May 2012 14:11:47 +0200
Message-ID: <adf44918312d547c61f52f716031e518@imaps.geekou.info>
Mime-Version: 1.0
Content-Type: multipart/mixed;
 boundary="=_62150f2a5f6d069034fa03da2abf804e"
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: linux-numa@vger.kernel.org

--=_62150f2a5f6d069034fa03da2abf804e
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset=UTF-8

Hello everyone,



First, thanks for the work done with libnuma, it really helps working this

whole system !



I've been trying to use numa_alloc_interleaved for some internal tests,

and I wanted to check that each pages of one big buffer was indeed

interleaved between all different NUMA nodes.

You can find attached a patch against 2.0.8-rc4 that adds the

"tinterleave" test-case, that you can use as this:



$ test/tinterleave $((4096*4))



where 4096 is the page size in bytes.



What it basically does is creating three buffers of 16kb using

numa_alloc_interleaved, and check that all the pages are distributed

accross the NUMA nodes.

What's interesting is that the results are different whether the buffer

are accessed just after being allocated (accesses done using memset), or

whether they are accessed after all the three allocations have been done.



Here is an example to illustrate this :



(Note that the tests here are made with a machine with two NUMA nodes,

using numactl 2.0.8-rc4).



First case:



size_t sbuf = sizeof(uint8_t)*n;

uint8_t* v1 = numa_alloc_interleaved(sbuf);

memset(v1, 0xAA, sbuf);

uint8_t* v2 = numa_alloc_interleaved(sbuf);

memset(v2, 0xAA, sbuf);

uint8_t* res = numa_alloc_interleaved(sbuf);

memset(res, 0xAA, sbuf);



and here is the repartition of the pages of all three buffers:



Nodes for v1: 0x7f923d289000

Node 1 from 0 to 4096

Node 0 from 4096 to 8192

Node 1 from 8192 to 12288

Node 0 from 12288 to 16384

Nodes for v2: 0x7f923d285000

Node 1 from 0 to 16384

Nodes for res: 0x7f923d281000

Node 1 from 0 to 4096

Node 0 from 4096 to 8192

Node 1 from 8192 to 12288

Node 0 from 12288 to 16384



Thus, only v1 and res are spread accross the NUMA nodes.



In the second case:



v1 = numa_alloc_interleaved(sbuf);

v2 = numa_alloc_interleaved(sbuf);

res = numa_alloc_interleaved(sbuf);

memset(v1, 0xAA, sbuf);

memset(v2, 0xAA, sbuf);

memset(res, 0xAA, sbuf);



and here is the repartition of the pages of all three buffers:



Nodes for v1: 0x7f923d289000

Node 1 from 0 to 16384

Nodes for v2: 0x7f923d285000

Node 1 from 0 to 16384

Nodes for res: 0x7f923d281000

Node 1 from 0 to 4096

Node 0 from 4096 to 8192

Node 1 from 8192 to 12288

Node 0 from 12288 to 16384



Here, only 'res' is indeed spread accross the two nodes.



Moreover, I've tried the tshared test case, which fails:



$ ./tshared |head

offset 4096 node 0 expected 1

offset 12288 node 0 expected 1

offset 20480 node 0 expected 1

offset 28672 node 0 expected 1

offset 36864 node 0 expected 1

offset 45056 node 0 expected 1

[...]



all pages are on node 0. If I modified tshared so that the page access

isn't done in children processes but in the main process, it works (which

actually is equivalent to my test case with only one buffer).



I don't know if this is a known issue or if I'm doing something wrong

(like using get_mempolicy to have the mem's node ID), so I'm asking for any

advices :)



Thanks for any help!



Regards,



-- 

Adrien.


--=_62150f2a5f6d069034fa03da2abf804e
Content-Transfer-Encoding: base64
Content-Type: text/x-patch; charset=UTF-8;
 name=tinterleave.2.0.8-rc4.patch
Content-Disposition: attachment;
 filename=tinterleave.2.0.8-rc4.patch

ZGlmZiAtciAtTiAtdSBudW1hY3RsLTIuMC44LXJjNC9NYWtlZmlsZSBudW1hY3RsLTIuMC44LXJj
NC1vd24vTWFrZWZpbGUKLS0tIG51bWFjdGwtMi4wLjgtcmM0L01ha2VmaWxlCTIwMTItMDItMTYg
MTY6MDg6NTAuMDAwMDAwMDAwICswMTAwCisrKyBudW1hY3RsLTIuMC44LXJjNC1vd24vTWFrZWZp
bGUJMjAxMi0wNS0xMCAxMjozODoxNy45MDkyMDEzMDkgKzAyMDAKQEAgLTMyLDcgKzMyLDcgQEAK
IAkgICAgICB0ZXN0L21iaW5kX21pZ19wYWdlcyB0ZXN0L21pZ3JhdGVfcGFnZXMgXAogCSAgICAg
IG1pZ3JhdGVwYWdlcyBtaWdzcGVlZCBtaWdzcGVlZC5vIGxpYm51bWEuYSBcCiAJICAgICAgdGVz
dC9tb3ZlX3BhZ2VzIHRlc3QvcmVhbGxvY190ZXN0IHN5c2ZzLm8gYWZmaW5pdHkubyBcCi0JICAg
ICAgdGVzdC9ub2RlLXBhcnNlIHJ0bmV0bGluay5vIHRlc3QvQQorCSAgICAgIHRlc3Qvbm9kZS1w
YXJzZSB0ZXN0L3RpbnRlcmxlYXZlIHRlc3QvdGludGVybGVhdmUubyBydG5ldGxpbmsubyB0ZXN0
L0EKIFNPVVJDRVMgOj0gYml0b3BzLmMgbGlibnVtYS5jIGRpc3RhbmNlLmMgbWVtaG9nLmMgbnVt
YWN0bC5jIG51bWFkZW1vLmMgXAogCW51bWFtb24uYyBzaG0uYyBzdHJlYW1fbGliLmMgc3RyZWFt
X21haW4uYyBzeXNjYWxsLmMgdXRpbC5jIG10LmMgXAogCWNsZWFyY2FjaGUuYyB0ZXN0LyouYyBh
ZmZpbml0eS5jIHN5c2ZzLmMgcnRuZXRsaW5rLmMKQEAgLTQ0LDcgKzQ0LDcgQEAKIGFsbDogbnVt
YWN0bCBtaWdyYXRlcGFnZXMgbWlnc3BlZWQgbGlibnVtYS5zbyBudW1hZGVtbyBudW1hbW9uIG1l
bWhvZyBcCiAgICAgIHRlc3QvdHNoYXJlZCBzdHJlYW0gdGVzdC9teW5vZGUgdGVzdC9wYWdlc2l6
ZSB0ZXN0L2Z0b2sgdGVzdC9wcmVmZXJlZCBcCiAgICAgIHRlc3QvcmFuZG1hcCB0ZXN0L25vZGVt
YXAgdGVzdC9kaXN0YW5jZSB0ZXN0L3RiaXRtYXAgdGVzdC9tb3ZlX3BhZ2VzIFwKLSAgICAgdGVz
dC9tYmluZF9taWdfcGFnZXMgdGVzdC9taWdyYXRlX3BhZ2VzIHRlc3QvcmVhbGxvY190ZXN0IGxp
Ym51bWEuYSBcCisgICAgIHRlc3QvbWJpbmRfbWlnX3BhZ2VzIHRlc3QvbWlncmF0ZV9wYWdlcyB0
ZXN0L3JlYWxsb2NfdGVzdCB0ZXN0L3RpbnRlcmxlYXZlIGxpYm51bWEuYSBcCiAgICAgIHRlc3Qv
bm9kZS1wYXJzZQogCiBudW1hY3RsOiBudW1hY3RsLm8gdXRpbC5vIHNobS5vIGJpdG9wcy5vIGxp
Ym51bWEuc28KQEAgLTEzNSw2ICsxMzUsOCBAQAogCiB0ZXN0L25vZGUtcGFyc2U6IHRlc3Qvbm9k
ZS1wYXJzZS5jIGxpYm51bWEuc28gdXRpbC5vCiAKK3Rlc3QvdGludGVybGVhdmU6IHRlc3QvdGlu
dGVybGVhdmUuYyBsaWJudW1hLnNvCisKIC5QSE9OWTogaW5zdGFsbCBhbGwgY2xlYW4gaHRtbCBk
ZXBlbmQKIAogTUFOUEFHRVMgOj0gbnVtYS4zIG51bWFjdGwuOCBudW1hc3RhdC44IG1pZ3JhdGVw
YWdlcy44IG1pZ3NwZWVkLjgKQmluYXJ5IGZpbGVzIG51bWFjdGwtMi4wLjgtcmM0Ly5udW1hZGVt
by5jLnN3cCBhbmQgbnVtYWN0bC0yLjAuOC1yYzQtb3duLy5udW1hZGVtby5jLnN3cCBkaWZmZXIK
QmluYXJ5IGZpbGVzIG51bWFjdGwtMi4wLjgtcmM0L3Rlc3QvbW92ZV9wYWdlcyBhbmQgbnVtYWN0
bC0yLjAuOC1yYzQtb3duL3Rlc3QvbW92ZV9wYWdlcyBkaWZmZXIKZGlmZiAtciAtTiAtdSBudW1h
Y3RsLTIuMC44LXJjNC90ZXN0L3ByaW50Y3B1IG51bWFjdGwtMi4wLjgtcmM0LW93bi90ZXN0L3By
aW50Y3B1Ci0tLSBudW1hY3RsLTIuMC44LXJjNC90ZXN0L3ByaW50Y3B1CTIwMTItMDItMTYgMTY6
MDg6NTEuMDAwMDAwMDAwICswMTAwCisrKyBudW1hY3RsLTIuMC44LXJjNC1vd24vdGVzdC9wcmlu
dGNwdQkyMDEyLTA1LTEwIDEyOjAyOjA3LjI1NzE1MjI1NyArMDIwMApAQCAtMSw0ICsxLDQgQEAK
LSMhL2Jpbi9zaAorIyEvYmluL2Jhc2gKICNwcmludCBjcHUgaXQgaXMgcnVubmluZyBvbgogZGVj
bGFyZSAtYSBhcnIKIGFycj0oICQoPCAvcHJvYy9zZWxmL3N0YXQpICkKZGlmZiAtciAtTiAtdSBu
dW1hY3RsLTIuMC44LXJjNC90ZXN0L3JlZ3Jlc3MyIG51bWFjdGwtMi4wLjgtcmM0LW93bi90ZXN0
L3JlZ3Jlc3MyCi0tLSBudW1hY3RsLTIuMC44LXJjNC90ZXN0L3JlZ3Jlc3MyCTIwMTItMDItMTYg
MTY6MDg6NTEuMDAwMDAwMDAwICswMTAwCisrKyBudW1hY3RsLTIuMC44LXJjNC1vd24vdGVzdC9y
ZWdyZXNzMgkyMDEyLTA1LTEwIDEyOjExOjI0LjQ0OTE2NDg0OCArMDIwMApAQCAtMjMsNCArMjMs
NSBAQAogVCAuL2NoZWNrYWZmaW5pdHkKIFQgLi9jaGVja3RvcG9sb2d5CiBUIC4vdGJpdG1hcAor
VCAuL3RzaGFyZWQKICNUIC4vcmFuZG1hcApkaWZmIC1yIC1OIC11IG51bWFjdGwtMi4wLjgtcmM0
L3Rlc3QvdGludGVybGVhdmUuYyBudW1hY3RsLTIuMC44LXJjNC1vd24vdGVzdC90aW50ZXJsZWF2
ZS5jCi0tLSBudW1hY3RsLTIuMC44LXJjNC90ZXN0L3RpbnRlcmxlYXZlLmMJMTk3MC0wMS0wMSAw
MTowMDowMC4wMDAwMDAwMDAgKzAxMDAKKysrIG51bWFjdGwtMi4wLjgtcmM0LW93bi90ZXN0L3Rp
bnRlcmxlYXZlLmMJMjAxMi0wNS0xMCAxNDowNjowMC4zNzczMjAyMjUgKzAyMDAKQEAgLTAsMCAr
MSw5OCBAQAorI2luY2x1ZGUgPHN0ZGlvLmg+CisjaW5jbHVkZSA8c3RkbGliLmg+CisjaW5jbHVk
ZSA8c3RkaW50Lmg+CisjaW5jbHVkZSA8c3RkYm9vbC5oPgorI2luY2x1ZGUgPHNjaGVkLmg+Cisj
aW5jbHVkZSA8bnVtYS5oPgorI2luY2x1ZGUgPG51bWFpZi5oPgorI2luY2x1ZGUgPHN5cy90eXBl
cy5oPgorI2luY2x1ZGUgPHN5cy93YWl0Lmg+CisjaW5jbHVkZSA8dW5pc3RkLmg+CisKK2ludCBn
ZXRfbm9kZV9vZl9tZW0odm9pZCogYWRkcikKK3sKKwlpbnQgbm9kZSA9IC0xOworCWdldF9tZW1w
b2xpY3koJm5vZGUsIE5VTEwsIDAsIGFkZHIsIE1QT0xfRl9OT0RFfE1QT0xfRl9BRERSKTsKKwly
ZXR1cm4gbm9kZTsKK30KKworYm9vbCBkdW1wX3BhZ2Vfbm9kZXNfb2ZfbWVtKHVpbnQ4X3QqIGJ1
Ziwgc2l6ZV90IGJ1Zl9zaXplKQoreworCWludCBub2RlID0gZ2V0X25vZGVfb2ZfbWVtKGJ1Zik7
CisJaW50IG5ld19ub2RlID0gLTE7CisJc2l6ZV90IGlmcm9tID0gMDsKKwlzaXplX3QgaTsKKwlz
aXplX3QgcGFnZXN6ID0gZ2V0cGFnZXNpemUoKTsKKwlmb3IgKGkgPSBwYWdlc3o7IGkgPCBidWZf
c2l6ZTsgaSArPSBwYWdlc3opIHsKKwkJbmV3X25vZGUgPSBnZXRfbm9kZV9vZl9tZW0oYnVmICsg
aSk7CisJCWlmIChuZXdfbm9kZSAhPSBub2RlKSB7CisJCQlwcmludGYoIk5vZGUgJWQgZnJvbSAl
bHUgdG8gJWx1XG4iLCBub2RlLCBpZnJvbSwgaSk7CisJCQlub2RlID0gbmV3X25vZGU7CisJCQlp
ZnJvbSA9IGk7CisJCX0KKwl9CisJaWYgKG5ld19ub2RlID09IG5vZGUpIHsKKwkJcHJpbnRmKCJO
b2RlICVkIGZyb20gJWx1IHRvICVsdVxuIiwgbm9kZSwgaWZyb20sIGJ1Zl9zaXplKTsKKwl9CisJ
cmV0dXJuIHRydWU7Cit9CisKK3ZvaWQgZHVtcF9idWZzKHVpbnQ4X3QqIHYxLCB1aW50OF90KiB2
MiwgdWludDhfdCogcmVzLCBzaXplX3Qgc2J1ZikKK3sKKwlwcmludGYoIk5vZGVzIGZvciB2MTog
JXBcbiIsIHYxKTsKKwlkdW1wX3BhZ2Vfbm9kZXNfb2ZfbWVtKHYxLCBzYnVmKTsKKwlwcmludGYo
Ik5vZGVzIGZvciB2MjogJXBcbiIsIHYyKTsKKwlkdW1wX3BhZ2Vfbm9kZXNfb2ZfbWVtKHYyLCBz
YnVmKTsKKwlwcmludGYoIk5vZGVzIGZvciByZXM6ICVwXG4iLCByZXMpOworCWR1bXBfcGFnZV9u
b2Rlc19vZl9tZW0ocmVzLCBzYnVmKTsKKworCW51bWFfZnJlZSh2MSwgc2J1Zik7CisJbnVtYV9m
cmVlKHYyLCBzYnVmKTsKKwludW1hX2ZyZWUocmVzLCBzYnVmKTsKK30KKwordm9pZCB0ZXN0KHNp
emVfdCBuKQoreworCWNvbnN0IHNpemVfdCBzYnVmID0gbipzaXplb2YodWludDhfdCk7CisKKwlw
cmludGYoIlRlc3Qgd2l0aCBtZW1zZXQganVzdCBhZnRlciB0aGUgYWxsb2NhdGlvbnM6XG5cbiIp
OworCisJdWludDhfdCogdjEgPSBudW1hX2FsbG9jX2ludGVybGVhdmVkKHNidWYpOworCW1lbXNl
dCh2MSwgMHhBQSwgc2J1Zik7CisJdWludDhfdCogdjIgPSBudW1hX2FsbG9jX2ludGVybGVhdmVk
KHNidWYpOworCW1lbXNldCh2MiwgMHhBQSwgc2J1Zik7CisJdWludDhfdCogcmVzID0gbnVtYV9h
bGxvY19pbnRlcmxlYXZlZChzYnVmKTsKKwltZW1zZXQocmVzLCAweEFBLCBzYnVmKTsKKworCWR1
bXBfYnVmcyh2MSwgdjIsIHJlcywgc2J1Zik7CisJCisJcHJpbnRmKCJcblRlc3Qgd2l0aCBhbGxv
Y2F0aW9ucyBncm91cGVkOlxuXG4iKTsKKworCXYxID0gbnVtYV9hbGxvY19pbnRlcmxlYXZlZChz
YnVmKTsKKwl2MiA9IG51bWFfYWxsb2NfaW50ZXJsZWF2ZWQoc2J1Zik7CisJcmVzID0gbnVtYV9h
bGxvY19pbnRlcmxlYXZlZChzYnVmKTsKKwltZW1zZXQodjEsIDB4QUEsIHNidWYpOworCW1lbXNl
dCh2MiwgMHhBQSwgc2J1Zik7CisJbWVtc2V0KHJlcywgMHhBQSwgc2J1Zik7CisKKwlkdW1wX2J1
ZnModjEsIHYyLCByZXMsIHNidWYpOworfQorCitpbnQgbWFpbihpbnQgYXJnYywgY2hhcioqIGFy
Z3YpCit7CisJaWYgKGFyZ2MgPCAyKSB7CisJCWZwcmludGYoc3RkZXJyLCAiVXNhZ2U6ICVzIG5c
biIsIGFyZ3ZbMF0pOworCQlyZXR1cm4gMTsKKwl9CisKKwlpZiAobnVtYV9hdmFpbGFibGUoKSA8
IDApIHsKKwkJcHJpbnRmKCJubyBOVU1BIEFQSSBhdmFpbGFibGVcbiIpOyAKKwkJcmV0dXJuIDE7
CisJfQorCisJc2l6ZV90IG4gPSBhdG9sbChhcmd2WzFdKTsKKworCXRlc3Qobik7CisJCisJcmV0
dXJuIDA7Cit9Cg==
--=_62150f2a5f6d069034fa03da2abf804e--
