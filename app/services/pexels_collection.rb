class PexelsCollection
  include HTTParty
  base_uri "https://api.pexels.com/"
  debug_output

  def initialize
    @options = { query: { per_page: 2 } }
    @headers = { "Authorization" => ENV["PEXELS_API_KEY"] }
  end
  def media(index)
    self.class.get("/v1/collections/#{index}", headers: @headers)
  end
end
