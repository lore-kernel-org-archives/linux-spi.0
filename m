Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652380;
	b=hr6vhhXC5xYjcJcumyQjbGoj/cp4MP//oqN07MGaud6RmQCTmXCaMnTkmbaZPRXCBpoJ
	 Sde+YJ9ios7UqK4gdxMYwqEQn7kM6iBLfxwC9Pj5zJkAOVYmcxqXuY60h1TeDUKPxRVQP
	 oIlCS9VfVV3trd+Zeq6VSh8XjF47fOVTQFF7yh+XWWPoEDkGw2M8XyT36KgWidFAKfCfl
	 WdganLNQyCe+k1nWeUCzrgKEV9lqHv0g36Q6htD0uKR1TYDTgIpvDV5a/8xw8GoCHiGrI
	 SFMd1lqmm+BxhmZppgD82c9MJprNA/OZj5CfA/j5KW8JPN1IzdgllroaRw8+yWEW1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652380;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Reply-To:Message-ID:Subject:X-Mailer:MIME-Version:
	 x-aliyun-im-through:References:x-aliyun-mail-creator:In-Reply-To:
	 x-aliyun-mailtrack:Content-Type:Content-Transfer-Encoding;
	bh=pOHTx8YTVdUkVrIrgmpBFdIe3a+LYumaGCUB054Ahjc=;
	b=JXxXDIX07ANUJPB1YmNYjgOdOccyEF4CPvgIuQjyMzWn5iAWMVD2+Jz6IEaY5zMl/smK
	 Hnewzy3RCH6B3rOJO1erGBkX4IgexisDPx8U1YHVzCAVUNB/PPOQ5ZAYtycrkNemKsgZs
	 fpe++Hfb8LsY+tveGdKk2NswFfjq7+Hk9F0SJlmRdvFjEVjXY2uVg//vnhG87HUvI4xB4
	 jjq8p26US50lqZ6Q/vmQylt0VhaqXQIlwGCohuLn82mhG30MCJkXqL5j73h4fu9Y6pYgY
	 fzRbHNWnPwo8Awjgw1JJ6B7mS5PdrqLXvpJ7qKU+QAae+MRHIl7yTg35W9/GOTmhRxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=rLitpNJs;
	arc=none smtp.remote-ip=115.124.28.196
Received: from out28-196.mail.aliyun.com (out28-196.mail.aliyun.com [115.124.28.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EFF606A33D;
	Mon,  7 Dec 2026 14:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EFF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=rLitpNJs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1796652368; h=Date:From:To:Message-ID:Subject:MIME-Version:Content-Type;
	bh=pOHTx8YTVdUkVrIrgmpBFdIe3a+LYumaGCUB054Ahjc=;
	b=rLitpNJseANudDSoMeIrWt6CcecPOPGd37NPHQBPhBlg9f3z2oev2c2Lk7wWDYd69XhQEVbyViGxjrQrO4dGuDKIPqYPeT8cKmecMSHSnR2Hy8GvQjjkfmc8HeIsMt5VT5DJ6YzkpC+HBUZajZQIm1ooJRz8gla6AP/VrZ812Z3e89snNPbb1i/uZapOC0pjhduNzB7y0+RuscJtG8JXEOlHCEQusCtXgCz0c99aEm5neDtxQQipVwb/rE7dUMzJKlQH8TmD4aLo0Ra91H2+hHLSeYWhh2xfrWPrULuOn/7h7MmjTzaMa3E5TJ8IPzFL6joi/lx7e8Ts8fQ/n4gBpw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2294387|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.00666372-0.000385044-0.992951;FP=10230697395560687515|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DW;RN=6;RT=6;SR=0;TI=W4_0.2.3_21251927_1796652367639_o7001c288;
Received: from WS-web (chunyuzhiqiang@yinhe.ht[W4_0.2.3_21251927_1796652367639_o7001c288] cluster:ay29) at Mon, 07 Dec 2026 22:06:07 +0800
Date: Mon, 07 Dec 2026 22:06:07 +0800
From: "chunyuzhiqiang" <chunyuzhiqiang@yinhe.ht>
To: "Mark Brown" <broonie@kernel.org>
Cc: "Frank Li" <Frank.Li@nxp.com>,
  "linux-spi" <linux-spi@vger.kernel.org>,
  "imx" <imx@lists.linux.dev>,
  "linux-kernel" <linux-kernel@vger.kernel.org>,
  "=?UTF-8?B?SGVpa28gU3TDvGJuZXI=?=" <heiko@sntech.de>
Reply-To: "chunyuzhiqiang" <chunyuzhiqiang@yinhe.ht>
Message-ID: <117d5053-f3a1-404d-b000-18d32c79b8d0.chunyuzhiqiang@yinhe.ht>
Subject: =?UTF-8?B?UkXvvJpbUkZDIFBBVENIIHY1XSBzcGk6IGZzbC1scHNwaTogYWRkIGF0b21pYyB0cmFuc2Zl?=
  =?UTF-8?B?ciBzdXBwb3J0?=
X-Mailer: [Alimail-Mailagent revision 34][W4_0.2.3][null][Chrome]
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
x-aliyun-im-through: {"version":"v1.0"}
References: <20261128042018.344919-1-chunyuzhiqiang@yinhe.ht>,<179641068450.164407.16800548290432956416.b4-ty@b4>
x-aliyun-mail-creator: W4_0.2.3_null_QuNTW96aWxsYS81LjAgKFdpbmRvd3MgTlQgNi4xOyBXT1c2NCkgQXBwbGVXZWJLaXQvNTM3LjM2IChLSFRNTCwgbGlrZSBHZWNrbykgQ2hyb21lLzEwOS4wLjU0MTQuMTIwIFNhZmFyaS81MzcuMzYgZGluZ3RhbGstd2luLzEuMC4wIG53KDAuMTQuNykgRGluZ1RhbGsoOC4xLjAtUmVsZWFzZS42MDIxMTAxKSBNb2pvLzEuMC4wIE5hdGl2ZSBBcHBUeXBlKHJlbGVhc2UpIENoYW5uZWwvMjAyMTAwIChMaW51eDYuMTIuMTAwK2RlYjEzLWFtZDY0OC4xLjAtUmVsZWFzZS42MDIxMTAxKQ==uM
In-Reply-To: <179641068450.164407.16800548290432956416.b4-ty@b4>
x-aliyun-mailtrack: {"foreign-track":"0"}
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64

SGkgTWFyaywKClRoYW5rcyBmb3IgYXBwbHlpbmcgdGhlIHBhdGNoIGFuZCBmb3IgdGhlIG5vdGlm
aWNhdGlvbi4KCkkgdW5kZXJzdGFuZCBpdCBoYXMgYmVlbiBhcHBsaWVkIHRvIHRoZSBmb3ItNy41
IGJyYW5jaCBhbmQgd2lsbCBnbyB0aHJvdWdoIGxpbnV4LW5leHQgYmVmb3JlIGJlaW5nIHNlbnQg
dXBzdHJlYW0uIEnigJlsbCBrZWVwIGFuIGV5ZSBvdXQgZm9yIGFueSBhdXRvbWF0ZWQgb3IgbWFu
dWFsIHRlc3QvcmV2aWV3IGZlZWRiYWNrLCBhbmQgSeKAmWxsIGVuZ2FnZSB3aXRoIGFueW9uZSBy
ZXBvcnRpbmcgaXNzdWVzLiBJZiBhbnkgY2hhbmdlcyBhcmUgbmVlZGVkLCBJ4oCZbGwgc2VuZCBp
bmNyZW1lbnRhbCBmb2xsb3ctdXAgcGF0Y2hlcyBhZ2FpbnN0IGN1cnJlbnQgZ2l0LCB3aXRoIHRo
ZSByZWxldmFudCBsaXN0cyBhbmQgbWFpbnRhaW5lcnMgQ0NlZC4KClRoYW5rcywKQ2h1bll1Wmhp
UWlhbmc=
