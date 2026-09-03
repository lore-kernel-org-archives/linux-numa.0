Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazon11021130.outbound.protection.outlook.com [40.107.57.130])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF785476CD2
	for <linux-numa@vger.kernel.org>; Thu,  3 Sep 2026 17:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.client-ip=40.107.57.130
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1788457997; cv=fail; b=Xf8k4qDzEiM5QGr6Om1woGaGdaxQizFw3SVRjc7g0+b/VlcyiETt51eaoAl+VxFMkMrsHq4usamYF123leohVwHzrXyNjlTLcnXPtMTetsMPRwZJl/EyZe86zJt7PrBRsW4to6rRroLhmA2OaphdkYZ0K35od6rqbZ+nCwPkF5k=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1788457997; c=relaxed/simple;
	bh=N/LhMZRhViQGpj5yGOKs0IiQ3xl5FE82uG9xDWN5Tb8=;
	h=Message-ID:From:To:Subject:Date:Content-Type:MIME-Version; b=AGXuNM7E5uD6j0vORp8IuMWCOiI5VlUjQO0vz+WCqEvShueMnU+nmkl/D/KobRua3Km7ZhUsv6hAZ1etrjVrYvBFsmS0BE4ySha3aBU8jP0X5h2RVGccP5E2aD9XT6E/RRK/EnCUZCYBurNRnpNF8g4UdCMA4+k8/l6p/hsfRtw=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wishpondairange.pro; spf=pass smtp.mailfrom=wishpondairange.pro; dkim=pass (2048-bit key) header.d=wishpondairange.pro header.i=@wishpondairange.pro header.b=mD94WJRC; arc=fail smtp.client-ip=40.107.57.130
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wishpondairange.pro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wishpondairange.pro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wishpondairange.pro header.i=@wishpondairange.pro header.b="mD94WJRC"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttCcRcCqd0r3+P22XmgY7CyX5LMgQeys/fhungiQfS6BSqZdeG0z5UktHEigOFbqcjRs0qURXxixACxOt/Z2ZH8HiCvVTSGG5PYnxQn++E0NhynFPrrIDXjbVntqI3iZV0JP4tgx2QKyGuuT1nyRM4Bv13XFNvGDVuGEo2og+a4i6Muane7xtTQJOb3OK1VzTmR8D5Oqxo7FZMGPs9/f3aRnZrO3MmOnYyGqdP8SJVhyrxlzn+HYwICEKozRSpKPsSA4MopSd+qKT/WecofwNlIZvjdLQFE5tFsRuW7LbVKn84ROl61AoNLtWkBagZ/4PoEYVNK5RRXxiOSQ03TgXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/LhMZRhViQGpj5yGOKs0IiQ3xl5FE82uG9xDWN5Tb8=;
 b=unRwuT0yGpCsgkrb62PeL9fUtU+CPtJx3x3e8qr4w5c38h3JAKiRJEL6W3pBP6mCqgRAAGM/ot758lwVNcLyvU0izzD8mY9uRZ+ZdmgdO1vEpvrYtU7M1tPh8svY23zHlmp0fYVtTj/o477IFxkAUT2Ce1BbZchezrqGy6sbiNdNDSbLgzLQWSdd+Ih5C/bBbWwfZTKJ0yKB97afZcyfntLt8FJiJ2hNHeMwjll4yCIz6ekGhh4W2Oc/fLHVwEHffxKxAfh0GnPoAQ9JexOCuQPp1Rt7ux88eTcKi5vZTj6f9cfQFG0TaaobKEJ8bKm+MstlczwSYjPVdsVwQEFgYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wishpondairange.pro; dmarc=pass action=none
 header.from=wishpondairange.pro; dkim=pass header.d=wishpondairange.pro;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wishpondairange.pro;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N/LhMZRhViQGpj5yGOKs0IiQ3xl5FE82uG9xDWN5Tb8=;
 b=mD94WJRCO5cvzb0HC0WJvbxLvFlTRbqEDWBnTxzUxrDtKzrGIM8uq/SL6HK37OpmXXK3qfYCbzwB1ARA+WknKTuG16E7ggbRbTbLsAVe9cuZEmrRi8N/x22fU2AfEnC2wTb8ZZZQSuMql6JesfabH0IPhMl45DL3RtLxG8HJ03djy85Jim+YOFjm/CsnpcUDrtQjGhCn3/+UpFfAGBjENRPstleWV6iGWL2NUBCNQyVuFSY8UiErOv4961OPULqFxdy26IN7YGyYxl4OGPHbjbwBlNFft3PDqH4Zyq0G1gCfrPpHHedi5uehWK70QKEN6/aJ6KCCboD62RHxlZ5I5g==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wishpondairange.pro;
Received: from PN3PPFB60FBFD6F.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c04:1::4a4) by MA7PR01MB021434.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:238::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.360.10; Thu, 3 Sep
 2026 17:53:12 +0000
Received: from PN3PPFB60FBFD6F.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::3b8b:a359:8a0f:3e50]) by PN3PPFB60FBFD6F.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::3b8b:a359:8a0f:3e50%5]) with mapi id 15.21.0382.007; Thu, 3 Sep 2026
 17:53:12 +0000
Message-ID: <01a06867-2faa-7b08-954b-ce1166700cba@wishpondairange.pro>
From: Paisley Perez <p.perez@wishpondairange.pro>
To: linux-numa@vger.kernel.org
Subject: Andikleen new clients
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Sep 2026 17:53:08 +0000
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: BL1PR13CA0131.namprd13.prod.outlook.com
 (2603:10b6:208:2bb::16) To PN3PPFB60FBFD6F.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c04:1::4a4)
Precedence: bulk
X-Mailing-List: linux-numa@vger.kernel.org
List-Id: <linux-numa.vger.kernel.org>
List-Subscribe: <mailto:linux-numa+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-numa+unsubscribe@vger.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN3PPFB60FBFD6F:EE_|MA7PR01MB021434:EE_
X-MS-Office365-Filtering-Correlation-Id: cef1f2cc-c119-4872-d2ba-08df09e438b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|10067099003|18002099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	xHMSr6kJ6gJPBDRkmUPZ3C8Lt62dWkCAHmaaax6DwFvvOVsex3RXf7QMXGDi2NTpnA83IMKbxEeE3KEorClZirL6tliRlXV3rP22qIruSOv1QliF4W8p9re5L8yRiPDat2yoFXW7wPvTeLrOqzz2WbeZwXip0PG4RBYB46I9PdWihgRW8ZyJntqDOSJGTSncuPGrVXM7veQhQ5p5JYyNnG78grICezphA36R4mGDgLFzokZeacZOIqOynaaeP68tPMaUNaS8Kq+skpC4+gQdoOU+SptySARH+wA47+IiLQCSYSXY3w4oeUiYVaiFGjvpVzlmV3CVxOcQLpo+imG3h6TSTvAbOizuqOxk4N3AQ5LtAj7F4u+Ao8tWXOdvTFYVelkAAIhKXg2Ibj12zGRkVcKfl9v2Y64FMFIPNPWEcQZUxT+H999YTYWdgx2YaqNc7PKSVXoyJIreNWH+CB7uFpaRPWbRcLpu3PjhBALIa4c5/h0br16/6d8V0dVupTkO6JHNE1ModGVI+sMUtTupnVcnyXXhirPQfcWXMnyMZtc3VVyUYxs+DN0Sxq9lTO8PXAAcNYmONi6PydVdKNNR3tyM6r1C+TBSXOuVKYxnFZp2Ki8PaeatkrHhElE1SLzz7tL2y9I+il3zwSYGOTHwPsJ3m2GhjkjyZBiIJsvi0jg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3PPFB60FBFD6F.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10067099003)(18002099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2x2UjM1MGgwSm9BT0FuL3ZETnd6MnRZR0d2RS96WVdNcjBNUU5KcU1kcUE1?=
 =?utf-8?B?eWFvamFiMzlNNXhLbEQ4SEJlcTRmNFpjaGplTDdRcDNMeDFqS1greURaTWQ4?=
 =?utf-8?B?dlF3bmREUWVoeS9VZUlQRXk5QUdzdTZTbjBFK1o1UG1BcVVRN1J4cXYyUlFw?=
 =?utf-8?B?YzlldVFORkFDYjZhR25NVWxjVytTLzF6MkpJbzNoNWR4R2QzWWRKdGQ1RFNQ?=
 =?utf-8?B?NmREdnlTcklGN21RYWpTekNzc0daUjVTT0txU3dZc0UyUHU5S0Yyd3dLMGtB?=
 =?utf-8?B?QmpXZ0svRjd6bHkwVHFKdU0wMTViQlBxT3dRWEVwTXIyMUkvRG1IbUJaOVkw?=
 =?utf-8?B?Ukdzdi9SeUl2WS9aZjB0bFNObUt3ellMWU9xdkVRREtwMHAzajlZWmhvUWhm?=
 =?utf-8?B?WWovM1Bsdk12N0lLU0wyVTZYTThjZUtKRHJmQVBVQWVxL3ZWc2xtczVCcDZq?=
 =?utf-8?B?YWNiOC9VdHJSZzhmOGU2VlpUMUxIU0k1NHV4UXlkalV5RTFCTVgrSW5Tcjl6?=
 =?utf-8?B?dW9KWTUzZThGTWlUYTdpeEhlYU4zeUlkYjRRY0NpSXdBK1RNUExqejR2SkdT?=
 =?utf-8?B?KzBRVnFWUktCbE9qVDBDN0Rvd2lMMS83Z1dnWWIwSE5xV0JiZkozUkMvREJ0?=
 =?utf-8?B?dW40TklxSE5YaXBOY0tIdEdhK0JlYUJRQjd5cTE5TW5IeVdnOE5aSmloL2da?=
 =?utf-8?B?V1dRNFBwSVBCVlhlbVJjVno3c1RaVi9HVGN4enlNclRXbXliMmR3cW5rZzla?=
 =?utf-8?B?T1NYcE1FYWR6aU1NVGd6YmdMWTdqK1ZiWmFlWXNaY1M1ODN2MzVqbFhiK0xY?=
 =?utf-8?B?S2pkWGRCY0V0c3ppa2wxKzNMNUs2emdEQjNCQmdrY3plYzcwaUhMeE1tZi9y?=
 =?utf-8?B?QXloL0dHWkd0K3Z2dHhrRDZoU3lHU2VjRjkySVRVZFRudnl0RlFsWjhKMEpB?=
 =?utf-8?B?Y3VJU1NvWFFrdjNGVjUyQ3UwTXJLbk00RWtqaEd1YTRVQTFDdmZYUUpXSk1H?=
 =?utf-8?B?eG9aOHd6MDMyMVkwZ2RyNUZkWWZ2UHNVMTRVMzB4dndMWFBQT1JTclp5ZUN4?=
 =?utf-8?B?SXJSM1NMYmtDUUpYT01NaS9XdDdDRmFhRXdTVy9xNC9qZ0VZMS93dXZiQ1NI?=
 =?utf-8?B?azhaa0ZndWVvQXVmaDBabWN5b3Q3dFhpNVVTMmdhYm9zSlRwbGFLTXJHc2dy?=
 =?utf-8?B?bTdpSzBtN2dKU0NQR05JSWxNLy9QVW05aFR6QWlxQ0hiU1VMeldVcTJZaTNz?=
 =?utf-8?B?RlBRRDRyelRSelNBUXNudmZuV2h1Ri9tZDcvSzBWZUxKUHlpbloxWWF0S3hU?=
 =?utf-8?B?ak1wNDYrVTJQZVUxeVlKbHA2L2F5aDM0K0syYTE1bVBxcnRrdkdGTWVzR0J2?=
 =?utf-8?B?UzlHL3o4Wlh1MGJwcGYxZGowSGNKeFhGS2U0WU1jTXdEdTlCa2p3VUpaMmJw?=
 =?utf-8?B?Vm80OVd3OUhCL2dVNnI2cXo4Mjc5TFpaNGx6ZkNxbHl1UkN6ZFRJQ3Q1SU1N?=
 =?utf-8?B?WGtEZ1FMcHczZ0laODNMbFR0SkdOTXRHWCtmSnFWYVVaZkRwV0dqeG9haTBM?=
 =?utf-8?B?dWFweERvQlphVjdHVFA0cjR1UVNYbldBdzV6OG5iUUZPazdTeUFsQk1tckFR?=
 =?utf-8?B?N2pObFVJSnR6THpnZHJieVJmSDVoVHlCQXlwR1NJcWMyYlAzMkxpcXFZeTN1?=
 =?utf-8?B?Mi9Sdm0zTGx1b2dtdFJZZzNsMUhaeFFlOCtPWEg4OGJ2OEpKQTEvaGUyZmhp?=
 =?utf-8?B?ODlzeERXMXpCVG5KUGhoR2RHaFZnMkV6N0w2VVd4cjVqTS9PUjI2dmlNWWJV?=
 =?utf-8?B?c2M0K2J4aHZSVm5idndhMWdkb3NJZ1l2TW5OQmtadmx1Z3YzZ3FJU1lwWFV3?=
 =?utf-8?B?VnlPNHA4SEtqTGNzcE1Bdlh0ejQvVjVvZ1ZHbWNZUkk3Tm5NWFpTdmh6UEJ4?=
 =?utf-8?B?dDd0Z1JsMmFDbFVnN0kyZDlkTVNpVWRwVmZJNDQwd1RiRFpNd3BjOU1yMUY5?=
 =?utf-8?B?RGgyKy9WZUI3bGI5WU43cUtLMys0VlZrYnNIUVJSRFE2OGNiYTB6MmNSOU90?=
 =?utf-8?B?U1djUU43YnAwbmJrUGxLaHR2WHorc2ltTC8yalpxUk83Q21SNFpEWlRRenZn?=
 =?utf-8?B?V05qTXE1UmZBUVNPK3czakpIR2owbmRhZ3VqWE41MHRBQW83Zmo2QUJwS2NF?=
 =?utf-8?B?S1NFYTNoU09aSHJ0ZG92cHczczFRZTVCSWU1TW1kbDZRVVdMTVFqTzVxN2hV?=
 =?utf-8?B?cjN6aGxuZXpCTUJWck1sdU1iYVNKamJzbktqajgyRnZ5a2FXUHRvTUZLUjNB?=
 =?utf-8?B?L3hybzBJQmFaQmZEQW52UFA1QXhhQk9uZVRqL0NxZ0FLRkl5N2NDaDVlaXV3?=
 =?utf-8?Q?lpL5zkPjEDtJg68s=3D?=
X-OriginatorOrg: wishpondairange.pro
X-MS-Exchange-CrossTenant-Network-Message-Id: cef1f2cc-c119-4872-d2ba-08df09e438b0
X-MS-Exchange-CrossTenant-AuthSource: PN3PPFB60FBFD6F.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Sep 2026 17:53:12.1143
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 20977877-574f-467a-ae05-67161e289ce6
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6u1U4NsZ/+QmS7m48SmNwKpShBD8aIgDnZB/NvS9aqFOFTYCn+DcHx57PmUEdIzM05r64xOWjQyZidHkELHhDoTSe7zYqOcqBwQX5tLXHbg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA7PR01MB021434

Hi =C2=A0

I came across your website and read about your jewelleries.=C2=A0

I work at Wishpond, a lead generation company that helps jewelry stores get=
 more customers and boost sales.=C2=A0

We recently helped a client generate 150 new inquiries in just 20 days.=C2=
=A0

Can we chat about how we can do the same for you?

Thanks,
Paisley

