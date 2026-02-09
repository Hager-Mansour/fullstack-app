{{- define "fullstack-app.name" -}}
{{- default .Chart.Name .Values.global.name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "fullstack-app.fullname" -}}
{{- printf "%s-%s" (include "fullstack-app.name" .) .Release.Namespace | trunc 63 | trimSuffix "-" -}}
{{- end -}}
