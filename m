Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358225;
	b=AOJ3BQVgn8WysZiiCYMJvIHenOMOoAScKe9Li84LtK9fwvHHWo10sXbWeRo+wRtWKVLd
	 vXC3yXxIwLJFCk+Hz1rzXp5Ny/AJi24odU0klmn0MoiVIg6u4QSIMkT+t80B20LHRNan4
	 VBoTflRoxQo18TAlyh8leSAIoXhw88D8KJXkolEYgIyVa1SPY51omWHopOU37QLPXl/Je
	 5SjxflOVgfYv2LowsReFW/H64q5FZ0vh2Gf0LChPDcHAvbIPA4u69pc7eKHXt/LnPYOuk
	 Q4oSXVuhytfBEUGcb1UzYVY4E+hy1ZRPLJnQmRidgUnFr1kubkaT90Dw8+qqTRgOGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358225;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Subject:Date:Message-Id:
	 X-Mailer:References:Received:To:Mime-Version:In-Reply-To:
	 X-Lms-Return-Path:Content-Type:Cc:From:Content-Transfer-Encoding;
	bh=IcBG7sVgix9Aew2bFhL+3y/psEMeasUxyjyNUDAijck=;
	b=sqG6f8mh9INmCYLj/cVWYIHH0ODRXQybaHt1PlIW9r2pfv6ItFt8bqpECTBITKqqWZmC
	 8GApWuEYlR9QmznM+ogUZBBD7Lv3eaDnx2Rr3lFKYseLL2+IS2GGq6oJ3rui1HSxxZBmw
	 qdxd3mQsO2j9/4q30+JEpGfUa4zy7JR7O1Z5UYT1oAkcFE6BUSdv2Pcme0aNYJdJwRGGU
	 xRihDO/0kN1nACM3F3FOwwX4lZje723+7KZzUOP1O0WY3gilAMuSVUnFVI5IXy4Ywdeos
	 7wvhbMM2QZzTAXppV0wGjM1lnUY4a5jSv/oIn2FZm0VU5L8r893JIbVNzsf6M3N03Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=kj6wHnL2;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CE1606A322
	for <linux-spi@vger.kernel.org>; Fri,  4 Dec 2026 04:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=kj6wHnL2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358218;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=IcBG7sVgix9Aew2bFhL+3y/psEMeasUxyjyNUDAijck=;
 b=kj6wHnL2IpUxzYfryly+audnnbl0KujIvChyFC7LkL21ycUHrxVauQMMTDELu6i7E78p5J
 fMmrGiNFPxXrlCio557uPfx43Ey9eyuosa1V3SfLE78aUQpl/sT2z2rGWK0nUZ6DtwfAvy
 W3eagwgCLBAVe6Q5R4lQtBMib2eRcBHrGTz0RUr9MebGdMGi9KpGCxswuScIw6kEMQaCTi
 TACDrNxMla4OOwjSWIuWUwGR98IhaWBqZueMvvN3au7qtFVDJjADi3GMZtOn/lx0Ugi9ff
 ew/Ryln0zmoizVc7xjnikrgb9w/dx4/M4LEUCe6hjmrXKioHi9sivPOpiziH9g==
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
Subject: Re: [PATCH 1/9] dt-bindings: bus: Add SpacemiT K3 eSPI controller
Date: Fri,  4 Dec 2026 12:23:28 +0800
Message-Id: <20261204042328.2985592-1-yang.wang@deepcomputing.io>
X-Mailer: git-send-email 2.43.0
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>  <20261118085742.1817536-2-yang.wang@deepcomputing.io>  <20261118-backdrop-scrap-1bee34e06336@spud> <av4iWQb33bya48G1@aurel32.net>  <20261119090553.1886090-1-yang.wang@deepcomputing.io>  <20261119-defy-stumbling-72b230220a49@spud>  <20261119-celibacy-parole-87117f5578a9@spud>
Received: from ubuntu.. ([218.17.141.187]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:23:35 +0800
To: "Conor Dooley" <conor@kernel.org>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261119-celibacy-parole-87117f5578a9@spud>
X-Lms-Return-Path: <lba+26b124048+f321d9+vger.kernel.org+yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
Cc: "Aurelien Jarno" <aurelien@aurel32.net>, "Yixun Lan" <dlan@kernel.org>, 
	"Benson Leung" <bleung@chromium.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Tzung-Bi Shih" <tzungbi@kernel.org>, 
	"Guenter Roeck" <groeck@chromium.org>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, 
	"Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Sandie Cao" <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>, 
	<chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>, 
	<linux-spi@vger.kernel.org>, <broonie@kernel.org>, 
	<yh_chung@aspeedtech.co>
From: "Wang Yang" <yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit

Hi Conor and Aur=C3=A9lien,



Thank you for clarifying the terminology and for pointing me to the

Aspeed series. I reviewed it alongside the AMD host RFC. The Aspeed

work covers the BMC side. On K3 the host needs a CPU-mapped Peripheral

Channel window for EC commands and a way to recover the link. The v2

binding names the Intel eSPI protocol explicitly. I'd welcome your

thoughts on which host-side pieces could be shared.



I have posted v2 and would appreciate your review.



https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.=

io/



Best regards,

Wang Yang
