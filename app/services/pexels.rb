class Pexels
  include HTTParty
  base_uri "https://api.pexels.com/"
  debug_output

  def initialize
    @options = {
      query: {
        per_page: 2
      },
      headers: {
        Authorization: ENV["PEXELS_API_KEY"]
      }
    }
  end
  def collection(index)
    self.class.get("/v1/collections/#{index}", @options)
  end
  def images(api_result)
    api_result.media.map { | photo | photo.url }
  end
end
