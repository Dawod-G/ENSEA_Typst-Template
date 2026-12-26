# ENSEA - Typst Template (unofficial)
<p align="center"> <img src="typst-banner.png"> </p>
  
Custom templates for documents made at ENSEA, in French or English (`lang: "fr"` or `lang: "en"`).

**The reports shown below are fictional examples:** the people, the company, the measurements and the results are invented.

## Lab template: for lab reports (v0.3.0)

[Typst Universe](https://typst.app/universe/package/volt-lab-ensea) \
[README](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-lab-ensea/0.3.0/README.md)

<p align="center">
  <img src="volt-lab-ensea/0.3.0/thumbnail/thumbnail-lab-1.png" width="250" />
  <img src="volt-lab-ensea/0.3.0/thumbnail/thumbnail-lab-2.png" width="250" />
</p>

## Internship template: for internship reports (v0.3.0)

[Typst Universe](https://typst.app/universe/package/volt-internship-ensea) \
[README](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/volt-internship-ensea/0.3.0/README.md)

<p align="center">
  <img src="volt-internship-ensea/0.3.0/thumbnail/thumbnail-internship-1.png" width="250" />
  <img src="volt-internship-ensea/0.3.0/thumbnail/thumbnail-internship-2.png" width="250" />
  <br/>
  <img src="volt-internship-ensea/0.3.0/thumbnail/thumbnail-internship-3.png" width="250" />
  <img src="volt-internship-ensea/0.3.0/thumbnail/thumbnail-internship-4.png" width="250" />
  <br/>
  <img src="volt-internship-ensea/0.3.0/thumbnail/thumbnail-internship-5.png" width="250" />
  <img src="volt-internship-ensea/0.3.0/thumbnail/thumbnail-internship-6.png" width="250" />
</p>

## Changelog

See [CHANGELOG.md](CHANGELOG.md) (in French).

## Releasing a new version

1. Copy the latest version folder (e.g. `volt-internship-ensea/0.3.0`) to the new version number.
2. Bump the version in `typst.toml`, the `@preview` imports of `template/` and the README links.
   Check [Typst Universe](https://typst.app/universe/) for new versions of the packages used (`glossy`, `hydra`, and `subpar` in the README and the tests): Dependabot does not cover them.
3. Make the changes and describe them in `CHANGELOG.md`, under the new version marked "Non publié".
   The thumbnails are regenerated from the example by the `maintain-main` workflow on every push to `main` (versions without a tag only), or by hand with `scripts/thumbnails.sh volt-internship-ensea/0.3.0` (pages listed in the script).
4. Submit the folder, without `tests/`, to [typst/packages](https://github.com/typst/packages).
5. Once it is published, replace "Non publié" with the date of the merge in `CHANGELOG.md`, and `HEAD` with the new tag in the comparison link at the end of that file. Commit, then tag this commit of `main`:
   `git tag -a volt-internship-ensea/v0.3.0 -m "volt-internship-ensea 0.3.0 (published on Typst Universe)"`, then `git push origin main --tags`.

## Contributions

If you find any issues or have suggestions for improvements, feel free to open an issue or submit a pull request. 

## License

The Typst template is licensed under the [MIT license](https://github.com/Dawod-G/ENSEA_Typst-Template/blob/main/LICENSE.md). This license does not apply to the ENSEA logo or associated image files, which remain the property of ENSEA.
