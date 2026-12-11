Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993800;
	b=Hl2Awf4aJwxLym19iedk4EkIjzYqF9l5TAbYuy9iYxT0QHir3WQPNJlpzkIWoaJ1n8uj
	 AtRk0xqhxESq96WkZvH3vkkFt5vUCeBdjq7zoAloLtwWc9WQ60diyXVJSTOvzN1ZlBpp1
	 XdSPIsz18SEOTLFN2rGPx1bazitMypXLFxHAUTM7PXJfwQmFuGbbltDEuM34NUBDEXr5O
	 pMau8pt/QqcJ5vbgO/Q3QkRq+wMV0JWGL6fc2AOx5mo4qRIEDIRaN43dYMtNp5LHzT8Yb
	 nYli/BoiNYvaziJy28IuMckOWJ09ig22Dt+mZrpNLsEGGF4JnpslBF49bzsdRUoQTyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993800;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Organization:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-ZohoMailClient;
	bh=kRBEQyZy7toVQ8bo8rfbI3/RpWgTsKr8XaPbPrYi5Do=;
	b=vYA9facWBEsqPiRMQeuPEQjTTeDqTuFWOJXVMCJvX4owv8IIbV5wnLLGz1UQxxmZW7fL
	 ZAbMxgZ0V5RmHnAsvvPg/ZH6a00/GKVdPE3LSDGaxn9WjX3t5v2rjY+4xtnxeTtwJ6JrW
	 vfyDaU4fmoBy9b7G6JvdTdnurE6UJyhVYNqXOrisPpqUz53CcC1FluAIwwPwVy40DYkYa
	 qFvQK9w2IWwAVIhIFt7MrexjLqbiVp6XVMTWlWVng8iT2q+jybb/3DenrYmEres2knosX
	 JuAHeMgDcMzo4Ltu0/+fEYQLL8tQwtnLYuANNfL4Q0xfAsmwub6/EUHnH6F2vuJPMPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=gl9KkvDk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D724E606A6A9;
	Fri, 11 Dec 2026 12:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D724E606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=gl9KkvDk
ARC-Seal: i=1; a=rsa-sha256; t=1796993779; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jNVP7pKZL/yYf7h6LmMcthR409I/iw7DKR7R/tuWAt9ihGZAQ8xwS7P10F4giz3PzB2CE9NW0gsLf0DUTlCU/aD65ztcuslwzxkVCm+mvIk5P+YCrHOFFNzr9Pl8w+2NOJdsB7EqfgmvPjpYnFMeUXV1vcmsHUkBP2BEqjik4Vk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796993779; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=kRBEQyZy7toVQ8bo8rfbI3/RpWgTsKr8XaPbPrYi5Do=; 
	b=WOeKNtYBaaeb9XSKC1whmfy1/PiHPTEIH2BEZCKM1DdrTjywU1WtvorV0+pEeEPtcdQeCnXUE4krQ7H0ReVnhaa9k95LxtNynoLeDyKVsf2GXn03zjI6CA9ENkEGl6zS3pVvPwFhPDC2xjSxluYl6AXmNHtSseL1C+5A6eF5G8g=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=louisalexis.eyraud@collabora.com;
	dmarc=pass header.from=<louisalexis.eyraud@collabora.com>
DKIM-Signature: a=rsa-sha256; b=gl9KkvDkbL1k+iaW9Unun0UEFP9y6/9Jkv01FOqzjTA0aP6TJrvaH9BIdoQvQMbqOxQIzLeMoc3OhNizb25XkTeNxnw8Cl5E0rqj2Hgn7KqgbRvNkNdsez0cW8D/kcgQXqJtif6pRpCJ+dV9lDmBufJspnJQuj9KAiseP5BPnt0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=kRBEQyZy7toVQ8bo8rfbI3/RpWgTsKr8XaPbPrYi5Do=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796993778304728.1171071645856;
	Fri, 11 Dec 2026 04:56:18 -0800 (PST)
Message-ID: <8575a24ab8b06dcbea69d0920c476eb28b0b4898.camel@collabora.com>
Subject: Re: [PATCH 0/6]  arm64: dts: mediatek: Add MT8189 Skywalker based
 Tarkin Chromebook
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
To: Aryan Sinha <sinha.aryan03@gmail.com>, AngeloGioacchino Del Regno	
 <angelogioacchino.delregno@collabora.com>, Matthias Brugger	
 <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Mark
 Brown	 <broonie@kernel.org>, Tzung-Bi Shih <tzungbi@kernel.org>, Benson
 Leung	 <bleung@chromium.org>
Cc: Leilk Liu <leilk.liu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, devicetree@vger.kernel.org,
 linux-spi@vger.kernel.org, 	linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, 	chrome-platform@lists.linux.dev,
 linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 13:56:12 +0100
In-Reply-To: <20261128141443.13065-1-sinha.aryan03@gmail.com>
References: <20261128141443.13065-1-sinha.aryan03@gmail.com>
Organization: Collabora Ltd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ZohoMailClient: External

Hi Aryan,

On Sat, 2026-11-28 at 19:44 +0530, Aryan Sinha wrote:
> This series adds initial support for Tarkin, an ASUS Chromebook
> (CM1405,
> CM1406) on Google's MT8189 (Kompanio 540) Skywalker platform.
>=20
First, thanks for sending this series and the MT8189 SPI dt-bindings
too. It is very nice to see other submissions to enable MT8189-based
boards, especially Chromebooks.

> It builds on the MT8189 base support from the Genio 520/720-EVK
> series
> and adds:
> =C2=A0- an MT8189 compatible to the MediaTek SPI binding (same IPM design
> as
> =C2=A0=C2=A0 MT6991) and the six SPI controllers in mt8189.dtsi, needed f=
or the
> =C2=A0=C2=A0 EC on SPI0
> =C2=A0- a label for the MT8189 watchdog, so Chromebooks can disable its
> =C2=A0=C2=A0 external reset like Geralt and Cherry do
> =C2=A0- the Tarkin board compatible
> =C2=A0- the Skywalker platform dtsi and the Tarkin board dts
> =C2=A0- Tarkin in the ChromeOS hardware prober, for its second source
> =C2=A0=C2=A0 trackpad
Before you've sent your series, I was already preparing an new revision
of mine to update all the dependencies, that were picked since last
revision, and add the SPI and USB support as well for my boards.

But since you've sent yours first, I took into account in v4 [1], that
I've sent finally today, some of your mt8189.dtsi changes, so it would
also simplify your series on top on my series and only have to deal
with adding your board devicetree.
I did not have too much to adapt to match the SPI changes I was
preparing and adding the watchdog label makes indeed sense for
Chromebooks cases.

[1]
https://lore.kernel.org/linux-mediatek/20261211-add-mediatek-genio-520-720-=
evk-v4-0-4f5a980f5f61@collabora.com/

>=20
> - Tested on an ASUS Chromebook CM1405
>=20
> Not included yet, since the SoC side is not upstream: display, GPU,
> audio, USB, UFS and PCIe.
Out of curiosity, what is missing for PCIe so you've could not enabled
it on your board?

I was able to enable the M.2 WIFI/BT module on the Genio 720/520
boards, so I wonder what could be missing from upstream in your case.

Enabling USB should be also possible now too with the patches for v4
and the MT8189 USB support series ([2]).

[2]
https://lore.kernel.org/linux-mediatek/20261210-mt8189-add-usb-support-v3-0=
-c013073fe561@collabora.com/

Best regards,
Louis-Alexis

> The Skywalker and Tarkin device trees are based on the ChromeOS
> kernel's
> mt8189-skywalker.dtsi and mt8189-skywalker-tarkin.dts.
>=20
> This series depends on the Genio 520/720-EVK series [1], which adds
> mt8189.dtsi, and on what that series depends on:
>=20
> =C2=A0- MT8189 system and base clock controllers v6 [2], applied to
> =C2=A0=C2=A0 v7.4-next/clk
> =C2=A0- net/stmmac: Add Mediatek MT8189 support, v5 applied to net-next
> =C2=A0- the MT8189 pinmux header [3] and timer binding [4], still pending
>=20
> [1]
> https://lore.kernel.org/linux-mediatek/20260924-add-mediatek-genio-520-72=
0-evk-v3-0-2ec5c80677d4@collabora.com/
> [2]
> https://lore.kernel.org/linux-mediatek/20260904-mt8189-clocks-system-base=
-v6-0-5df247f56938@collabora.com/
> [3]
> https://lore.kernel.org/linux-mediatek/20251205064357.13591-1-ot_cathy.xu=
@mediatek.com/
> [4]
> https://lore.kernel.org/linux-mediatek/20250825033136.7705-1-zhanzhan.ge@=
mediatek.com/
>=20
> Aryan Sinha (6):
> =C2=A0 dt-bindings: spi: mediatek,spi-mt65xx: Add MT8189
> =C2=A0 arm64: dts: mediatek: mt8189: Add SPI controllers
> =C2=A0 arm64: dts: mediatek: mt8189: Add watchdog label
> =C2=A0 dt-bindings: arm: mediatek: Add Google Tarkin
> =C2=A0 arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
> =C2=A0 platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
>=20
> =C2=A0.../devicetree/bindings/arm/mediatek.yaml=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 4 +
> =C2=A0.../bindings/spi/mediatek,spi-mt65xx.yaml=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 1 +
> =C2=A0arch/arm64/boot/dts/mediatek/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0.../dts/mediatek/mt8189-skywalker-tarkin.dts=C2=A0 |=C2=A0 62 +++
> =C2=A0.../boot/dts/mediatek/mt8189-skywalker.dtsi=C2=A0=C2=A0 | 453
> ++++++++++++++++++
> =C2=A0arch/arm64/boot/dts/mediatek/mt8189.dtsi=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 86 +++-
> =C2=A0.../platform/chrome/chromeos_of_hw_prober.c=C2=A0=C2=A0 |=C2=A0=C2=
=A0 4 +
> =C2=A07 files changed, 610 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-
> tarkin.dts
> =C2=A0create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-
> skywalker.dtsi
>=20
>=20
> base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
> prerequisite-patch-id: 7aeee7d452186b3bc1c11722b7ddb7dfbae7d396
> prerequisite-patch-id: 7f2d960cde2f0e0a307721150e83b7b05b9a60d7
> prerequisite-patch-id: f383e7157010179243963badff8c663d0ca21592
> prerequisite-patch-id: 742dfe3c56d88bad5dbdae49b34ecf8639db1bdb
> prerequisite-patch-id: 9c9c64b8b3879f230ba18a0d11cbeb584ce2977c
> prerequisite-patch-id: 7b1af194800ee6075aeb7933e2b55ac57e1dc5e2
> prerequisite-patch-id: 8c8e59354c22f2fa141599efaddc1d28da97c910
> prerequisite-patch-id: 560ea66d94464ee05a72499d1bd8adb3830fe9d0
> prerequisite-patch-id: def65116008ad75bae741bacc67552227446449d
> prerequisite-patch-id: 226e61bec983c3cdd39a64d0b5aa64994c6873c4
> prerequisite-patch-id: 988df54e8bb41d0cc56104398da9c8f669eef878
> prerequisite-patch-id: 9a3f954e6efaed40f57a23e721505f5e2abf538e
> prerequisite-patch-id: ac2ae94b727d7e4f2576601e09ed481248e6c099
> prerequisite-patch-id: 5cf430a386ebd823b14ad79aa05e8b723510f2e8
> prerequisite-patch-id: 49a0b4ca405cfbc9854dea09df664f60c7467fb9
> prerequisite-patch-id: 998d0587e6bb0ee244afeb5344cd3e9438d933ca
> prerequisite-patch-id: c23a23ce86063191e84218c496151104c270bead
> prerequisite-patch-id: 9c596a2b6b48b1c646e2aa6fdb12c2fc853f44f2
> prerequisite-patch-id: f0978bcc3be8c1986a00e41aab540c911508ae07
> prerequisite-patch-id: 8ce69ea826d8ebdb9103dab20941b018a10ef230
> prerequisite-patch-id: 7f544c1d5400bb2f6e964f53eeaacb52878bfce9
> prerequisite-patch-id: e2027aa2ac9d98bc9bc577dc0ef5bcb664380c51
> prerequisite-patch-id: 29b5901b08e6c967da57d83d90fdcac50657e4ad
> prerequisite-patch-id: 4442d5bd4b04a393301f974a3aaeabef7a693aac
> prerequisite-patch-id: c6be163e56e8187c47e4ee6adbab4c7877b5b5e9
> prerequisite-patch-id: 12f43414850b4a72ba37967ff7f765e426abd9e5
> prerequisite-patch-id: 9b00d856ced9bea88911a5af4d5e5dd003e66b15
> prerequisite-patch-id: 967e506aa16b20c211cb74080f83e38a7dffecd1
> prerequisite-patch-id: 2943831ea7bc0c4075580adf69e033f9057f4b19
> prerequisite-patch-id: cedfd27a6d86ef771ea29570d7aeaa1de6700d76
> prerequisite-patch-id: d71281b728b70a0c3e6628fcf667df5fce81f2de
> prerequisite-patch-id: f08f0f9abf6ddb4856e6f83f09afbd9a6bd58c69
> prerequisite-patch-id: 547ff4e2a908f87e94fff37f8e0a5cd7b6a06deb
> prerequisite-patch-id: 3b288113483ca2c4181fcc1141f03c4dfc05c43e
> prerequisite-patch-id: a7497035d432d4454a9e9ddf09b4dbef89a060ed
> prerequisite-patch-id: 26b2574fc9d0ead6e8ab193fca387cf6e816dce4
> prerequisite-patch-id: 29c372cf76fc379b8fbc48a1418ab7be81fc9a72
> prerequisite-patch-id: cbb095d95655a5f03ec66e163313544cb6f684ef
> prerequisite-patch-id: 85b0f64a1f172ffb61a5c2f1f312c6e1b9413162
> prerequisite-patch-id: e72c5ab13c8fd89d6ccb022ce6c8d6ebc9400a3b
