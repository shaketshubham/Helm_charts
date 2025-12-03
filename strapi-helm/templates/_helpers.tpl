{{/*
Generate a chart name
*/}}
{{- define "strapi.name" -}}
{{ .Chart.Name }}
{{- end }}

{{/*
Generate full name: <release-name>-<chart-name>
*/}}
{{- define "strapi.fullname" -}}
{{ printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
PostgreSQL Host function
*/}}
{{- define "strapi.postgresql.host" -}}
{{ printf "%s-postgresql.%s.svc.cluster.local" .Release.Name .Release.Namespace }}
{{- end }}
