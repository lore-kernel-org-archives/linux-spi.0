Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.36.163.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092534;
	b=H92ZRgZshi3n/6Cxpc2VkRYVaE3OswYlficKyyGPAGL/ojw6NtRZVdJNEY4SJstPidd3
	 GFkMEAccf7D60RRTHOr7LD25ZBXXVXLS9xXH0SQVQZyvicRou3vTarWOZombZrm1cIIjq
	 gWEbNBLqw+O0Ax3eprDPD5IlvRwAdxP/inUdJBaF8df1jB+DAujNvklgCMAeM7uned57K
	 Its2eAC3n17ESTsu+YotSxtTm5M5tzbu3CbKRB7jAXiCsUq8Kxb4tl42tWGVaxtb3eTf6
	 GuPtUcZ7ql9WsxazjGQpB/Gek6PCfREwM3KUXUUOLZSRkz3Jq+23Ml+qTB45Nojrj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092534;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-SEG-SpamProfiler-Analysis:
	 X-SEG-SpamProfiler-Score;
	bh=2J7T2Nmc/gDhBGkflcND8xtJrsNFZeto/eGX8ksDCBg=;
	b=W16jgxm7siznPlSkc5XJI1+NMXO6OE6lPkbD6MSITbT5titgOTibMtZWbQEDPTSSMJ7G
	 mRM8H7D9r+guAxu2DJpa3HjMtzwv8qRZAm8gcHbwe8bmSuYpPsZGWgNcoOgH37H5ypi3+
	 7R6796rVe9ICL0p1/B73eit5Q+lY9zgg1Bnnb0tGg4h8Snz4WNFnZs2Hso0xWH3L37qz9
	 WaPUgLaPOkD/eYNTWT4x9I0t+KYTyhvtamLRy2Uy0KQqtIZKVo2isGp9LSXA1WCEMZQ87
	 +CeDfpYEhiqob8Kqt/++zncJhrdZqOplhfzd/YyLk76rJnv9WpAKy2724bVYWGnGrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alliedtelesis.co.nz;
	spf=pass smtp.mailfrom=alliedtelesis.co.nz;
	dkim=pass header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=p1yaI5IM;
	arc=none smtp.remote-ip=202.36.163.20
Received: from gate2.alliedtelesis.co.nz (gate2.alliedtelesis.co.nz [202.36.163.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0953C606A320
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 02:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0953C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=alliedtelesis.co.nz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alliedtelesis.co.nz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=p1yaI5IM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alliedtelesis.co.nz;
	s=mail181024; t=1796092524;
	bh=2J7T2Nmc/gDhBGkflcND8xtJrsNFZeto/eGX8ksDCBg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=p1yaI5IM0gKRRrYWCnn0P19KMjVGGBVZ+AwooTFc3zc1TfnhZ4G+H2974gmQLmRjK
	 VGU50Vy0b5QgCq5/mecW+jaBJsL7ihzk8eFZwIu11sQaDif8m3tcuRiF/A9GiRVfBo
	 brLIjJs+my+plvLr/AAPeQW58v4s583+1uf9fUrzr0oXlkPydLWVlJyn2YwHslT/Wz
	 V3qMX4Ck4gfVcQE0AN4uIwE7AnXE7JTSS9eUk0iCCHERqcFUQCDbS1a5Fw4QlmGH9R
	 O0beb0Koy4WCSAVpWI01ZSzcknhSAQD3LLlkVlv5SkZZvoR2rat8Ji8grwV19MBN78
	 mNDpba+8mp/Ag==
Received: from svr-chch-seg1.atlnz.lc (mmarshal3.atlnz.lc [10.32.18.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by gate2.alliedtelesis.co.nz (Postfix) with ESMTPS id BEA592C03D1;
	Tue,  1 Dec 2026 15:35:24 +1300 (NZDT)
Received: from svr-chch-ex2.atlnz.lc (Not Verified[2001:df5:b000:bc8::76]) by svr-chch-seg1.atlnz.lc with Trustwave SEG (v8,2,6,11305)
	id <B6b0e326c0001>; Tue, 01 Dec 2026 15:35:24 +1300
Received: from svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) by
 svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 15:35:24 +1300
Received: from svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567]) by
 svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567%15]) with mapi id
 15.02.2562.057; Tue, 1 Dec 2026 15:35:24 +1300
From: Chris Packham <Chris.Packham@alliedtelesis.co.nz>
To: Pengpeng Hou <hppiscas@163.com>, "broonie@kernel.org" <broonie@kernel.org>
CC: "linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] spi: realtek-snand: select the MMIO regmap backend
Thread-Topic: [PATCH] spi: realtek-snand: select the MMIO regmap backend
Thread-Index: AQHdgM5NGHU4Z4vWBE2r/gZk5ezCGbdGnbEA
Date: Tue, 1 Dec 2026 02:35:24 +0000
Message-ID: <55a9ab70-1b40-4596-9b78-95ae5ca984d4@alliedtelesis.co.nz>
References: <20261130132531.83759-1-hppiscas@163.com>
In-Reply-To: <20261130132531.83759-1-hppiscas@163.com>
Accept-Language: en-NZ, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-ID: <4FD2507D2C96074B9E86DC34DB3905E8@alliedtelesis.co.nz>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-SEG-SpamProfiler-Analysis: v=2.4 cv=Hs/VGFTS c=1 sm=1 tr=0 ts=6b0e326c a=Xf/6aR1Nyvzi7BryhOrcLQ==:117 a=xqWC_Br6kY4A:10 a=drD7vYo3kbIA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=Byx-y9mGAAAA:8 a=TQXEUrhiGABe7icBU40A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-SEG-SpamProfiler-Score: 0

SGksDQoNCk9uIDAxLzEyLzIwMjYgMDI6MjUsIFBlbmdwZW5nIEhvdSB3cm90ZToNCj4gc3BpLXJl
YWx0ZWstcnRsLXNuYW5kLmMgaW5pdGlhbGl6ZXMgYW4gTU1JTyByZWdtYXAgdXNpbmcNCj4gZGV2
bV9yZWdtYXBfaW5pdF9tbWlvKCksIGJ1dCBTUElfUkVBTFRFS19TTkFORCBkb2VzIG5vdCBzZWxl
Y3QNCj4gUkVHTUFQX01NSU8uIFRoZSBkcml2ZXIgY2FuIHRoZXJlZm9yZSBiZSBlbmFibGVkIHdp
dGhvdXQgdGhlDQo+IHJlcXVpcmVkIHJlZ2lzdGVyLXRyYW5zcG9ydCBpbXBsZW1lbnRhdGlvbiBh
bmQgZmFpbCB0byBidWlsZC4NCj4NCj4gU2VsZWN0IFJFR01BUF9NTUlPIHNvIHRoZSBiYWNrZW5k
IGlzIGVuYWJsZWQgYXQgdGhlIGxpbmthZ2UgbGV2ZWwNCj4gcmVxdWlyZWQgYnkgdGhpcyBjb25z
dW1lciwgcmF0aGVyIHRoYW4gcmVseWluZyBvbiBhbm90aGVyIGRyaXZlciB0bw0KPiBwdWxsIGl0
IGluLg0KPg0KPiBUaGUgaXNzdWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMtYW5hbHlzaXMgdG9v
bCBhbmQgbWFudWFsbHkgcmV2aWV3ZWQuDQo+DQo+IEZpeGVzOiA0MmQyMGE2YTYxYjggKCJzcGk6
IHNwaS1tZW06IEFkZCBSZWFsdGVrIFNQSS1OQU5EIGNvbnRyb2xsZXIiKQ0KPiBTaWduZWQtb2Zm
LWJ5OiBQZW5ncGVuZyBIb3UgPGhwcGlzY2FzQDE2My5jb20+DQpSZXZpZXdlZC1ieTogQ2hyaXMg
UGFja2hhbSA8Y2hyaXMucGFja2hhbUBhbGxpZWR0ZWxlc2lzLmNvLm56Pg0KPiAtLS0NCj4gQUkg
YXNzaXN0YW5jZTogZ3B0IDUgKHBhdGNoIHByZXBhcmF0aW9uIGFuZCByZXZpZXcpLg0KPg0KPiAg
IGRyaXZlcnMvc3BpL0tjb25maWcgfCAyICstDQo+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3NwaS9LY29u
ZmlnIGIvZHJpdmVycy9zcGkvS2NvbmZpZw0KPiBpbmRleCA0OTA4OGU1Li5iYzkyM2Y1IDEwMDY0
NA0KPiAtLS0gYS9kcml2ZXJzL3NwaS9LY29uZmlnDQo+ICsrKyBiL2RyaXZlcnMvc3BpL0tjb25m
aWcNCj4gQEAgLTkzNiw3ICs5MzYsNyBAQCBjb25maWcgU1BJX1BYQTJYWF9QQ0kNCj4gICBjb25m
aWcgU1BJX1JFQUxURUtfU05BTkQNCj4gICAJdHJpc3RhdGUgIlJlYWx0ZWsgU1BJLU5BTkQgRmxh
c2ggQ29udHJvbGxlciINCj4gICAJZGVwZW5kcyBvbiBNQUNIX1JFQUxURUtfUlRMIHx8IENPTVBJ
TEVfVEVTVA0KPiAtCXNlbGVjdCBSRUdNQVANCj4gKwlzZWxlY3QgUkVHTUFQX01NSU8NCj4gICAJ
aGVscA0KPiAgIAkgIFRoaXMgZW5hYmxlcyBzdXBwb3J0IGZvciB0aGUgU1BJLU5BTkQgRmxhc2gg
Y29udHJvbGxlciBvbg0KPiAgIAkgIFJlYWx0ZWsgU29Dcy4NCj4NCj4gYmFzZS1jb21taXQ6IGZl
NmZmOGQ1ZDY3NWMwMTc5M2I5ZjA1MWQxNjA1NWRkNGFhNzUyNDQ=
