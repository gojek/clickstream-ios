//
//  ClickstreamConstraints.swift
//  Clickstream
//
//  Created by Anirudh Vyas on 07/05/20.
//  Copyright © 2020 Gojek. All rights reserved.
//

import Foundation

protocol ClickstreamConstraintsContract {
    
    /// This array holds all priority configs.
    var priorities: [Priority] { get }
    
    /// This is flag which determines whether the contained events be flushed when the app moves to background.
    var flushOnBackground: Bool { get }
    
    /// Wait time for the connection termination
    var connectionTerminationTimerWaitTime: TimeInterval { get }
    
    // Max retry interval for timing out a batch
    var maxRequestAckTimeout: TimeInterval { get }
    
    /// Max retries allowed per batch
    var maxRetriesPerBatch: Int { get }
    
    // Max retry cache size on disk and memory
    var maxRetryCacheSize: Int { get }
    
    // Connection retry duration
    var connectionRetryDuration: TimeInterval { get }
    
    // Batch timestamp update crash-fix
    var batchTimestampUpdateCrashFix: Bool { get }
    
    /// This is flag which determines whether the contained events be flushed when the app is launched for the first time by the user
    var flushOnAppLaunch: Bool { get }
    
    /// This is flag which determines whether the contained events be sent when the device's battery is more than it
    var minBatteryLevelPercent: Float { get }
}

/// Holds the constraints for clickstream.
public struct ClickstreamConstraints: ClickstreamConstraintsContract {
        
    /// Maximum number of retries for connection.
    private(set) var maxConnectionRetries: Int
    
    /// Maximum retry interval between two successive retries (seconds)
    private(set) var maxConnectionRetryInterval: TimeInterval
    
    /// Maximum retry interval post a premature network disconnection (seconds)
    private(set) var maxRetryIntervalPostPrematureDisconnection: TimeInterval
    
    /// Maximum number of retries post a premature network disconnection.
    private(set) var maxRetriesPostPrematureDisconnection: Int
    
    /// Max Ping Interval (seconds)
    private(set) var maxPingInterval: TimeInterval
    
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
    
    /// Returns an instance of ClickstreamConstraints
    public init(maxConnectionRetries: Int = 30, maxConnectionRetryInterval: TimeInterval = 30,
                maxRetryIntervalPostPrematureDisconnection: TimeInterval = 30, maxRetriesPostPrematureDisconnection: Int = 10,
                maxPingInterval: TimeInterval = 15, priorities: [Priority] = [Priority()],
                flushOnBackground: Bool = true, connectionTerminationTimerWaitTime: TimeInterval = 8,
                maxRequestAckTimeout: TimeInterval = 6, maxRetriesPerBatch: Int = 20,
                maxRetryCacheSize: Int = 5000000, connectionRetryDuration: TimeInterval = 3,
                batchTimestampUpdateCrashFix: Bool = false,
                flushOnAppLaunch: Bool = false, minBatteryLevelPercent: Float = 10) {
        
        self.maxConnectionRetries = maxConnectionRetries
        self.maxConnectionRetryInterval = maxConnectionRetryInterval
        self.maxRetryIntervalPostPrematureDisconnection = maxRetryIntervalPostPrematureDisconnection
        self.maxRetriesPostPrematureDisconnection = maxRetriesPostPrematureDisconnection
        self.maxPingInterval = maxPingInterval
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
    }
}

/// This struct will hold the priorities defined in the ClickstreamConstraints.
public struct Priority: Decodable {
    private(set) var priority: Int = 0
    private(set) var identifier: PriorityType = "realTime"
    private(set) var maxBatchSize: Double? = 50000
    private(set) var maxTimeBetweenTwoBatches: TimeInterval? = 10
    private(set) var maxCacheSize: Double? = 5000000
    
    public init(priority: Int = 0, identifier: PriorityType = "realTime", maxBatchSize: Double = 50000,
                maxTimeBetweenTwoBatches: TimeInterval = 10, maxCacheSize: Double = 5000000) {
        self.priority = priority
        self.identifier = identifier
        self.maxBatchSize = maxBatchSize
        self.maxTimeBetweenTwoBatches = maxTimeBetweenTwoBatches
        self.maxCacheSize = maxCacheSize
    }
}

public typealias PriorityType = String
