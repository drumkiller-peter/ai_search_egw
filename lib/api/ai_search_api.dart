import 'dart:convert';

import 'package:ai_search/ai_search.dart';
import 'package:ai_search/api/endpoints.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Decodes a free summary quota body; runs in [compute], off the UI isolate.
FreeSummaryQuota _decodeFreeSummaryQuota(String body) =>
    FreeSummaryQuota.fromJson(jsonDecode(body) as Map<String, dynamic>);

class AiSearchApi {
  final Dio _searchClient;

  AiSearchApi(this._searchClient);

  Future<List<SearchFoldersModel>?> getFolders() async {
    try {
      final response = await _searchClient.get(Endpoints.folders);
      if (response.statusCode == 200 && response.data != null) {
        return (response.data as List)
            .map((e) => SearchFoldersModel.fromJson(e))
            .toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<BalanceResponse?> getBalanceInfo() async {
    try {
      final response = await _searchClient.get(
        "${Endpoints.account}/${Endpoints.balance}",
      );
      if (response.statusCode == 200 && response.data != null) {
        return BalanceResponse.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<TransactionsResponseModel?> getTransactions({
    required int limit,
    required int offset,
  }) async {
    try {
      final response = await _searchClient.get(
        "${Endpoints.account}/${Endpoints.transactions}",
        queryParameters: {"limit": limit, "offset": offset},
      );
      if (response.statusCode == 200 && response.data != null) {
        return TransactionsResponseModel.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<ToolsResponseModel?> getTools() async {
    try {
      final response = await _searchClient.get(Endpoints.tools);
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as List;
        final tools = data.map((e) => ToolsModel.fromJson(e)).toList();
        return ToolsResponseModel(tools: tools);
      }
      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> getVersion() async {
    try {
      final response = await _searchClient.get(Endpoints.version);
      if (response.statusCode == 200 && response.data != null) {
        return response.data["version"];
      }
      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<SearchResultsResponseModel?> performGetSearchResults({
    required SearchRequestModel searchRequest,
  }) async {
    try {
      final response = await _searchClient.get(
        Endpoints.search,
        queryParameters: {
          "query": searchRequest.query,
          "publications": searchRequest.filter?.publications,
          "tags": searchRequest.filter?.tags,
          "limit": searchRequest.filter?.limit,
          "startDate": searchRequest.filter?.startDate,
          "endDate": searchRequest.filter?.endDate,
        },
      );

      return SearchResultsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<SearchResultsResponseModel?> performAIPostRequestSearch({
    required AISearchRequestModel searchRequest,
  }) async {
    try {
      final response = await _searchClient.post(
        Endpoints.search,
        data: searchRequest.toJson(),
      );

      return SearchResultsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  /// Generates a summary for the saved search [chatId] with [toolId].
  ///
  /// Set [regenerationOnly] when the action was shown as a free regeneration:
  /// the server then refuses (409) rather than use a daily slot.
  ///
  /// Throws [SummaryDeniedException] when the server refuses before writing
  /// (402 credits needed, 409 cost changed, 429 free allowance used up or
  /// busy); any other failure is rethrown as a [DioException].
  Future<AISummaryResponse?> getSummary({
    String? summaryId,
    required String toolId,
    required String chatId,
    bool regenerationOnly = false,
  }) async {
    try {
      final response = await _searchClient.post(
        '${Endpoints.history}/$chatId/${Endpoints.summary}',
        data: {
          "toolId": toolId,
          "summaryId": summaryId,
          if (regenerationOnly) "regenerationOnly": true,
        },
      );

      return AISummaryResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw SummaryDeniedException.fromDioException(e) ?? _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  /// The signed-in account's free summary allowance:
  /// `GET account/free-summary-quota`.
  ///
  /// Pass both [searchId] and [toolId] to also get the free regenerations left
  /// for that saved search and tool; with either missing, neither is sent.
  /// The body is decoded off the UI isolate.
  Future<FreeSummaryQuota?> getFreeSummaryQuota({
    String? searchId,
    String? toolId,
  }) async {
    try {
      final scoped =
          (searchId?.isNotEmpty ?? false) && (toolId?.isNotEmpty ?? false);
      final response = await _searchClient.get<String>(
        "${Endpoints.account}/${Endpoints.freeSummaryQuota}",
        queryParameters: scoped
            ? {"searchId": searchId, "toolId": toolId}
            : null,
        options: Options(responseType: ResponseType.plain),
      );
      final body = response.data;
      if (!_isSuccess(response.statusCode) || body == null || body.isEmpty) {
        return null;
      }
      return await compute(_decodeFreeSummaryQuota, body);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<SearchResultsResponseModel?> getHistoryItem({
    required String chatId,
  }) async {
    try {
      final response = await _searchClient.get("${Endpoints.history}/$chatId");
      return SearchResultsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<SearchResultsResponseModel?> getSearchResults({
    required SearchRequestModel searchRequest,
  }) async {
    try {
      final response = await _searchClient.post(
        Endpoints.search,
        data: searchRequest.toJson(),
      );
      return SearchResultsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<ChatHistoryResponseModel?> getChatHistory({
    required int limit,
    int? offset,
    String? searchQuery,
  }) async {
    try {
      final response = await _searchClient.get(
        Endpoints.history,
        queryParameters: {"limit": limit, "offset": offset},
      );

      if (response.statusCode == 200) {
        return ChatHistoryResponseModel.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  /// Deletes one AI search from the account's history.
  /// `DELETE search-history/{chatId}`. Throws on failure.
  Future<bool> deleteHistoryItem({required String chatId}) async {
    try {
      final response = await _searchClient.delete(
        "${Endpoints.history}/$chatId",
      );
      return _isSuccess(response.statusCode);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  /// Deletes the account's whole AI search history.
  /// `DELETE search-history`. Throws on failure.
  Future<bool> clearChatHistory() async {
    try {
      final response = await _searchClient.delete(Endpoints.history);
      return _isSuccess(response.statusCode);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  static bool _isSuccess(int? statusCode) =>
      statusCode != null && statusCode >= 200 && statusCode < 300;

  DioException _handleDioError(DioException e) {
    return e;
  }
}
