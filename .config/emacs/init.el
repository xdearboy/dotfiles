;;; init.el --- Emacs configuration -*- lexical-binding: t; -*-

;; ==================== Bootstrap ====================
(require 'package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("elpa" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))
(package-initialize)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

;; ==================== UI ====================
(use-package doom-themes
  :config
  (load-theme 'doom-one t))

(use-package all-the-icons
  :if (display-graphic-p))

(use-package doom-modeline
  :hook (after-init . doom-modeline-mode)
  :custom
  (doom-modeline-height 28)
  (doom-modeline-bar-width 4))

(use-package which-key
  :hook (after-init . which-key-mode))

(use-package hl-todo
  :hook (prog-mode . hl-todo-mode))

(setq inhibit-startup-screen t)
(setq initial-scratch-message "")
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(setq-default fill-column 100)
(global-hl-line-mode 1)
(show-paren-mode 1)
(electric-pair-mode 1)

;; ==================== Editing ====================
(setq-default indent-tabs-mode nil)
(setq-default tab-width 2)
(delete-selection-mode 1)
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)
(setq scroll-conservatively 101)
(setq scroll-margin 8)

;; ==================== Clipboard (macOS) ====================
(setq select-enable-clipboard t)
(setq select-enable-primary nil)

;; ==================== Files ====================
(use-package recentf
  :config
  (recentf-mode 1)
  (setq recentf-max-saved-items 100))

;; ==================== Completion ====================
(use-package vertico
  :hook (after-init . vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic)))

(use-package marginalia
  :hook (after-init . marginalia-mode))

(use-package consult
  :bind (("C-s" . consult-line)
         ("C-x b" . consult-buffer)))

;; ==================== Project ====================
(use-package projectile
  :hook (after-init . projectile-mode)
  :bind-keymap ("C-c p" . projectile-command-map))

;; ==================== Git ====================
(use-package magit
  :bind ("C-x g" . magit-status))

(use-package diff-hl
  :hook ((prog-mode . diff-hl-mode)
         (magit-post-refresh . diff-hl-magit-post-refresh)))

;; ==================== Treesitter ====================
(use-package treesit-auto
  :config
  (global-treesit-auto-mode))

;; ==================== LSP ====================
(use-package eglot
  :hook ((python-mode . eglot-ensure)
         (js-mode . eglot-ensure)
         (go-mode . eglot-ensure)))

;; ==================== Languages ====================
(use-package go-mode)
(use-package python-mode)
(use-package rust-mode)
(use-package yaml-mode)
(use-package markdown-mode)

;; ==================== Keybindings ====================
;; macOS-style
(global-set-key (kbd "s-s") 'save-buffer)         ;; Cmd+S
(global-set-key (kbd "s-z") 'undo)                 ;; Cmd+Z
(global-set-key (kbd "s-Z") 'redo)                 ;; Cmd+Shift+Z
(global-set-key (kbd "s-a") 'mark-whole-buffer)    ;; Cmd+A
(global-set-key (kbd "s-c") 'kill-ring-save)       ;; Cmd+C
(global-set-key (kbd "s-x") 'kill-region)          ;; Cmd+X
(global-set-key (kbd "s-v") 'yank)                 ;; Cmd+V
(global-set-key (kbd "s-w") 'kill-current-buffer)  ;; Cmd+W
(global-set-key (kbd "s-q") 'save-buffers-kill-terminal) ;; Cmd+Q

;; Window navigation
(global-set-key (kbd "C-h") 'windmove-left)
(global-set-key (kbd "C-j") 'windmove-down)
(global-set-key (kbd "C-k") 'windmove-up)
(global-set-key (kbd "C-l") 'windmove-right)

;; Better search
(global-set-key (kbd "M-f") 'consult-line)

;; ==================== Russian layout ====================
(defvar my-russian-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "н") "j")
    (define-key map (kbd "л") "k")
    (define-key map (kbd "р") "h")
    (define-key map (kbd "д") "l")
    (define-key map (kbd "ф") "a")
    (define-key map (kbd "й") "q")
    (define-key map (kbd "ц") "w")
    (define-key map (kbd "у") "e")
    (define-key map (kbd "к") "n")
    (define-key map (kbd "е") "b")
    map)
  "Russian keyboard layout keybindings for Neovim-like navigation.")

(define-minor-mode my-russian-minor-mode
  "Minor mode for Russian keyboard layout support."
  :lighter " RU"
  :keymap my-russian-map)

(add-hook 'prog-mode-hook #'my-russian-minor-mode)
(add-hook 'text-mode-hook #'my-russian-minor-mode)
