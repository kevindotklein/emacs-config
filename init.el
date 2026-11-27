(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(require 'use-package)
(setq use-package-always-ensure t)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(setq inhibit-splash-screen t)

(setq display-line-numbers-type 'relative)
(setq make-backup-files nil)
(setq ring-bell-function 'ignore)
(setq scroll-margin 5)
(setq scroll-conservatively 101)
(setq scroll-preserve-screen-position t)
;; (setq eldoc-echo-area-use-multiline-p nil)

(column-number-mode 1)
(show-paren-mode 1)
(global-display-line-numbers-mode 1)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)
(electric-pair-mode 1)

(global-set-key (kbd "M-/") 'completion-at-point)

(add-hook 'eglot-managed-mode-hook
          (lambda ()
            (eldoc-mode -1)))

(set-face-attribute 'default nil :font "Maple Mono-18")

					; c config
(setq c-basic-offset 2)
					; svelte config
(use-package svelte-mode
  :mode "\\.svelte\\'"
  :hook (svelte-mode . eglot-ensure))

					; hex cofig
(add-to-list 'auto-mode-alist '("\\.bin\\'" . hexl-mode))

					; javascript
					; npm install -g typescript-language-server typescript
					; npm install -g vscode-langservers-extracted
					; npm install -D @typescript/native-preview

(use-package js
  :ensure nil
  :mode ("\\.js\\'" . js-mode)
  :hook (js-mode . eglot-ensure)
  :config
  (setq js-indent-level 2))

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(js-mode . ("cmd.exe" "/c" "npx.cmd"
                            "--no-install" "tsc" "--lsp" "--stdio"))))

					; typescript

(use-package typescript-mode
  :mode "\\.ts\\'"
  :hook (typescript-mode . eglot-ensure)
  :config
  (setq typescript-indent-level 2))

					; json

(use-package json-mode
  :mode "\\.json\\'"
  :config
  (setq json-reformat:indent-width 2))

(load-file custom-file)
