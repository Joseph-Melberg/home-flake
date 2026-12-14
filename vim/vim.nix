{
  config,
  pkgs,
  lib,
  nixvim,
  self,
  ...
}:
let
  get_bufnrs.__raw = ''
    function()
      local buf_size_limit = 1024 * 1024 -- 1MB size limit
      local bufs = vim.api.nvim_list_bufs()
      local valid_bufs = {}
      for _, buf in ipairs(bufs) do
        if vim.api.nvim_buf_is_loaded(buf) and vim.api.nvim_buf_get_offset(buf, vim.api.nvim_buf_line_count(buf)) < buf_size_limit then
          table.insert(valid_bufs, buf)
        end
      end
      return valid_bufs
    end
  '';
in
{
  programs.nixvim = {

    enable = true;
    viAlias = true;
    vimAlias = true;

    globals = {
      mapleader = " ";
    };

    keymaps = [
      {
        key = "<leader>a";
        mode = "n";
        action = "<cmd>lua vim.lsp.buf.code_action()<CR>";
      }
    ];

    #options.completeopt = ["menu" "menuone" "noselect"];
    opts = {
      number = true;
      signcolumn = "yes";

      #tab settings
      tabstop = 2;
      shiftwidth = 2;
      softtabstop = 2;
      expandtab = true;
      shiftround = true;
      smartindent = true;

      #search
      ignorecase = true;
      smartcase = true;
      incsearch = true;
      hlsearch = true;
    };
    extraPlugins = [
      pkgs.vimPlugins.cmp-nvim-lsp
    ];

    plugins = {
      cmp = {
        enable = true;
        autoLoad = true;
        autoEnableSources = true;
        settings.sources = [
          {
            name = "nvim_lsp";
            groupIndex = 1;
          }
          {
            name = "path";
          }
        ];
        settings.mapping = {
          "<C-Space>" = "cmp.mapping.complete()";
          "<C-d>" = "cmp.mapping.scroll_docs(-4)";
          "<C-e>" = "cmp.mapping.close()";
          "<C-f>" = "cmp.mapping.scroll_docs(4)";
          "<Tab>" = "cmp.mapping.confirm({ select = true })";
          "<c-p>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
          "<c-n>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
        };

      };
      cmp-nvim-lsp.enable = true;
      lsp = {
        enable = true;
        servers = {
          ts_ls.enable = true;
          clangd.enable = true;
          buf_ls.enable = true;
          roslyn_ls = {
            enable = true;

            settings = {
              cmd = [
                "${lib.getExe' pkgs.roslyn-ls "Microsoft.CodeAnalysis.LanguageServer"}"
                "--logLevel"
                "Information"
                "--extensionLogDirectory"
                "fs.joinpath(uv.os_tmpdir() \"roslyn_ls/logs\")"
                "--stdio"
              ];
            };
          };
          csharp_ls.enable = true;
          nixd = {
            enable = true;
            settings =
              let
                flake = "(builtins.getFlake (builtins.toString /etc/current-flake))";
              in
              {
                nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
                formatting.command = [ "${lib.getExe pkgs.nixfmt}" ];
                options = rec {
                  nixos.expr = "${flake}.nixosConfigurations.crow.options";
                  home-manager.expr = "${nixos.expr}.home-manager.users.type.getSubOptions[]"; # <-- This adds programs.nixvim to nixd
                };
              };
          };
        };

        keymaps = {

          lspBuf = {
            K = "hover";
            gd = "definition";
            gD = "declaration";
            gr = "references";
            gi = "implementation";
            gt = "type_definition";
            "<leader>cr" = {
              action = "rename";
              desc = "Rename";
            };
          };

          diagnostic = {
            "<leader>d" = "open_float";
            "<leader>j" = "goto_next";
            "<leader>k" = "goto_prev";
          };
        };
      };

      toggleterm = {
        enable = true;
        settings = {
          direction = "float";
          open_mapping = "[[<A-3>]]";
        };
      };
    };
  };
}
