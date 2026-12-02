Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191672;
	b=PBEQ3dUB6F3vNfBsH6xhCgHbZVRX7tSxhjcYq+ah+00OaycUocPzX5y8xRdNUrK/SwTB
	 NNNKc7lRMki4O9hy87+V8sA3hbAXQo4G9fVtciJDjHYPzb9YXlmobNNum7a5HTP0awipy
	 n2P1Azq7HMTZjlLp06h07Cnt3nThM9bLc/JrIeBgu2b4nlVbPWs1QKVKDx20/oglOkY9G
	 /+dkdmS8MZAkKyg1TFfnz/Z54rqrSgZpKlXU786V067faqcbRe/G6jY6cVVsp1TpoQiGo
	 kHILieyoVQvNaMGVm8zFXIZn2aXupYfanFRcpqVZDl4M7sPo49EljE6FsYfzboRZgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WjEYAt++K7JA8tovT52iSx+smDU4b5SvwDu5h9g3WWw=;
	b=OuS1ruuTpvuFzafmvKtRtvzZgzF4KsM2ZCPeEULvc5qY9N9CJyidwLuv2LZOh/rRqhSP
	 r0K3hhQVnCoa6refDzQxgXjxmy+8oolTz2g1waMnGJuei5RG7fli9AfXh5HFHcW3WcGOj
	 qnirESYou5uiM+Tby4005JmWVISe6fXBx1ulYhL2FzrHr0B5CrFh2Q0z9QEu4x7DoaPl4
	 iqgtZfEaH0fnA1SvZJyT9VEEwRlBABGjZb0qjMfD2gG7fXCrXJrGCJ8psiCPsz+58EPP6
	 NeRiCQ/SCm026kUP5dC0Q/L2F+1k/9RSQ16ZbXZvb4mBv9VMR7fUnX1QYSssV9Wpl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsqPG3BL;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698A0606A322
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsqPG3BL
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7310462c88.1
        for <linux-spi@vger.kernel.org>; Tue, 01 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191671; x=1796796471; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WjEYAt++K7JA8tovT52iSx+smDU4b5SvwDu5h9g3WWw=;
        b=bsqPG3BL0Cb/FxPFmNfT6UerkhPn1TERrTOROjjGW8YJ/CBDAm14Ys+RPTkVZpMMCT
         /UnQ8tvk4UHU+v/vwIbDrd4RKCxX04ICrOfETvSOpQ9PNGHn2JUSfdTB/XUq/GsGC2Pl
         KkO2uAw9EAMALBj/2E4+3AyE7RhAZe4CYIR34x1+Y1ksi3rTJj3kpaDwp9aHbPorSbCE
         5RPXEO6rxftF27g4Ld68vbzy1lqQ7HCip5RsHVbypkpnPXuALnZBWBeUDoC9AAuR4ZxZ
         +LdEO0DYVfh90l9k7JFN2SDsFrZoD5+GmS9w0agmreVKJols8TokQEh5LsQpX65/DGap
         3DJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191671; x=1796796471;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WjEYAt++K7JA8tovT52iSx+smDU4b5SvwDu5h9g3WWw=;
        b=n9x5aBdD5feeqkq010kG9mnQsY9W72CW6N8MfP6d83OH40JSFaw6Cd/7j1NdHYqiYj
         d3SzjSGy2c44dJipEWSmOTFSXO2PRBEE3LOQROb0j/pRtt0n5DEFExbjjXpMek9rdyyY
         ZSUf1lN3GbFq1HLzEnhpTOEq2dPZqzAqmoMf/Hf9uHYsuMITlQPyoVncW43jqqJHBVn/
         ajUi3ZaiFrS227V3rsUljmAElqUdRpEqa5gU8bJhpr+rI4Psa0AHyMXUxtlnwqxijo5X
         lzSlJ3FMC+y/YJMCQpLSyR07tK78o4fqAv2EovGyHp0NcWB85lZa4eFro9hSW4Agm9x+
         Bupw==
X-Gm-Message-State: APuU4Z9OVe+BYuIsB0RfWr2Ux65Dv3L0S/kcoPnCYLzsjc+0rgXtEsz5
	W2mvH6IGu8KTlKY7pJfETg6r1q96OfYmys0sPvV450OITpkXTCp8mzHR
X-Gm-Gg: AZFdTZdlOLc0CtcJqm5oxX1ck8MjMAB8EUnkNI1bgpop3pcnob9/aIgHFQRca0N6YR9
	3fWcTZwJIyiFgA/quebXEAG4mSmTgYKx9Yva0Wh5leNEI9HiVX8t/N3ZsmHS9J24zsTcdQakw8q
	T04Bt+FRt2XI7R8rGdbg7i7lY0VovjyR1br+P3pgtIB9p+EzojifoW8MptElELd0YtYd+ig2ZMB
	Chf5j6M4G+QqGxKNr9KEMAK1SXbbTHd0kG6DVcQxWxkDXirL6X5/c2eQIsy+JLz3A46tmQ7/6JS
	S+Le8I4Ew2+dvHymABgzYcJde3LmriobSaQ12kuaTNa5oklb6phDl+hRaXwQ+N5M33Dw0j960vM
	G+Emb1r2xqBNSmZiUYcUNVBgypNvOQmnSvA4unzboeb7dgjQDfkU7lqqKmN4aymUQzoGYKJMvR/
	VJSuYPnIXLpn/IM6ppDIbx35HcSE+Tc5taG4lzgSDwd2djtR2DSRo5fuLIPTgbp1Rjg1FNzOMZ/
	7inRTFfi1kE1CyJl5k05PkPiVV1V9j+lYAPvwI+FRZ7VYBBvOI4cy/aZ66vg90qv19eqgsR0dAc
	8usHE/ydruX0qo1yvMO6xqtHLJwe48e1qP/2fzFoUGarfs+Ar9z7pdu+GfiqtqelQ7LZGS95wKv
	xrB8FYuoGkvlmKDW8
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr30745144eec.11.1796191671430;
        Tue, 01 Dec 2026 22:07:51 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm120890317eec.6.2026.12.01.22.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:07:50 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Tue, 01 Dec 2026 22:07:33 -0800
Subject: [PATCH] spi: Only use software node name when explicitly provided
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-spi-swnode-name-v1-1-7eafe51b0d0a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKS1D2sC/yXMywqDMBBG4VeRWXcgiVRLX0W6iPFvO4VGyXgD8
 d1N7fJbnLORIgmU7sVGCbOo9DHDXgoKbx9fYOmyyRlXWWcs6yCsS+w7cPRfcFXe0JprbWoEytW
 Q8JT1PDaPv3VqPwjjb0P7fgACV0i5cwAAAA==
X-Change-ID: 20261201-spi-swnode-name-638eb05707ec
To: Mark Brown <broonie@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Commit ed8921188f35 ("spi: Update swnode based SPI devices to use the
fwnode name") changed SPI device naming so that devices backed by a
software node are always named after the firmware node.

However, when a software node does not specify a name, the core assigns
an auto-generated "node<N>" kobject name. Using that name produces
unpredictable "spi-node<N>" device names instead of the standard
"<bus>.<cs>" format that board code, regulator supply lookups, and ASoC
DAI links expect.

Check that the software node has an explicit name before using it to
name the SPI device, falling back to the standard controller and chip
select naming otherwise.

Fixes: ed8921188f35 ("spi: Update swnode based SPI devices to use the fwnode name")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
This fix is motivated by converting the SPI board info entries
(wm0010, wm5102, wm5110) in arch/arm/mach-s3c/mach-crag6410-module.c
to unnamed static software nodes. With unnamed software nodes,
spi_dev_set_name() currently assigns unpredictable "spi-node<N>" device
names, which breaks regulator supply matching in
arch/arm/mach-s3c/mach-crag6410.c and ASoC DAI link matching in
sound/soc/samsung/bells.c and sound/soc/samsung/speyside.c (which
expect "spi0.0" and "spi0.1").

Existing in-tree SPI software node users (board-nokia770.c, db1000.c,
lenovo.c, and spi-cs42l43.c) all specify explicit software node names
and continue to receive identical "spi-<name>" device names.
---
 drivers/spi/spi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 0569f30785e9..d329103108d4 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -782,13 +782,15 @@ static void spi_dev_set_name(struct spi_device *spi)
 {
 	struct device *dev = &spi->dev;
 	struct fwnode_handle *fwnode = dev_fwnode(dev);
+	const struct software_node *swnode;
 
 	if (is_acpi_device_node(fwnode)) {
 		dev_set_name(dev, "spi-%s", acpi_dev_name(to_acpi_device_node(fwnode)));
 		return;
 	}
 
-	if (is_software_node(fwnode)) {
+	swnode = to_software_node(fwnode);
+	if (swnode && swnode->name) {
 		dev_set_name(dev, "spi-%pfwP", fwnode);
 		return;
 	}

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-spi-swnode-name-638eb05707ec

Thanks.

-- 
Dmitry

