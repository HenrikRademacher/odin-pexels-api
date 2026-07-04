class Pexels
  include HTTParty
  base_uri "https://api.pexels.com/"
  debug_output

  def collection(index, page)
    options = {
      query: {
        per_page: 20,
        page: page
      },
      headers: {
        Authorization: ENV["PEXELS_API_KEY"]
      }
    }
    Rails.cache.fetch("collection/#{index}/#{page}", expires_in: 60.minutes) do
      self.class.get("/v1/collections/#{index}", options).to_s
    end
  end
  def images(api_result)
    api_result.media.map { | photo | photo.url }
  end
end
