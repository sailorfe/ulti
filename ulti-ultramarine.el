;;; ulti-ultramarine.el --- Tobiroppo theme -*- lexical-binding: t; -*-

;; Author: sailorfe
;; URL: https://codeberg.org/sailorfe/ulti
;; Package-Requires: ((emacs "30.1") (ultramarine "0.1.0"))
;; Version: 0.1.0

;;; Commentary:
;; Emacs-first theme inspired by Ulti from /One Piece/ using `ultramarine'.

;;; Code:
(defvar ultramarine-dir
  (expand-file-name "~/p/lisp/ultramarine")
  "Path to the Ultramarine source repository.")

(add-to-list 'load-path ultramarine-dir)

(require 'ultramarine)

;;;###autoload
(when (and (boundp 'custom-theme-load-path) load-file-name)
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))


(eval-and-compile
  (defconst ulti/palette-spec
    '(;; backgrounds
      (base    232 0.28 0.12)
      (surface 236 0.32 0.16)
      (overlay 228 0.36 0.2)

      ;; foregrounds
      (muted 225 0.16 0.42)
      (faint 225 0.12 0.68)
      (text  220 0.24 0.84)
      (light 220 0.27 0.92)

      ;; contrast
      (low  232 0.30 0.16)
      (med  228 0.25 0.24)
      (high 232 0.45 0.32)

      ;; accents
      (whoswho    2   0.58 0.6)   ; red pumps, ANSI red
      (sasaki     62  0.5  0.58)  ; pachycephalos green, ANSI green
      (pageone    258 0.72 0.64)  ; page one purple, ANSI "yellow"
      (ulti       330 0.81 0.74)  ; pink hair, ANSI "blue"
      (drake      215 0.74 0.62)  ; blue hair, ANSI "magenta"
      (blackmaria 195 0.6  0.7)   ; skirt, ANSI "cyan"

      ;; brights for terminals
      (sabretooth    whoswho    0.0 0.0 0.1)
      (triceratops   sasaki     0.0 0.0 0.1)
      (spinosaurus   pageone    0.0 0.0 0.1)
      (pachycephalos ulti       0.0 0.0 0.1)
      (allosaurus    drake      0.0 0.0 0.1)
      (rosamygale    blackmaria 0.0 0.0 0.1))))

(defvar ulti/palette (ultramarine-build-palette ulti/palette-spec)
  "ulti's derived hex/RGB/cterm palette.  See `ulti/palette-spec'.")

(ultramarine-register-palette 'ulti ulti/palette-spec ulti/palette)

(deftheme ulti "Tobiroppo theme.")

(ultramarine-with-palette ulti/palette-spec ulti/palette
                          (custom-theme-set-faces
                           'ulti
                           ;; --- core ui -------------------------------------------------
                           `(default ((t (:background ,base :foreground ,text))))
                           `(cursor ((t (:background ,text))))
                           `(region ((t (:background ,blackmaria :foreground ,base))))
                           `(secondary-selection ((t (:background ,med :foreground ,pageone))))
                           `(highlight ((t (:background ,overlay :foreground ,drake))))
                           `(hl-line ((t (:background ,overlay))))
                           `(fringe ((t (:background ,base :foreground ,muted))))
                           `(vertical-border ((t (:foreground ,surface))))
                           `(window-divider ((t (:foreground ,surface))))
                           `(window-divider-first-pixel ((t (:foreground ,surface))))
                           `(window-divider-last-pixel ((t (:foreground ,surface))))
                           `(minibuffer-prompt ((t (:foreground ,ulti :weight bold))))
                           `(shadow ((t (:foreground ,muted))))
                           `(link ((t (:foreground ,ulti :underline t))))
                           `(link-visited ((t (:foreground ,sasaki :underline t))))
                           `(escape-glyph ((t (:foreground ,blackmaria))))
                           `(homoglyph ((t (:foreground ,blackmaria))))
                           `(tooltip ((t (:background ,surface :foreground ,text))))
                           `(trailing-whitespace ((t (:background ,overlay))))
                           `(nobreak-space ((t (:foreground ,muted :underline t))))
                           `(fill-column-indicator ((t (:foreground ,high))))
                           `(bookmark-face ((t (:foreground ,ulti))))

                           ;; --- errors / warnings / success ------------------------------
                           `(error ((t (:foreground ,whoswho :weight bold))))
                           `(warning ((t (:foreground ,pageone :weight bold))))
                           `(success ((t (:foreground ,sasaki :weight bold))))

                           ;; --- mode-line / header / tab lines ---------------------------
                           `(mode-line ((t (:background ,surface :foreground ,text))))
                           `(mode-line-inactive ((t (:background ,base :foreground ,muted))))
                           `(mode-line-active ((t (:background ,surface :foreground ,text))))
                           `(mode-line-emphasis ((t (:foreground ,drake :weight bold))))
                           `(mode-line-highlight ((t (:foreground ,drake :box (:line-width -1 :color ,drake)))))
                           `(mode-line-buffer-id ((t (:foreground ,text :weight bold))))
                           `(header-line ((t (:background ,med :foreground ,faint))))
                           `(header-line-highlight ((t (:background ,med :foreground ,drake))))
                           `(tab-line ((t (:background ,surface :foreground ,muted))))
                           `(tab-line-tab ((t (:background ,surface :foreground ,muted))))
                           `(tab-line-tab-inactive ((t (:background ,surface :foreground ,muted))))
                           `(tab-line-tab-current ((t (:background ,overlay :foreground ,drake :weight bold))))
                           `(tab-line-highlight ((t (:background ,overlay :foreground ,drake))))
                           `(tab-bar ((t (:background ,surface :foreground ,muted))))
                           `(tab-bar-tab ((t (:background ,overlay :foreground ,drake :weight bold))))
                           `(tab-bar-tab-inactive ((t (:background ,surface :foreground ,muted))))

                           ;; --- line numbers ----------------------------------------------
                           `(line-number ((t (:foreground ,muted :background ,base))))
                           `(line-number-current-line ((t (:foreground ,text :background ,overlay :weight bold))))
                           `(line-number-major-tick ((t (:foreground ,faint :background ,base))))
                           `(line-number-minor-tick ((t (:foreground ,muted :background ,base))))

                           ;; --- search / isearch --------------------------------------------
                           `(isearch ((t (:background ,pageone :foreground ,base))))
                           `(isearch-fail ((t (:background ,whoswho :foreground ,light))))
                           `(isearch-group-1 ((t (:background ,ulti :foreground ,base))))
                           `(isearch-group-2 ((t (:background ,sasaki :foreground ,base))))
                           `(lazy-highlight ((t (:background ,med :foreground ,pageone))))
                           `(query-replace ((t (:background ,pageone :foreground ,base))))

                           ;; --- show-paren --------------------------------------------------
                           `(show-paren-match ((t (:background ,high :weight bold))))
                           `(show-paren-match-expression ((t (:background ,overlay))))
                           `(show-paren-mismatch ((t (:background ,whoswho :foreground ,light :weight bold))))

                           ;; --- sh -------------------------------------------------------------
                           `(sh-heredoc ((t (:foreground ,pageone :weight bold))))
                           `(sh-quoted-exec ((t :foreground ,whoswho :slant italic)))
                           `(sh-escaped-newline ((t :foreground ,faint)))

                           ;; --- font-lock (syntax highlighting) -------------------------------
                           ;; comment
                           `(font-lock-comment-face ((t (:foreground ,faint :slant italic))))
                           `(font-lock-comment-delimiter-face ((t (:foreground ,faint :slant italic))))
                           `(font-lock-doc-face ((t (:foreground ,faint :slant italic))))
                           `(font-lock-doc-markup-face ((t (:foreground ,faint))))

                           ;; constant
                           `(font-lock-constant-face ((t (:foreground ,pageone))))
                           `(font-lock-number-face ((t (:foreground ,pageone))))

                           ;; type
                           `(font-lock-type-face ((t (:foreground ,pageone))))

                           ;; string
                           `(font-lock-string-face ((t (:foreground ,sasaki))))

                           ;; identifier
                           `(font-lock-variable-name-face ((t (:foreground ,blackmaria))))
                           `(font-lock-variable-use-face ((t (:foreground ,blackmaria))))

                           ;; function
                           `(font-lock-function-name-face ((t (:foreground ,ulti))))
                           `(font-lock-function-call-face ((t (:foreground ,ulti))))

                           ;; statement
                           `(font-lock-keyword-face ((t (:foreground ,drake :weight bold))))

                           ;; preproc
                           `(font-lock-preprocessor-face ((t (:foreground ,drake))))

                           ;; special
                           `(font-lock-builtin-face ((t (:foreground ,drake :weight bold))))
                           `(font-lock-escape-face ((t (:foreground ,muted))))
                           `(font-lock-regexp-grouping-backslash ((t (:foreground ,muted :weight bold))))
                           `(font-lock-regexp-grouping-construct ((t (:foreground ,muted :weight bold))))

                           ;; misc
                           `(font-lock-warning-face ((t (:foreground ,whoswho :weight bold))))
                           `(font-lock-negation-char-face ((t (:foreground ,ulti :weight bold))))
                           `(font-lock-property-name-face ((t (:foreground ,text))))
                           `(font-lock-property-use-face ((t (:foreground ,text))))
                           `(font-lock-operator-face ((t (:foreground ,text))))
                           `(font-lock-bracket-face ((t (:foreground ,text))))
                           `(font-lock-punctuation-face ((t (:foreground ,text))))
                           `(font-lock-delimiter-face ((t (:foreground ,muted))))

                           ;; --- diff-mode ------------------------------------------------
                           `(diff-header ((t (:background ,surface))))
                           `(diff-file-header ((t (:background ,surface :foreground ,text :weight bold))))
                           `(diff-hunk-header ((t (:background ,surface :foreground ,muted))))
                           `(diff-context ((t (:foreground ,faint))))
                           `(diff-added ((t (:foreground ,sasaki))))
                           `(diff-removed ((t (:foreground ,whoswho))))
                           `(diff-changed ((t (:foreground ,drake))))
                           `(diff-refine-added ((t (:background ,sasaki :foreground ,base))))
                           `(diff-refine-removed ((t (:background ,whoswho :foreground ,light))))
                           `(diff-refine-changed ((t (:background ,drake :foreground ,base))))
                           `(diff-indicator-added ((t (:foreground ,sasaki))))
                           `(diff-indicator-removed ((t (:foreground ,whoswho))))
                           `(diff-indicator-changed ((t (:foreground ,drake))))

                           ;; --- flyspell ---------------------------------------------------
                           `(flyspell-incorrect ((t (:foreground ,whoswho :underline (:style wave)))))
                           `(flyspell-duplicate ((t (:foreground ,pageone :underline (:style wave)))))

                           ;; --- completions (in-buffer / *Completions*) ---------------------
                           `(completions-common-part ((t (:foreground ,drake :weight bold))))
                           `(completions-first-difference ((t (:foreground ,blackmaria :weight bold))))
                           `(completions-annotations ((t (:foreground ,muted :slant italic))))
                           `(completions-group-title ((t (:foreground ,faint :weight bold))))

                           ;; --- widgets / custom-mode ----------------------------------------
                           `(widget-field ((t (:background ,overlay :foreground ,text :box (:line-width 1 :color ,muted)))))
                           `(widget-single-line-field ((t (:background ,overlay :foreground ,text))))
                           `(widget-button ((t (:foreground ,drake :weight bold))))
                           `(widget-documentation ((t (:foreground ,faint))))
                           `(custom-button ((t (:background ,surface :foreground ,text :box (:line-width 1 :color ,muted)))))
                           `(custom-button-mouse ((t (:background ,overlay :foreground ,drake :box (:line-width 1 :color ,drake)))))
                           `(custom-button-pressed ((t (:background ,overlay :foreground ,drake :box (:line-width 1 :color ,drake)))))
                           `(custom-state ((t (:foreground ,sasaki))))
                           `(custom-variable-tag ((t (:foreground ,drake :weight bold))))
                           `(custom-group-tag ((t (:foreground ,ulti :weight bold))))

                           ;; --- misc buffer / dired -----------------------------------------
                           `(match ((t (:background ,med :foreground ,pageone))))
                           `(next-error ((t (:background ,overlay))))
                           `(help-key-binding ((t (:foreground ,drake :background ,surface :box (:line-width 1 :color ,muted)))))
                           `(dired-directory ((t (:foreground ,ulti))))
                           `(dired-symlink ((t (:foreground ,blackmaria))))
                           `(dired-broken-symlink ((t (:foreground ,whoswho :underline t))))
                           `(dired-marked ((t (:foreground ,drake :weight bold))))
                           `(dired-flagged ((t (:foreground ,whoswho :weight bold))))
                           `(dired-header ((t (:foreground ,drake :weight bold))))
                           `(dired-ignored ((t (:foreground ,muted))))
                           `(dired-mark ((t (:foreground ,drake :weight bold))))
                           `(dired-warning ((t (:foreground ,pageone :weight bold))))
                           `(dired-perm-write ((t (:foreground ,pageone))))
                           `(dired-set-id ((t (:foreground ,blackmaria :weight bold))))
                           `(dired-special ((t (:foreground ,sasaki))))

                           ;; --- flymake --------------------------------------------------------
                           `(flymake-error ((t (:underline (:style wave :color ,whoswho)))))
                           `(flymake-warning ((t (:underline (:style wave :color ,pageone)))))
                           `(flymake-note ((t (:underline (:style wave :color ,ulti)))))
                           `(flymake-error-echo ((t (:foreground ,whoswho))))
                           `(flymake-warning-echo ((t (:foreground ,pageone))))
                           `(flymake-note-echo ((t (:foreground ,ulti))))

                           ;; --- eldoc ----------------------------------------------------------
                           `(eldoc-highlight-function-argument ((t (:foreground ,drake :weight bold))))

                           ;; --- org-mode basics ------------------------------------------------
                           `(org-level-1 ((t (:foreground ,drake :weight bold))))
                           `(org-level-2 ((t (:foreground ,pageone :weight bold))))
                           `(org-level-3 ((t (:foreground ,sasaki :weight bold))))
                           `(org-level-4 ((t (:foreground ,blackmaria :weight bold))))
                           `(org-level-5 ((t (:foreground ,ulti :weight bold))))
                           `(org-level-6 ((t (:foreground ,whoswho :weight bold))))
                           `(org-document-title ((t (:foreground ,drake :weight bold))))
                           `(org-document-info ((t (:foreground ,faint))))
                           `(org-block ((t (:background ,surface :foreground ,text))))
                           `(org-block-begin-line ((t (:background ,surface :foreground ,muted))))
                           `(org-block-end-line ((t (:background ,surface :foreground ,muted))))
                           `(org-code ((t (:foreground ,sasaki))))
                           `(org-verbatim ((t (:foreground ,blackmaria))))
                           `(org-link ((t (:foreground ,ulti :underline t))))
                           `(org-todo ((t (:background ,whoswho :foreground ,low :weight bold))))
                           `(org-done ((t (:background ,sasaki :foreground ,low :weight bold))))
                           `(org-headline-todo ((t (:foreground ,whoswho))))
                           `(org-headline-done ((t (:foreground ,sasaki))))
                           `(org-date ((t (:foreground ,muted :underline t))))
                           `(org-tag ((t (:foreground ,faint))))
                           `(org-special-keyword ((t (:foreground ,muted))))
                           `(org-quote ((t (:foreground ,faint :slant italic))))
                           `(org-macro ((t (:foreground ,pageone))))
                           `(org-table ((t (:foreground ,drake))))
                           `(org-footnote ((t :foreground ,blackmaria :underline t)))
                           `(org-drawer ((t :foreground ,blackmaria)))
                           ;; custom todo keywords
                           `(sailorfe-org-todo-next ((t (:background ,drake :foreground ,low :weight bold))))
                           `(sailorfe-org-todo-prog ((t (:background ,blackmaria :foreground ,low :weight bold))))
                           `(sailorfe-org-todo-wait ((t (:background ,ulti :foreground ,low :weight bold))))
                           `(sailorfe-org-todo-void ((t (:background ,high :foreground ,low :weight bold :strikethrough t))))

                           ;; --- org-agenda -----------------------------------------------------
                           `(org-agenda-structure ((t (:foreground ,drake :weight bold))))
                           `(org-agenda-date ((t (:foreground ,ulti))))
                           `(org-agenda-date-weekend ((t (:foreground ,faint))))
                           `(org-agenda-date-today ((t (:foreground ,drake :weight bold :underline t))))
                           `(org-agenda-current-time ((t (:foreground ,pageone))))
                           `(org-agenda-clocking ((t (:background ,med))))
                           `(org-agenda-done ((t (:foreground ,sasaki))))
                           `(org-agenda-dimmed-todo-face ((t (:foreground ,muted))))
                           `(org-agenda-restriction-lock ((t (:background ,overlay))))
                           `(org-agenda-filter-tags ((t (:foreground ,blackmaria))))
                           `(org-time-grid ((t (:foreground ,muted))))
                           `(org-scheduled ((t (:foreground ,text))))
                           `(org-scheduled-today ((t (:foreground ,drake))))
                           `(org-scheduled-previously ((t (:foreground ,pageone))))
                           `(org-upcoming-deadline ((t (:foreground ,pageone))))
                           `(org-upcoming-distant-deadline ((t (:foreground ,faint))))
                           `(org-imminent-deadline ((t (:foreground ,whoswho :weight bold))))
                           `(org-warning ((t (:foreground ,whoswho :weight bold))))
                           `(org-priority ((t (:foreground ,blackmaria))))
                           `(org-column ((t (:background ,surface))))
                           `(org-column-title ((t (:background ,surface :foreground ,drake :weight bold))))

                           ;; --- eww -------------------------------------------------------------
                           `(eww-form-file ((t (:foreground ,base :background ,faint :box nil))))
                           `(eww-form-submit ((t (:foreground ,base :background ,faint :box nil))))
                           `(eww-form-text ((t (:foreground ,base :background ,text :box nil))))
                           `(eww-form-select ((t (:foreground ,base :background ,blackmaria :box nil))))
                           `(eww-form-checkbox ((t (:foreground ,base :background ,blackmaria :box nil))))
                           `(eww-form-textarea ((t (:foreground ,base :background ,text :box nil))))
                           `(eww-invalid-certificate ((t :foreground ,whoswho :weight bold)))
                           `(eww-valid-certificate ((t :foreground ,sasaki :weight bold)))

                           ;; --- smerge --------------------------------------------------------
                           ;; currently dogfooding
                           `(smerge-mine ((t (:background ,surface :foreground ,whoswho :extend t))))
                           `(smerge-other ((t (:background ,surface :foreground ,sasaki :extend t))))
                           `(smerge-base ((t (:background ,surface :foreground ,drake :extend t))))
                           `(smerge-markers ((t (:background ,overlay :foreground ,light) :weight bold :extend t)))
                           `(smerge-refined-added ((t (:background ,low :foreground ,sasaki))))
                           `(smerge-refined-removed ((t (:background ,low :foreground ,whoswho))))
                           `(smerge-refined-changed ((t (:background ,low :foreground ,drake))))

                           ;; ====================================================================
                           ;; external packages
                           ;; ====================================================================

                           ;; --- diff-hl ----------------------------------------------------
                           `(diff-hl-insert ((t (:foreground ,sasaki))))
                           `(diff-hl-delete ((t (:foreground ,whoswho))))
                           `(diff-hl-change ((t (:foreground ,drake))))

                           ;; --- diredfl --------------------------------------------------------
                           `(diredfl-dir-heading ((t (:foreground ,drake :weight bold))))
                           `(diredfl-dir-name ((t (:foreground ,ulti))))
                           `(diredfl-dir-priv ((t (:foreground ,ulti))))
                           `(diredfl-file-name ((t (:foreground ,text))))
                           `(diredfl-file-suffix ((t (:foreground ,faint))))
                           `(diredfl-symlink ((t (:foreground ,blackmaria))))
                           `(diredfl-number ((t (:foreground ,pageone))))
                           `(diredfl-date-time ((t (:foreground ,faint))))
                           `(diredfl-deletion ((t (:foreground ,whoswho :weight bold))))
                           `(diredfl-deletion-file-name ((t (:foreground ,whoswho :strike-through t))))
                           `(diredfl-flag-mark ((t (:foreground ,drake :weight bold :background ,overlay))))
                           `(diredfl-flag-mark-line ((t (:background ,overlay))))
                           `(diredfl-ignored-file-name ((t (:foreground ,muted))))
                           `(diredfl-compressed-file-suffix ((t (:foreground ,blackmaria))))
                           `(diredfl-compressed-file-name ((t (:foreground ,text))))
                           `(diredfl-executable-flag ((t (:foreground ,sasaki :weight bold))))
                           `(diredfl-read-priv ((t (:foreground ,pageone))))
                           `(diredfl-write-priv ((t (:foreground ,pageone))))
                           `(diredfl-exec-priv ((t (:foreground ,sasaki))))
                           `(diredfl-no-priv ((t (:foreground ,muted))))
                           `(diredfl-rare-priv ((t (:foreground ,blackmaria :weight bold))))
                           `(diredfl-link-priv ((t (:foreground ,blackmaria))))
                           `(diredfl-autofile-name ((t (:foreground ,faint :slant italic))))
                           `(diredfl-tagged-autofile-name ((t (:foreground ,drake :slant italic))))

                           ;; --- flycheck -------------------------------------------------------
                           `(flycheck-error ((t (:underline (:style wave :color ,whoswho)))))
                           `(flycheck-warning ((t (:underline (:style wave :color ,pageone)))))
                           `(flycheck-info ((t (:underline (:style wave :color ,ulti)))))
                           `(flycheck-fringe-error ((t (:foreground ,whoswho :weight bold))))
                           `(flycheck-fringe-warning ((t (:foreground ,pageone :weight bold))))
                           `(flycheck-fringe-info ((t (:foreground ,ulti :weight bold))))
                           `(flycheck-error-list-error ((t (:foreground ,whoswho :weight bold))))
                           `(flycheck-error-list-warning ((t (:foreground ,pageone :weight bold))))
                           `(flycheck-error-list-info ((t (:foreground ,ulti))))

                           ;; --- jinkx monsoon ---------------------------------------------------
                           `(jinx-misspelled ((t (:foreground ,whoswho :underline (:style wave :color ,whoswho)))))
                           `(jinx-highlight ((t (:foreground ,base :background ,pageone))))

                           ;; --- eldoc-box -------------------------------------------------------
                           `(eldoc-box-body ((t (:background ,surface :foreground ,text))))
                           `(eldoc-box-border ((t (:background ,muted))))

                           ;; --- markdown-mode -------------------------------------------------
                           `(markdown-header-face ((t (:foreground ,drake :weight bold))))
                           `(markdown-header-face-1 ((t (:foreground ,drake :weight bold))))
                           `(markdown-header-face-2 ((t (:foreground ,pageone :weight bold))))
                           `(markdown-header-face-3 ((t (:foreground ,sasaki :weight bold))))
                           `(markdown-header-face-4 ((t (:foreground ,blackmaria :weight bold))))
                           `(markdown-header-face-5 ((t (:foreground ,ulti :weight bold))))
                           `(markdown-header-face-6 ((t (:foreground ,whoswho :weight bold))))
                           `(markdown-header-delimiter-face ((t (:foreground ,muted))))
                           `(markdown-link-face ((t (:foreground ,ulti :underline t))))
                           `(markdown-url-face ((t (:foreground ,ulti :slant italic :underline t))))
                           `(markdown-code-face ((t (:foreground ,sasaki))))
                           `(markdown-inline-code-face ((t (:foreground ,sasaki))))
                           `(markdown-blockquote-face ((t (:foreground ,faint :slant italic))))
                           `(markdown-list-face ((t (:foreground ,pageone))))
                           `(markdown-bold-face ((t (:weight bold))))
                           `(markdown-italic-face ((t (:slant italic))))
                           `(markdown-strike-through-face ((t (:strike-through t :foreground ,muted))))
                           `(markdown-markup-face ((t (:foreground ,muted))))

                           ;; --- corfu ---------------------------------------------------------
                           `(corfu-default ((t (:background ,surface :foreground ,text))))
                           `(corfu-current ((t (:background ,overlay :foreground ,drake :weight bold))))
                           `(corfu-bar ((t (:background ,high))))
                           `(corfu-border ((t (:background ,muted))))
                           `(corfu-annotations ((t (:foreground ,muted :slant italic))))
                           `(corfu-deprecated ((t (:foreground ,muted :strike-through t))))

                           ;; --- vertico -------------------------------------------------------
                           `(vertico-current ((t (:background ,overlay :foreground ,drake :weight bold))))
                           `(vertico-group-title ((t (:foreground ,faint :weight bold))))
                           `(vertico-group-separator ((t (:foreground ,muted :strike-through t))))
                           `(vertico-multiline ((t (:foreground ,muted))))

                           ;; --- orderless -----------------------------------------------------
                           `(orderless-match-face-0 ((t (:foreground ,drake :weight bold))))
                           `(orderless-match-face-1 ((t (:foreground ,ulti :weight bold))))
                           `(orderless-match-face-2 ((t (:foreground ,sasaki :weight bold))))
                           `(orderless-match-face-3 ((t (:foreground ,blackmaria :weight bold))))

                           ;; --- dashboard -------------------------------------------------------
                           `(dashboard-heading ((t (:foreground ,ulti :weight bold))))
                           `(dashboard-navigator ((t (:foreground ,blackmaria :weight bold))))
                           `(dashboard-items-face ((t (:foreground ,blackmaria :weight bold))))
                           `(dashboard-no-items-face ((t (:foreground ,muted :weight bold))))
                           `(dashboard-footer-face ((t (:foreground ,faint :slant italic))))
                           `(dashboard-text-banner ((t (:foreground ,ulti))))
                           `(dashboard-banner-logo-title ((t (:foreground ,text))))

                           ;; --- vterm -----------------------------------------------------------
                           `(vterm-color-black ((t (:foreground ,low :background ,low))))
                           `(vterm-color-bright-black ((t (:foreground ,med :background ,med))))
                           `(vterm-color-red ((t (:foreground ,whoswho :background ,whoswho))))
                           `(vterm-color-bright-red ((t (:foreground ,sabretooth :background ,sabretooth))))
                           `(vterm-color-green ((t (:foreground ,sasaki :background ,sasaki))))
                           `(vterm-color-bright-green ((t (:foreground ,triceratops :background ,triceratops))))
                           `(vterm-color-yellow ((t (:foreground ,pageone :background ,pageone))))
                           `(vterm-color-bright-yellow ((t (:foreground ,spinosaurus :background ,spinosaurus))))
                           `(vterm-color-blue ((t (:foreground ,ulti :background ,ulti))))
                           `(vterm-color-bright-blue ((t (:foreground ,pachycephalos :background ,pachycephalos))))
                           `(vterm-color-magenta ((t (:foreground ,drake :background ,drake))))
                           `(vterm-color-bright-magenta ((t (:foreground ,allosaurus :background ,allosaurus))))
                           `(vterm-color-cyan ((t (:foreground ,blackmaria :background ,blackmaria))))
                           `(vterm-color-bright-cyan ((t (:foreground ,rosamygale :background ,rosamygale))))
                           `(vterm-color-white ((t (:foreground ,text :background ,text))))
                           `(vterm-color-bright-white ((t (:foreground ,light :background ,light))))
                           `(vterm-color-underline ((t (:foreground ,blackmaria))))
                           `(vterm-color-inverse-video ((t (:background ,base :inverse-video t))))))


;;; --- automated exports -------------------------------------------------

(defvar ulti/theme-dir
  (file-name-directory (or load-file-name buffer-file-name default-directory))
  "Directory this file lives in.")

(defvar ulti/export-targets
  '(("templates/palette.json" . "palette.json")
    ("templates/ansi.json" . "extras/ansi/ulti.json")
    ("templates/foot.ini" "extras/foot/ulti.ini" t)
    ("templates/mako" . "extras/mako/ulti")
    ("templates/nvim.lua" . "extras/nvim/lua/ulti.lua")
    ("templates/shell.sh" . "extras/shell/ulti.sh")
    ("templates/termux.properties" . "extras/termux/ulti.properties")
    ("templates/tty.conf" "extras/tty/ulti.conf" t)
    ("templates/vim.vim" . "extras/vim/colors/ulti.vim")
    ("templates/X11.Xresources" . "extras/X11/ulti.Xresources")
    ("templates/zathura" . "extras/zathura/ulti")
    ))

;;;###autoload
(defun ulti/audit ()
  (ultramarine-batch-audit 'base 'ulti))

(defun ulti/export-extra ()
  "Render every template in `ulti/export-targets' against `ulti/palette'.
Callable interactively after `load-theme', or headless via:

  emacs --batch -l ulti-ultramarine.el -f ulti/export-extra"
  (interactive)
  (ultramarine-export-extra ulti/export-targets ulti/palette ulti/theme-dir))


;;;###autoload
(defun ulti/export-standalone ()
  "Export the loaded ulti theme to a standalone, dependency-free file
under ulti/theme-dir.

Callable interactively after `load-theme', or headless via:
  emacs --batch -l ulti-theme.el -f kamakakura/export-standalone"
  (interactive)
  (ultramarine-export-standalone
   'ulti
   (expand-file-name "ulti-theme.el" ulti/theme-dir)))

(provide-theme 'ulti)

;;; ulti-ultramarine.el ends here
