Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865334;
	b=kcfFPWbHDhrsWTFicO05k8I5cjyN4p1KlgLeMgRsqRSSeypzSkcd9n1fy6Y7vkh6rOwN
	 IVmI+oBjZTqBz3j5CJIOB/G6eeljrx0Tt3wQQkWUOnArvpLHRtMG/ObO0a0hOiZr+9ju/
	 KwZ2gBywCwnTv7K7FdGJzdedO1vlh+QvTpk/PKEgrIBJ+WgQMl3hqMY/UBtUQ8rs5xqqR
	 iNsrtByXmceuNLCK55itJU6c7S6NDSzY+v/ts1ngb+gd8oO8nxH2o+AovGijazYeC0Xo8
	 +PI/Z3Qjf1c/VPutqUd3cRUKTKbbdynZNxP59EI/xgi+jSSFETorgIuhl4koDG7RiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865334;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-ID;
	bh=lijh8rmcq4w4t9+Nq8TXtHombFjsWWmpOUOHyk2CWhw=;
	b=WsYsSc+ApWZnKI7zOzqkqkuWiKUqiZDmGyhga1BUQNCemxE5dGurpxPLuSnrHTnYgTcd
	 NtGhgst8BmxLfKU41jpo1tniGE1ku1/0eM6F7ugwD7drdkNZfD+fU+BpX4iiX+bLhBDZc
	 cHWhq+hbSAr5m4y0rCEqj1C1C9Lh+Ps7TLvVTYo4JyKpT+SpHmpkKncrtkofSTTWfzpCs
	 ytDtCt1denOmDJbUx5Z1AqoHarLjl4pyR9uE9i3aKpGaiFGOH3wxG7GnQ4BW51y2zTsIh
	 rV/9N/SFsogxwXyGK7YA7nsnGpfCVzuw3c82wKYIY3In6twVKja50KNFhnPanbR4GzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=RgVFNh9l;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9FF606A31A;
	Mon, 21 Dec 2026 15:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=RgVFNh9l
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797865328; h=Content-Type:MIME-Version:Subject:From:To:Date:Message-ID;
	bh=lijh8rmcq4w4t9+Nq8TXtHombFjsWWmpOUOHyk2CWhw=;
	b=RgVFNh9l0DVjgxhP9sVspAy2LtkzAJxzJdQqXBv3qV5laP3BSNiCSizVX4G6+rmNEAKFSYWhXnUv6vjvkId9xgKQgSGd60YCrTA7tDfzyBLdufKclejwGP0nxbXa8WKs0vLoQf8lQBW6iheHwaDkLSMU13FbPfvc0o5co7hBXE0=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08075225|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0101939-0.000795718-0.98901;FP=1642556549192894127|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kStvTe6_1797865327;
Received: from 127.0.0.1(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kStvTe6_1797865327 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 23:02:08 +0800
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Subject: Re: [PATCH] spi: spi-pci1xxxx: wait for the SPI interrupt before clearing transfer state
From: Weibin Liu <liuwb@xiaopeng.com>
To: Andrey Misiurov <andrey.misyrov@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
    linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218113229.1266772-1-andrey.misyrov@gmail.com>
References: <20261218113229.1266772-1-andrey.misyrov@gmail.com>
Date: Mon, 21 Dec 2026 23:02:07 +0800
Message-ID: <179786532764.3360220.17193070415685591280@xiaopeng.com>

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMTE6MzI6MjlBTSArMDAwMCwgQW5kcmV5IE1pc2l1cm92
IHdyb3RlOgo+IHBjaTF4eHh4X3NwaV90cmFuc2Zlcl93aXRoX2RtYSgpIGNsZWFycyBwLT50eF9z
Z2wgb24gZXhpdCwgYnV0IGRvZXMgbm90Cj4gd2FpdCBmb3IgdGhlIFNQSSBpbnRlcnJ1cHQgaGFu
ZGxlciBvbiBpcnFbMF0uIE9uIHRoZSBsYXN0IHNlZ21lbnQgdGhhdAo+IGhhbmRsZXIgc3RhcnRz
IHRoZSBETUEgd3JpdGUgZm9yIHRoZSBSWCBidWZmZXIgYW5kIG9ubHkgdGhlbiBjYWxscwo+IHNn
X25leHQocC0+dHhfc2dsKS4gVGhlIERNQSB3cml0ZSBkb25lIGhhbmRsZXIgb24gaXJxWzFdIGNh
biBjb21wbGV0ZQo+IHRoZSB0cmFuc2ZlciBpbiBiZXR3ZWVuLiBUaGUgd2FpdGVyIHRoZW4gY2xl
YXJzIHAtPnR4X3NnbCBhbmQgc2dfbmV4dCgpCj4gZGVyZWZlcmVuY2VzIE5VTEw6CgpMb29rcyBy
aWdodCwgYW5kIHRoZSBGaXhlczogdGFnIGlzIGNvcnJlY3QuIDBiNTkxMzMyYTJiZCBzeW5jaHJv
bml6ZWQKaXJxWzFdIGFuZCBpcnFbMl0gb24gdGhlIHRpbWVvdXQgcGF0aCBidXQgbWlzc2VkIGly
cVswXS4KCk9uZSBub3RlIG9uIHBsYWNlbWVudDogZXJyb3I6IGlzIGFsc28gdGhlIGV4aXQgZm9y
IGEgc3VjY2Vzc2Z1bCB0cmFuc2ZlciwKYW5kIHRoYXQgaXMgd2hlcmUgdGhlIHJhY2UgaGFwcGVu
cyAoaXJxWzBdIHN0YXJ0cyB0aGUgUlggRE1BLCBpcnFbMV0KY29tcGxldGVzIGluIGJldHdlZW4s
IHRoZW4gc2dfbmV4dCgpIHJ1bnMgYWZ0ZXIgdGhlIHdhaXRlciBjbGVhcmVkCnAtPnR4X3NnbCku
IFNvIHRoZSBzeW5jaHJvbml6ZV9pcnEocC0+aXJxWzBdKSBzaG91bGQgc3RheSBhdCB0aGUgY29t
bW9uCmV4aXQsIG5vdCBvbmx5IGluIHRoZSB0aW1lb3V0IGJyYW5jaDsgdGhlIGV4dHJhIHN5bmNo
cm9uaXplX2lycSgpIHBlciBETUEKdHJhbnNmZXIgaXMgbmVlZGVkLgoKSSBkb24ndCBoYXZlIFBD
STF4eHh4IGhhcmR3YXJlIGVpdGhlciwgc28gY29kZSByZXZpZXcgb25seS4gVGhhbmtzIGZvcgp0
aGUgaXJxX3NpbSB0ZXN0IG1vZHVsZS4KClJldmlld2VkLWJ5OiBXZWliaW4gTGl1IDxsaXV3YkB4
aWFvcGVuZy5jb20+Cg==
