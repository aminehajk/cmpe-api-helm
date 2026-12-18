{{- define "webfarm-cluster" -}}
    {{- $cluster := .Values.global.EI.cluster -}}
    {{- if eq $cluster.staging "SIT" -}}
        ni
    {{- else if eq $cluster.staging "DEV" -}}
        ni
    {{- else if eq $cluster.staging "UAT" -}}
        {{- if eq $cluster.datacenter "SXB" -}}
            db
        {{- else if eq $cluster.datacenter "DIJ" -}}
            db
        {{- else if eq $cluster.datacenter "LIL" -}}
            dl
        {{- end -}}
    {{- else if eq $cluster.staging "PRD" -}}
        {{- if eq $cluster.datacenter "SXB" -}}
            si
        {{- else if eq $cluster.datacenter "DIJ" -}}
            si
        {{- else if eq $cluster.datacenter "LIL" -}}
            ii
        {{- end -}}
    {{- end -}}
{{- end -}}

{{- define "region-stage" -}}
  {{ initials .Values.global.EI.cluster.datacenter | lower }}{{ .Values.global.EI.cluster.staging | lower }}
{{- end -}}

{{- define "site" -}}
    {{- if eq .Values.global.EI.cluster.staging "DEV" -}}
        ni
    {{- else if eq .Values.global.EI.cluster.staging "SIT" -}}
        ni
    {{- else if eq .Values.global.EI.cluster.staging "UAT" -}}
        {{- if eq .Values.global.EI.cluster.datacenter "SXB" -}}
            db
        {{- else if eq .Values.global.EI.cluster.datacenter "DIJ" -}}
            db
        {{- else if eq .Values.global.EI.cluster.datacenter "LIL" -}}
            dl
        {{- end -}}
    {{- else if eq .Values.global.EI.cluster.staging "PRD" -}}
        {{- if eq .Values.global.EI.cluster.datacenter "SXB" -}}
            si
        {{- else if eq .Values.global.EI.cluster.datacenter "DIJ" -}}
            si
        {{- else if eq .Values.global.EI.cluster.datacenter "LIL" -}}
            ii
        {{- end -}}
    {{- end -}}
{{- end -}}

{{- define "api-hostname" -}}
    {{- .Values.name -}}-{{- .Values.namespace -}}.{{- .Values.global.EI.cluster.apps.host -}}
{{- end -}}

{{- define "api-backend" -}}
    {{- .Values.name -}}-svc-api:{{- .Values.global.r_cmpe.cmpe.api.port -}}
{{- end -}}


# HELPERS FOR ASTRO ===========================================================
#str5-{{ template "site" . }}.cm-cic.fr
{{- define "astro-url" -}}
    str5-strkit-webapi-app-{{ template "site" . }}-r-str5.d-cba.apps.{{ template "region-stage" . }}-0it11c-000.cloud.cm-cic.fr
{{- end -}}


# HELPERS FOR RHSSO ===========================================================
{{- define "rhsso-url" -}}
    sso-ei-rhsso.apps.{{ template "region-stage" . }}-0it11c-000.cloud.cm-cic.fr
{{- end -}}

# HELPERS FOR RHBK ===========================================================
{{- define "rhbk-url" -}}
    rhbk.r-rsso.idp.{{ template "region-stage" . }}-0it11c-000.cloud.cm-cic.fr
{{- end -}}


# HELPERS FOR REPO ============================================================
{{- define "repo-url" -}}
  {{- if eq .Values.global.EI.cluster.staging "PRD" -}}
    repo-si-service-r-repo.apigw.{{ template "region-stage" . }}-0it11c-000.cloud.cm-cic.fr
  {{- else -}}  
    repo-si-service-r-repo.apigw.{{ template "region-stage" . }}-0it11c-000.cloud.cm-cic.fr
  {{- end -}}
{{- end -}}


# HELPERS FOR API FILES =======================================================
{{- define "api-config" -}}
  {{- tpl (.Files.Get "files/api/cmpe.yml") $ | fromYaml | toPrettyJson -}}
{{- end -}}

{{- define "terraform-config" -}}
  {{- tpl (.Files.Get "files/api/terraform.json") $ | fromYaml | toPrettyJson -}}
{{- end -}}

{{- define "api-env" -}}
  {{- tpl (.Files.Get "files/api/.env.yml") $ -}}
{{- end -}}


# HELPERS FOR DATABASE ========================================================
{{- define "database-name" -}}
  {{- if eq (include "region-stage" .) "dsit" -}}
    {{ .Values.global.r_cmpe.cmpe.database.name.dsit }}
  {{- else if eq (include "region-stage" .) "duat" -}}
    {{ .Values.global.r_cmpe.cmpe.database.name.duat }}
  {{- else if eq (include "region-stage" .) "sprd" -}}
    {{ .Values.global.r_cmpe.cmpe.database.name.sprd }}
  {{- else if eq (include "region-stage" .) "dprd" -}}
    {{ .Values.global.r_cmpe.cmpe.database.name.dprd }}
  {{- end -}}
{{- end -}}

{{- define "database-server-name" -}}
  {{- if eq (include "region-stage" .) "dsit" -}}
    {{ .Values.global.r_cmpe.cmpe.database.host.dsit }}
  {{- else if eq (include "region-stage" .) "duat" -}}
    {{ .Values.global.r_cmpe.cmpe.database.host.duat }}
  {{- else if eq (include "region-stage" .) "sprd" -}}
    {{ .Values.global.r_cmpe.cmpe.database.host.sprd }}
  {{- else if eq (include "region-stage" .) "dprd" -}}
    {{ .Values.global.r_cmpe.cmpe.database.host.dprd }}
  {{- end -}}
{{- end -}}

{{- define "database-server-port" -}}
  {{- if eq (include "region-stage" .) "dsit" -}}
    {{ .Values.global.r_cmpe.cmpe.database.port.dsit }}
  {{- else if eq (include "region-stage" .) "duat" -}}
    {{ .Values.global.r_cmpe.cmpe.database.port.duat }}
  {{- else if eq (include "region-stage" .) "sprd" -}}
    {{ .Values.global.r_cmpe.cmpe.database.port.sprd }}
  {{- else if eq (include "region-stage" .) "dprd" -}}
    {{ .Values.global.r_cmpe.cmpe.database.port.dprd }}
  {{- end -}}
{{- end -}}

{{- define "apply_migrations" -}}
  {{- if or (hasPrefix "s" (include "region-stage" .)) (hasPrefix "d" (include "region-stage" .)) -}}
    true
  {{- else -}}
    false
  {{- end -}}
{{- end -}}


# HELPERS FOR VAULT VALUES ====================================================
{{- define "vault-port" -}}
    {{- if eq .Values.global.EI.cluster.staging "DEV" -}}
        {{- .Values.global.r_cmpe.cmpe.vault.dev.port -}}
    {{- else -}}
        {{ include "case.service.get-port" (list . .Values.case_esa "vault") | quote }}
    {{- end -}}
{{- end -}}

{{- define "vault-auth" -}}
    kubernetes-{{- .Values.global.EI.cluster.host -}}
{{- end -}}

{{- define "vault.envvalues" -}}
  - name: VAULT_AUTH_METHOD
    value: "kubernetes-{{ .Values.global.EI.cluster.host }}"
  - name: VAULT_HOST
    {{- if eq .Values.global.EI.cluster.staging "DEV" }} 
    value: "{{- .Values.global.r_cmpe.cmpe.vault.dev.url -}}"
    {{- else -}}
    value: {{ include "case.service.get-hosts" (list . .Values.case_esa "vault") | quote }}
    {{- end }}
  - name: VAULT_PORT
    {{- if eq .Values.global.EI.cluster.staging "DEV" }} 
    value: "{{- .Values.global.r_cmpe.cmpe.vault.dev.port -}}"
    {{- else }}
    value: {{ include "case.service.get-port" (list . .Values.case_esa "vault") | quote }}
    {{- end }}
{{- end }}

{{- define "vault-url" -}}
    {{- if eq .Values.global.EI.cluster.staging "DEV" -}}
        {{- .Values.global.r_cmpe.cmpe.vault.dev.url -}}
    {{- else -}}
        {{ include "case.service.get-hosts" (list . .Values.case_esa "vault") }}
    {{- end -}}
{{- end -}}