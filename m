Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843575;
	b=oHz2G1vDvZuYIxuUvQWEIMv36d7IakuxChbrcPgLDNJmrT+BdwPDLb+eEXc2VaLa62DX
	 qPqXM32LQix1aIOUOLwvvoQ35MbyfPUqs8vFfwXEJIooRL5PROTIzclv2c/0l3w6l6MwS
	 wa849j6hOXV95mryugRXejmSXj1iYLnQJUUy5U7KOb0ih+6P/jZ+0eOEYufy/EM91vwr5
	 6EQm+eTGLbd7LjHZCWZN5vhTYQshoSjuUhJepeaVQ95lho6qoj0Op4eSRPINHGMjqdUXQ
	 fAmTYJh60u7RtbZHxnyuJ+aDewPcreiwpXZ3jWHc7PdS7wADdKsy50M6p9nBj29nBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
	b=Pdda0lA030pqnns8ZDVFcDyrzalYcHTp+46o4B9vlOOxaMNb7ct6IDC0zbkwO71b4689
	 UBKxf6knn3BnnUL+9ML8CfumpwRmGVRtvwqAvtshMdp0T1Oc7ujh0jhQYxiX/vHIpCk+k
	 lhZEwHnkHdt7dP7BvLVvTEqj4IUpVfafGf80+hzzm/AQohY8zVdHQwdgAKSFN0AS8mab+
	 0GhDEt4ShkdPSMQDVW8pjHlEqyUap4fTW7q6aSSrDQYxte0cw+mbS1du/fL7gdivPCrgw
	 tfRUMzwXP7j68NRf2W7vv/e83VvBrrVsS8hMBOybE8vOxskNuvD5FWL7cOlIY809wEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyPpBSC7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7mLZET1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5116A606A31D
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 19:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5116A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyPpBSC7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7mLZET1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FskGx3042628
	for <linux-spi@vger.kernel.org>; Wed, 9 Dec 2026 19:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9CO
	L+vTJqvw=; b=FyPpBSC75zUseVsWJhPYZFOp+3s7vFekRVtMF4vVhp2AHG1nLCK
	CcLBE2WTzbkrmattIxNNEAUdxLfIFjoAhpkaxurwN7zgeB74OTfP7JyzucBHaGCZ
	xc72aIhR+ZqikeOBkFlJeoyf7t/M2XgjJzKVKnjaBFZXArZdq0bxQFHXhwpl3kll
	wYB4czw/IR2E3oWq0PrmRThvWIDkpT6SI6zSRjwHihqZGrmU3rwfgPOk6mtkCDUz
	mUkj8jQTDQbvU+RSuU1He/g2TE6bEzCklUBNHxd/TDbJb/4bmbR8KN5lruI55FsX
	kWBhKXbOqAUYRjw0QYh4aX9LOVGfy+k39Mg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk46a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 19:12:54 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso898239b3a.1
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 11:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843574; x=1797448374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
        b=i7mLZET1jzu2dQpjm6m+8+ty+44C+wpcR2vl+ILRJpaKkdadIldtDi3bxGpIzoz5UR
         lmUV4rhaMg8HiEbYPVvnK6AeeSOgM78zzBBVSlp0lkrf6Ma52lyoIh4hxcBQ6Xd4hb/S
         RKyN/paJj+1l5Edz3XpIw90lsqkx0HvmTvHIfvO90s5ADhMQH/AfYk/WejBoFRt2kvL3
         drAKeiO3GjNR0U1J32EXst9oTJRpKpfIgqSdZ0uJ9I2ZRbyRiM/6iXkJlkQSdTmRnODi
         Xjg8ASuvqWgkrDYgoKqaOIlcUiwZ//0mYSa8m27b6ctF3H9LaOCvpZmIzNX/rNmIpeDQ
         Mm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843574; x=1797448374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTrCKp408AeO874uK0cg1ZG1viWl+pGY9COL+vTJqvw=;
        b=sFYEJEufWeO5oOzl2Yg5OLuhszsVL5FReV1H8YiI8rqVWmkmNRbvj0dhbw6r2SF5uR
         hqdMcGUAvHSD2Q/8hwhw3bXKL4fhjxY9lFRQNn+GMuSF1tsKDjKiCXnHAMiwtQXbWm4I
         eXA80DlBUilxqzDnXPcx4rrFMvMuhcozQp/xbUmdUxcrDQMDPyw6463SnW3zGvInNtOz
         c9uUvk45CBpRuWO5OVijIXwvsPlR6Xb16+mLreZbG+fDaAZR9qzQ9DxiUgMWOwmvs9J6
         pM1ptErk5Dum8pE5M60mcqNsHlT0OtGMRxPIvunL7fh15uDN9OshoA6o5zRM8XA9vJhp
         HdlA==
X-Forwarded-Encrypted: i=1; AL+hErE333mANb2078e1rmkHDFkQEMlsn9cXA7v68mtMo3yLySe7iicCGPi8tvX0FzmFC0v+vTkooziwiAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxA28H4eQZbo3tccil+WhiFqeAFMn4t6dReso1MDCJYsu15aa7
	/KwdzBPbQ+TrwjrplFCLzkjgflCOC2E1fn0WRB5oZTZuBYqfWtXRlY6xi3+FDMhaTRFwFaFIUAt
	PolOXjwfloiYI3wJABf0f2w5bOpNw/cZIsz8VHuh/G0d70zsoT69ruKRsC9tPoLw=
X-Gm-Gg: AZFdTZdhvjfb6VcoTj1jqslscq+jAUsxB9pq4wEWw0hf68OIp5tmghoORG72zx48ViW
	vvXqxzTV9fNNtyOddxP4MIjBQjRPTGNsst6p9rRoW4XMn7N/9geEr4oedua4qkgcZzwhTmFpXkU
	icQxmQRY6ZTPVxAUuJGH1mJ5KSNpBphLDU3+yzbjAUcfcJKMY07QPqTxyT1heHlJq7d2a/MpRq2
	Zcinwnz7Vk2HkImwW2iGi99rGa/17N/8jI59Lsw8KjreYmH/xqH4C1aKFhBDUPWDybM3vVYUIwj
	7xGvs4s6K0DT5Z3Uj5JVmVGVcKxrAs8eLIlRUd+I+xXylY2DbMYoI8By8Bc7Hvem0FkzCTq3MXX
	2Knb+Qf8OTNDx4koD+QgokDvMqyC1v/qapauARgKRIxn3NixZvvCqgNlEXyT0bhTsvr1+S2qIOu
	kOVfsXkT0fx/5MTeczwX3C4hWwF4Trv98eLK0yGVR1fFbR2jtNppmbRj9L
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr4526622b3a.51.1796843573690;
        Wed, 09 Dec 2026 11:12:53 -0800 (PST)
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr4526602b3a.51.1796843573244;
        Wed, 09 Dec 2026 11:12:53 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbe8aebfsm2320081b3a.32.2026.12.09.11.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:12:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P
Date: Thu, 10 Dec 2026 00:42:48 +0530
Message-ID: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: cDDO0RUob1H0-ERgCU7PS3qN4_QhNhDm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX5pyJnI/TfJw2
 zWvph8ZaJMiCsyILPLRJkc0+jpuan2VK1i7/HMkx9A8K09nPcTPg0NfuwGzo6PEpOctu67xHFx+
 vzXUwQCwUCal160/K2n1iYmaPQOEv5ZDoyKGqCK+d/eWPvHanmvu5beMxX/jfy+QAeeTqqwrZgc
 jT4NqHSxXoRuvQLQWSCDP9+lfoQl/OXYJZ/cIJFUmAjrD87b+WP7mhzGDZb90OQ3k3Ebn8q6eor
 xypLp9wyW8NfYJfbQMK0A1O8V9K09C4/89Ey/6wpDdePZx08K7hK9/K5CgfXMKSsn5gHtyGsspz
 PbrNNb77Nb7+oUWtSmuiAxyPHQWePfIq/oNqyst5a8V30tWBbb0RKsZ+DYDgREtEIGbbL6iPW5n
 P9WtrOkeL8Enn3qR/CHH6wsWghBy4TrxYOTj8/RSA5m1pa3U7kOWVRsb2h9HHw6OhULwx1LaN/n
 P+CaRvXYN/rqednXelQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19a836 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: cDDO0RUob1H0-ERgCU7PS3qN4_QhNhDm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX2mhTB1ZarhFZ
 FS+irc1p/oTIfiX1ex365PruWljcVfqteBEg8eUHurgOSDk2fEKCzFjnVDclA6lZFE3T/MNleL4
 zB79TKE1HHcBteVbSdIzDGBl97K7i/w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090072

Document the QUP GENI SPI controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Use the spi: dt-bindings: subject prefix (Mark)
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 33eddb395a0a..af9ac24debe4 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
+          - enum:
+              - qcom,sa8787p-geni-spi
+              - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

