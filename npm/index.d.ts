declare module '@apiverve/patentsearch' {
  export interface patentsearchOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface patentsearchResponse {
    status: string;
    error: string | null;
    data: PatentSearchData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface PatentSearchData {
      query:           Query;
      assigneeMatches: AssigneeMatch[];
      ignoredTerms:    any[];
      total:           number | null;
      page:            number | null;
      limit:           number | null;
      pages:           number | null;
      results:         Result[];
      dataAsOf:        DataAsOf;
  }
  
  interface AssigneeMatch {
      name:    null | string;
      patents: number | null;
  }
  
  interface DataAsOf {
      patents:         Date | null;
      maintenanceFees: Date | null;
  }
  
  interface Query {
      q:        null | string;
      assignee: null | string;
      inventor: null;
      cpc:      null;
      yearFrom: null;
      yearTo:   null;
  }
  
  interface Result {
      patentNumber: null | string;
      title:        null | string;
      grantDate:    Date | null;
      assignee:     Assignee | null;
      primaryCpc:   null | string;
  }
  
  enum Assignee {
      ToyotaJidoshaKabushikiKaisha = "TOYOTA JIDOSHA KABUSHIKI KAISHA",
  }

  export default class patentsearchWrapper {
    constructor(options: patentsearchOptions);

    execute(callback: (error: any, data: patentsearchResponse | null) => void): Promise<patentsearchResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: patentsearchResponse | null) => void): Promise<patentsearchResponse>;
    execute(query?: Record<string, any>): Promise<patentsearchResponse>;
  }
}
