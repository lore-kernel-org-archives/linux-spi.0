Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911699;
	b=wKEWoezaUDXpf/Rpf4axsShVBwrw5/fnHLtMkYR7vpKmcfmskon1piK1dlQt4I5lM9OF
	 vbqSQ8srEDvOG59gPFRLKLHcxEGRVu3bCSuMI3yB2nOqHvETg7560+D8VzDgwJ2tvFFH+
	 01uYOy7bzRoMepeDcIQwmKHMDOm/day19v3hUWk4W3SE4yP7tyIn41v20F2/6uaybFkPw
	 uL/oRt3Shwiq98XroF/+BYz/2hJ5hd6s70hrU4vY0VdlA/a7xYd9miJ9o0mSWpwZPy8lX
	 cBQtVhWNEC9BFi/5GRkaO4Fifs081vXBbF1DXBh0R4akfm9vkrice02NrmXTmla2JzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8dhA7rAUtD8VoK21gcXi64mvc8IxaCj12NOhxbmWpi0=;
	b=AnoIWNK1qmcEAhGS85KsfYQSUdvF9x8qGY6uXJalwjN+txuh/JrtjjXML/3x6ZhsO82Y
	 xWQJRrsBTZk6s+jv3mL7OKODmrl1JxdL6sA9r3TMagguyTU/nOCBhBmMDNgeFfVocBF7K
	 bnE6V8TGTSs7qkmtMjEWaMUTV3DWpBCarfqG5c59inG/q8AbRPcnlAaYWjyJJgBTQQLu2
	 1imK6AhNoIMWrUH+7jH9vgsOkFxDF/IAGzl0gi3zBy7rN4M321J62pXJd12gLHTRDiwII
	 fvzFaY0q9O6tXhZovE5vyot5EvNrZAWF2MzhgvZ8lujtPwY4T1obBsae8mbiyY7BK+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="YN/YPLqF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011018.outbound.protection.outlook.com [40.93.194.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6AF606A31A;
	Thu, 10 Dec 2026 14:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA6AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YN/YPLqF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jUi3xWfDNNZWwBglZV+vrCmyicn9qQnwwFXCPVYTc1QNOfX+RlZ9EayKwkfLwInP42gU19b0vXy3rAKUECECW9dUdcSlzZYmPu8DWMx0Wn6ThJ/uuQanAWei2K/ziFfRQsWEYirhqJ4EqtN6wDplj/1J3cLVvMuMW3P1kutgO7oND3TLAsjGlvQVvwmRR2MjNylper4lqeQVAVwLQNPN2/cT1mtkNKHJPwnxR7Ub681vR4KaRc9b44cc+QKboBn9+P5ZjLHtEttgEKGekJvR0O44s3gtP0vrtF2i/dOXLIWD6YelonBOyi3ozpsOBXTSlogRRIHwzFpnkRGggzAs5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8dhA7rAUtD8VoK21gcXi64mvc8IxaCj12NOhxbmWpi0=;
 b=RDDmB0HN3pYANB0WZLCT4jHy59emobfwARBhnQkt92nq4ojoG7htvZDzMQZyD2+5TEJCq6+xCHmw90MDBHNXNgjNr0MRUSmOL4Hg62okCibQ6xLaUFEu18pfqv+5FTFmXTEEeqi0yDMT+fM1I3MSnmj+k9PmpCqZZacQjZtyF6jebbn46qt+5nipEe7HT8xhUiMBqae1UOlzLBp39IYSFBvXLACEPIRGZYYXpuv4lV22GC+r0NL+CGGuxg72qwRv4ZUiquBxgyIGHud+Pf5riEsWDYC6DIypwaJdhUili/UBxo4m8wASisJyLYntul2KIBrOWqnO5BuTCYvFvSzNBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8dhA7rAUtD8VoK21gcXi64mvc8IxaCj12NOhxbmWpi0=;
 b=YN/YPLqF/PM09sA1ww0dsXwvTlvrPAKbHpEspgk2Yw17Mr/Oh2A8dVMAi+rgjt33Ou153ZUk54qXplkVvCNm9qRbtctBwxWFhEiTC2xNTSyeRnOxmv+RqsEjbDh4XGMxFkXKqFXGp7wgHyfA8fh6d62N8iWTjTEma2hILr/iJmo=
Received: from BN9PR03CA0447.namprd03.prod.outlook.com (2603:10b6:408:113::32)
 by DS6PR12MB600424.namprd12.prod.outlook.com (2603:10b6:8:499::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 14:08:16 +0000
Received: from IA0PEPF0000003F.namprd04.prod.outlook.com
 (2603:10b6:408:113:cafe::8e) by BN9PR03CA0447.outlook.office365.com
 (2603:10b6:408:113::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 14:08:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 IA0PEPF0000003F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:08:15 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:08:07 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 08:08:04 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>
CC: <vaishnav.a@ti.com>, <linux-spi@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <git@amd.com>,
	<amitrkcian2002@gmail.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
Subject: [PATCH v5] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller
Date: Thu, 10 Dec 2026 19:38:02 +0530
Message-ID: <20261210140802.2406921-1-amit.kumar-mahapatra@amd.com>
X-Mailer: git-send-email 2.44.4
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003F:EE_|DS6PR12MB600424:EE_
X-MS-Office365-Filtering-Correlation-Id: 90495b0c-d6d0-4a41-5287-08df56c708bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|10067099003|261026140227099003|56012099006|261022105027099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261026121527099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Nh86aTa2RiEeVoHpu9xp2X0Rx89wvTW+LLjMoT6x5jqQ9S8pJDuyWr42BgkwBti5MtSb9wsEg5V6/jou9GcFkVLbHb6nmNuZ4dKIvCEm5PLqNMQGHVV+z1O4xv835jwgD8VlicWdMjxvddsPFLRDQ8B0L6U2vgsz34Cb52xcN6KREWenk7TM/M/WhsZwApv/PqRV261NAFWi4EVdlkMW+VHa8FnowiAGj7QKxf49zr/t1B38hh3ozWEU//6keuHRgV+neBG7Tgvhy+YuQYR/kdFAUgyyF02ySgvRSohwKDEw0+1QMKLXICyZ3+I/+F58ncYsRfJ863xrNhagf7QzKrQ4D/ovOyxgNdwuB6jCuoqjfaFLDm5nvnv9Wvfe6a1mDnOfhJNLWKCZU/DOjRsmCXBycD8HuMHt5zU8IB1+QMOeu0fq3coP3b69p0ekHoj1udn8wDnfqOYRY4CSiLYmaZiBgxnn+BFvH0/YY9uY8Pk0qwZ7mL9uMaYj3+uqF0EjXs0jyGOvskVDgJYpsKrSedJbBUPK1W7NRbgpcJy2dFIRzXKuDUwz7RG5BrAwDALX0EMt5bkq80bqx8E5mTXF845qIWjtYFrC04CvdM/v2bvJ2tDOlfI+78HyLrOb80bNQAr/af6kmO/90CUiR75oGCLao/bu9VzqPNCvu8qeu5L+H6wwsC5evtdNIu4XeNxbj+Zg50dH7GrWNbQ+Bln/0A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(10067099003)(261026140227099003)(56012099006)(261022105027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261026121527099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M24CYypfNLyuCwNvA5JIBPrBn61L5Fb6H+TvlPzJ8T7f+1fzC9InFCWlwVBmzibsRQObkQsYmv03YRBYs7ThOidwomXT6twyqFcHC1TZne6VCI3VfKQy/W7I7wRIgGBNarye/NU8XiYY5an7efQhiVF0vWcX0XmWuBI2aETMWCzpHjkG9yiAzh/eL0+5Qyv3dYwyWbH8JTN3G8kHn9DCbRBuMfwRgDml1q1ky5ireb6jNVutFou9+VK/yIvMaLeb4DsLDjLaLhCPr5X33nkfx+Vf5xa6HAxktZcN15TCoYdTcmYzdr9NIA3mhmt+yib/J33TaE1W1lJBUO34zuvTwIq0ZbcTe571xZ5ochX0xuKYlaUMPvkdWDiCE5mp2PN8hPZWu4O6L+gO6zx8FCID9r7cyUBm/WYreEOLiAWsfJDiOxNCA5jPcULZ59mLtBWJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:08:15.4790
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90495b0c-d6d0-4a41-5287-08df56c708bf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB600424

The Cadence Octal SPI (OSPI) controller on AMD Versal SoCs has a single
reset, but the binding requires at least two "resets" and "reset-names"
entries for every compatible, so a Versal DT that describes its reset
fails dtbs_check.

Lower the top-level minItems of "resets" and "reset-names" to 1 so that
the top level covers all variants, then constrain each variant in its own
if:then: block, listing the compatibles explicitly instead of using an
else branch: Versal takes at most one reset, named "qspi", and all other
controllers keep their existing limits.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
---
BRANCH: for-next

Changes in v5:
 - Replace the if:then:else blocks setting the resets constraints with
   separate if:then: blocks that list the compatibles explicitly.
 - Updated patch description.

Changes in v4:
 - Restore the top-level minItems of 1 for 'resets' and 'reset-names'
   and keep the minimum of two for non-Versal controllers.
 - List the Versal reset name as an item instead of an enum.
 - Updated patch description.

Changes in v3:
 - Updates to 'resets' and 'reset-names' removed for non-Versal platforms.
 - Updated patch description.
 - Added Mark's Acked-by tag.

Changes in v2:
 - Removed "resets" & "reset-names" from required properties.
 - To address review comments, removed "maxItems" from "reset-names".
---
 .../bindings/spi/cdns,qspi-nor.yaml           | 35 ++++++++++++++-----
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
index 891f578b5ac4..e30840c9a321 100644
--- a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
+++ b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
@@ -17,6 +17,14 @@ allOf:
           contains:
             const: xlnx,versal-ospi-1.0
     then:
+      properties:
+        resets:
+          maxItems: 1
+
+        reset-names:
+          items:
+            - const: qspi
+
       required:
         - power-domains
   - if:
@@ -28,21 +36,30 @@ allOf:
       properties:
         resets:
           minItems: 2
-          maxItems: 3
 
         reset-names:
           minItems: 2
-          maxItems: 3
-          items:
-            enum: [ qspi, qspi-ocp, rstc_ref ]
-
-    else:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amd,pensando-elba-qspi
+              - amd,versal2-ospi
+              - intel,lgm-qspi
+              - intel,socfpga-qspi
+              - mobileye,eyeq5-ospi
+              - renesas,rzn1-qspi
+              - ti,am654-ospi
+              - ti,k2g-qspi
+    then:
       properties:
         resets:
+          minItems: 2
           maxItems: 2
 
         reset-names:
-          minItems: 1
+          minItems: 2
           maxItems: 2
           items:
             enum: [ qspi, qspi-ocp ]
@@ -154,11 +171,11 @@ properties:
     maxItems: 1
 
   resets:
-    minItems: 2
+    minItems: 1
     maxItems: 3
 
   reset-names:
-    minItems: 2
+    minItems: 1
     maxItems: 3
     items:
       enum: [ qspi, qspi-ocp, rstc_ref ]
-- 
2.34.1

