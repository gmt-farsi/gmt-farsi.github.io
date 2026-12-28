# Contributing to GMT-Farsi

Thank you for contributing to **GMT-Farsi**. Please follow our core scientific integrity rules:

1. **No fabricated data**: Every map must be generated from documented, legally accessible numerical datasets with full provenance, DOI, and license recorded in `dataset_registry/dataset_registry.json`.
2. **Respect licenses**: Never copy code verbatim from `CC-BY-NC` or unlicensed external repositories; write clean-room GMT 6 Modern Mode / PyGMT implementations.
3. **Visual QA**: Execute your script end-to-end and visually inspect the generated figure for label overlaps, fault hanging-wall orientation, units, uncertainty masks, and Persian ZWNJ/RTL rendering.
4. **Automated checks**: Ensure `pytest -q tests/` and `mkdocs build --strict` pass before opening a pull request.
