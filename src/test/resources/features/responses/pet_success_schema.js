{
  id: "#number",
  category: {
    id: '#number',
    name: "#string"
  },
  name: "#string",
  photoUrls: [
    "#string"
  ],

  //Tags mas flexible, no pedira exactamente 2 ids
  //tags: '#[] { id: "#number", name: "#string" }',

  tags: [
    {
      id: "#number",
      name: "#string"
    },
    {
      id: "#number",
      name: "#string"
    }
  ],
  status: "#string"
}