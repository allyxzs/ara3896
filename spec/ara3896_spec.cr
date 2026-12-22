require "./spec_helper"

describe Ara3896 do
  it "calculates the deterministic demo" do
    r = Ara3896.demo
    r[0].should be_close(10450.0, 0.01)
    r[1].should be_close(4.75, 0.01)
    r[2].should be_close(15.7895, 0.01)
    r[3].should be_close(56.0, 0.01)
  end

  it "applies the variant factor" do
    Ara3896.calculate(38.0, 8.0, 275.0, 6.0, 3)[0].should be_close(15152.5, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3896.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3896.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3896::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3896::NAME_PT)
    page.should contain(Ara3896::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara3896::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara3896.grafico_svg.should eq(Ara3896.grafico_svg)
    Ara3896.grafico_svg.should contain("<svg")
  end
end
