//
//  ClickStreamCourierConstraints.swift
//  Clickstream
//
//  Created by Luqman Fauzi on 18/11/25.
//  Copyright © 2025 Gojek. All rights reserved.
//

import Foundation

/// Courier-based Clickstream constraints where it contains the same properties as `ClickstreamConstraints` except following:
/// - maxConnectionRetries
/// - maxConnectionRetryInterval
/// - maxRetryIntervalPostPrematureDisconnection
/// - maxRetriesPostPrematureDisconnection
/// - maxPingInterval: TimeInterval
public struct ClickstreamCourierConstraints: ClickstreamConstraintsContract, Decodable {

    /// This array holds all priority configs.
    private(set) var priorities: [Priority]

    /// This is flag which determines whether the contained events be flushed when the app moves to background.
    private(set) var flushOnBackground: Bool

    /// Wait time for the connection termination
    private(set) var connectionTerminationTimerWaitTime: TimeInterval

    // Max retry interval for timing out a batch
    private(set) var maxRequestAckTimeout: TimeInterval

    /// Max retries allowed per batch
    private(set) var maxRetriesPerBatch: Int
    
    // Max retry cache size on disk and memory
    private(set) var maxRetryCacheSize: Int
    
    // Connection retry duration
    private(set) var connectionRetryDuration: TimeInterval

    // Batch timestamp update crash-fix
    private(set) var batchTimestampUpdateCrashFix: Bool
    
    /// This is flag which determines whether the contained events be flushed when the app is launched for the first time by the user
    var flushOnAppLaunch: Bool

    /// This is flag which determines whether the contained events be sent when the device's battery is more than it
    var minBatteryLevelPercent: Float
    
    /// This is to configure time to live for events
    var time_to_live: EventExpirationConfig?

    public init(priorities: [Priority] = [Priority()],
                flushOnBackground: Bool = true,
                connectionTerminationTimerWaitTime: TimeInterval = 8,
                maxRequestAckTimeout: TimeInterval = 6,
                maxRetriesPerBatch: Int = 20,
                maxRetryCacheSize: Int = 5000000,
                connectionRetryDuration: TimeInterval = 3,
                batchTimestampUpdateCrashFix: Bool = false,
                flushOnAppLaunch: Bool = false,
                minBatteryLevelPercent: Float = 10,
                expirationConfig: EventExpirationConfig? = nil
    ) {
        self.priorities = priorities
        self.flushOnBackground = flushOnBackground
        self.connectionTerminationTimerWaitTime = connectionTerminationTimerWaitTime
        self.maxRequestAckTimeout = maxRequestAckTimeout
        self.maxRetriesPerBatch = maxRetriesPerBatch
        self.maxRetryCacheSize = maxRetryCacheSize
        self.connectionRetryDuration = connectionRetryDuration
        self.batchTimestampUpdateCrashFix = batchTimestampUpdateCrashFix
        self.flushOnAppLaunch = flushOnAppLaunch
        self.minBatteryLevelPercent = minBatteryLevelPercent
        self.time_to_live = expirationConfig
    }

    enum CodingKeys: String, CodingKey {
        case priorities
        case flushOnBackground
        case connectionTerminationTimerWaitTime
        case maxRequestAckTimeout
        case maxRetriesPerBatch
        case maxRetryCacheSize
        case connectionRetryDuration
        case batchTimestampUpdateCrashFix
        case flushOnAppLaunch
        case minBatteryLevelPercent
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        priorities = try container.decodeIfPresent([Priority].self, forKey: .priorities) ?? [Priority()]
        flushOnBackground = try container.decodeIfPresent(Bool.self, forKey: .flushOnBackground) ?? true
        connectionTerminationTimerWaitTime = try container.decodeIfPresent(TimeInterval.self, forKey: .connectionTerminationTimerWaitTime) ?? 8
        maxRequestAckTimeout = try container.decodeIfPresent(TimeInterval.self, forKey: .maxRequestAckTimeout) ?? 6
        maxRetriesPerBatch = try container.decodeIfPresent(Int.self, forKey: .maxRetriesPerBatch) ?? 20
        maxRetryCacheSize = try container.decodeIfPresent(Int.self, forKey: .maxRetryCacheSize) ?? 5000000
        connectionRetryDuration = try container.decodeIfPresent(TimeInterval.self, forKey: .connectionRetryDuration) ?? 3
        batchTimestampUpdateCrashFix = try container.decodeIfPresent(Bool.self, forKey: .batchTimestampUpdateCrashFix) ?? false
        flushOnAppLaunch = try container.decodeIfPresent(Bool.self, forKey: .flushOnAppLaunch) ?? false
        minBatteryLevelPercent = try container.decodeIfPresent(Float.self, forKey: .minBatteryLevelPercent) ?? 10
    }
}


public struct EventExpirationConfig: Decodable {
    /// Whether TTL is enabled globally
    let isTTLEnabled: Bool
    /// Default expiry in days when an event type isn't specified
    let defaultExpiryDays: Int
    /// Minimum allowed expiry in days
    let minimumExpiryDays: Int
    /// Per-event TTL overrides (in days)
    let eventsTTL: [String: Int]
    /// Whether periodic TTL cleanup is enabled
    let isTTLCleanupEnabled: Bool
    /// Cleanup interval in minutes
    let ttlCleanupIntervalInMin: Int
    /// Backoff policy for periodic cleanup
    let ttlPeriodicBackOffPolicy: String
    /// Backoff delay in minutes
    let ttlPeriodicBackOffDelayInMin: Int

    enum CodingKeys: String, CodingKey {
        case isTTLEnabled = "is_ttl_enabled"
        case defaultExpiryDays = "default_expiry_days"
        case minimumExpiryDays = "minimum_expiry_days"
        case eventsTTL = "events_ttl"
        case isTTLCleanupEnabled = "is_ttl_cleanup_enabled"
        case ttlCleanupIntervalInMin = "ttl_cleanup_interval_in_min"
        case ttlPeriodicBackOffPolicy = "ttl_periodic_backOff_policy"
        case ttlPeriodicBackOffDelayInMin = "ttl_periodic_backOff_delay_in_min"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        isTTLEnabled = try container.decodeIfPresent(Bool.self, forKey: .isTTLEnabled) ?? false
        defaultExpiryDays = try container.decodeIfPresent(Int.self, forKey: .defaultExpiryDays) ?? 180
        minimumExpiryDays = try container.decodeIfPresent(Int.self, forKey: .minimumExpiryDays) ?? 2
        eventsTTL = try container.decodeIfPresent([String: Int].self, forKey: .eventsTTL) ?? [:]
        isTTLCleanupEnabled = try container.decodeIfPresent(Bool.self, forKey: .isTTLCleanupEnabled) ?? false
        ttlCleanupIntervalInMin = try container.decodeIfPresent(Int.self, forKey: .ttlCleanupIntervalInMin) ?? 60
        ttlPeriodicBackOffPolicy = try container.decodeIfPresent(String.self, forKey: .ttlPeriodicBackOffPolicy) ?? "NONE"
        ttlPeriodicBackOffDelayInMin = try container.decodeIfPresent(Int.self, forKey: .ttlPeriodicBackOffDelayInMin) ?? 0
    }
}
