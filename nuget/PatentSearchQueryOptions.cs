using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.PatentSearch
{
    /// <summary>
    /// Query options for the Patent Search API
    /// </summary>
    public class PatentSearchQueryOptions
    {
        /// <summary>
        /// Keywords that must all appear in the title or abstract
        /// </summary>
        [JsonProperty("q")]
        public string Q { get; set; }

        /// <summary>
        /// Owner (company) name, for example Toyota or International Business Machines
        /// </summary>
        [JsonProperty("assignee")]
        public string Assignee { get; set; }

        /// <summary>
        /// Inventor's first and last name
        /// </summary>
        [JsonProperty("inventor")]
        public string Inventor { get; set; }

        /// <summary>
        /// CPC subclass (H01M) or main group (H01M10)
        /// </summary>
        [JsonProperty("cpc")]
        public string Cpc { get; set; }

        /// <summary>
        /// Only patents granted in or after this year
        /// </summary>
        [JsonProperty("yearFrom")]
        public int? YearFrom { get; set; }

        /// <summary>
        /// Only patents granted in or before this year
        /// </summary>
        [JsonProperty("yearTo")]
        public int? YearTo { get; set; }

        /// <summary>
        /// Results per page, 1-25 (10 when omitted); free plans get up to 5
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }

        /// <summary>
        /// Page number, starting at 1
        /// </summary>
        [JsonProperty("page")]
        public int? Page { get; set; }
    }
}
