Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963420;
	b=ItDS1/9ZIjVuvqQH8SDuIQ/YB5v58VXsW7fDR4TQ92r46VKmAC5k6GWZPuz+pybdySpn
	 wCbdKqiGtqMHtjJWIUGM6IMx8SjQSLAVf3E1Kc37OtU3QboBnqY2eJwX6w9Bry9iE/Als
	 zlVEjxQ1aoo0+8aIEcnsS9DmHHe3ae8ZewiCEdQmXOlk7U25G9MsYiyulQCSaFkBGVW/b
	 U25W41Jn+155AbwzKw6HDKc0WYUyEslVS2KHCOtl0I+QCqpr8x8vMFLTQl4BCyMYbrmw6
	 3Orm+0P9FQy9rzTke83N4NhfAMm40GguQHNZVPgOZX5LD0Tny/Vo62/ZVGCMD/MRw0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963420;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=MM2yQN7et46OqDlO9JeFVY8Ry71vqa/ul4KdTOz3kUw=;
	b=N1cqiyBIyB91YRAykcJGqaDbMis408yrxN+XHIeQKl5oHSOMSB8qt7ChN1q28894RpKk
	 h7b7hH9DZg/E/UvAJsmzmmtcQbJjdOliWXjixkRl3sVvnisggcbFa66GIpCv1z8psEK0+
	 MYRTenWTQRGyinlLtkD8eZUEEN5UaE4zE2XhDLHPfOjK4v17fuL1zIJZJgHR4xZbS40Ml
	 4K0BbYOB6EMyH+CjZxPcEfYoSfkUMWXvyTzkBPUNBgiXu1acxU4tBK7m+aDv8BvAo3dBq
	 yYAUVBv9Nml5PZ3WKNh0f9Qhj1V7Jgj9ppGwagY+3U1/pUG2y4J9EO8M+l2Y8/rUstg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bkqt6vAi;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3743606A31D;
	Fri, 11 Dec 2026 04:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bkqt6vAi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=MM2yQN7et46OqDlO9JeFVY8Ry71vqa/ul4KdTOz3kUw=; b=B
	kqt6vAiCeSR1aqe97GlReaQ4L0iMgMQ/2hJFvgwGZv/fcJUHS32ZCk8ga2mTKbjH
	33xaAeA4OsNNJ34KTs74bDgiFagu6V151faQcSzhDXHQ6BFGlzoNa5QfoNBv5gv7
	CYQWU+mDv90SHkfwBSSF01JEamE5Ty8/EM5/XtKSIo=
Date: Fri, 11 Dec 2026 12:30:00 +0800 (CST)
From: zl020895  <zl020895@163.com>
To: "Mark Brown" <broonie@kernel.org>
Cc: "Long Zhao" <longzhao@ambarella.com>, linux-spi@vger.kernel.org,
	"Serge Semin" <fancer.lancer@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re:Re: [PATCH v2 2/2] spi: dw: add Ambarella CV75 quirks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <179690973719.176092.1864193727101773475.b4-review@b4>
References: <20261210-cv75-spi-v2-0-8a2d99a83213@ambarella.com>
 <20261210-cv75-spi-v2-2-8a2d99a83213@ambarella.com>
 <179690973719.176092.1864193727101773475.b4-review@b4>
X-NTES-SC: AL_Qu2SBPWdvEwr5iWZYukdnUoTj+Y/XMK0uvwk1YdVc+EEqiPQ0w0QXkJOOFvI+sKGLQK+ux+GVTNXycF0ZoN+wlp1NJq/AvWuDW+8GwLLWA==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <2b42e92c.3c89.1a2635d7b4c.Coremail.zl020895@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:aigvCgD3vy1IfBtrk9uAAA--.1652W
X-CM-SenderInfo: d2oqjiqyzvqiywtou0bp/xtbC7QjSRGsbfEhcpwAA3M
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

QXQgMjAyNi0xMi0xMCAyMTozNTozNywgIk1hcmsgQnJvd24iIDxicm9vbmllQGtlcm5lbC5vcmc+
IHdyb3RlOgo+SXMgdGhlcmUgYW55IGRvd25zaWRlIHRvIGRvaW5nIHRoaXMgZm9yIG90aGVyIGRl
dmljZXMsIGl0IHNlZW1zIHNhZmVyIHRvCj5qdXN0IGVuc3VyZSBldmVyeSBwb3NzaWJsZSBiaXQg
aXMgZnVsbHkgbWFza2VkIG9uIHN0YXJ0dXAgc28gYW55IG5ldwo+aGFyZHdhcmUgbGlrZSB0aGlz
IHdpbGwgZG8gdGhlIHJpZ2h0IHRoaW5nPyAgSXQgc2VlbXMgbW9yZSBsaWtlbHkgdGhhdAo+bmV3
IGJpdHMgd2lsbCBiZSBhZGRlZCB0byBJTVIgd2l0aCBjb25zaXN0ZW50IG1hc2tpbmcgYmVoYXZp
b3VyIHRoYW4KPnRoYXQgc29tZXRoaW5nIHdpbGRseSBkaWZmZXJlbnQgd2lsbCBoYXBwZW4uCgpI
aSBNYXJrLAoKQWdyZWVkIHRoYXQgbWFza2luZyBldmVyeSBiaXQgb24gc3RhcnR1cCBpcyB0aGUg
Y2xlYW5lciBmaXguCmR3X3NwaV9yZXNldF9jaGlwKCkgY3VycmVudGx5IHVzZXMgbWFza19pbnRy
KDB4ZmYpLCB3aGljaCBpcyBhCnJlYWQtbW9kaWZ5LXdyaXRlIGFuZCBsZWF2ZXMgYW55dGhpbmcg
YWJvdmUgYml0IDcgYWxvbmUuCgpJIGhhdmUgbm90IGZvdW5kIGFuIGluLXRyZWUgdXNlciB0aGF0
IHJlbGllcyBvbiBhbiBJTVIgYml0IGFib3ZlIGJpdCA3CnN0YXlpbmcgZW5hYmxlZCBhZnRlciBy
ZXNldCwgYnV0IEkgYWxzbyBjYW5ub3QgY2xhaW0ga25vd2xlZGdlIG9mIGV2ZXJ5CklNUiB2YXJp
YW50LiBJZiB5b3UgYXJlIGZpbmUgd2l0aCBhbiBhYnNvbHV0ZSB3cml0ZSBvZiBJTVIgdG8gMCBp
bgpkd19zcGlfcmVzZXRfY2hpcCgpLCB2MyB3aWxsIGRvIGl0IGFuZCB0aGUgQW1iYXJlbGxhIHBs
YXRmb3JtX3Jlc3VtZSBob29rCmdvZXMgYXdheTsgb3RoZXJ3aXNlIEkgd2lsbCBrZWVwIHRoZSBB
bWJhcmVsbGEtb25seSBjbGVhci4KCkJlc3QgcmVnYXJkcywKTG9uZyBaaGFv
