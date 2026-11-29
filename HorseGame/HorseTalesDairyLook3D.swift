import SceneKit
import UIKit

/// Soft HT dairy accents at barn — milk cans, parlor rail, cream separator, cheese press, churn.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDairyLook3D {

    static func applyAll(on root: SCNNode) {
        addMilkCanRow(on: root)
        addParlorRail(on: root)
        addCreamSeparator(on: root)
        addCheesePress(on: root)
        addButterChurn(on: root)
        addCoolingTrough(on: root)
        addDairyStool(on: root)
        addWashSink(on: root)
        polishDairyMaterials(on: root)
    }

    // MARK: - Milk cans

    /// Soft milk can row.
    private static func addMilkCanRow(on root: SCNNode) {
        if root.childNode(withName: "htMilkCanRow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMilkCanRow"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let can = GeometryKit3D.milkCan()
            can.position = SCNVector3(p.x - 6.0 + Float(i) * 0.55, 0, p.z + 5.0)
            group.addChildNode(can)
        }
        root.addChildNode(group)
    }

    // MARK: - Parlor rail

    /// Soft milking parlor rail.
    private static func addParlorRail(on root: SCNNode) {
        if root.childNode(withName: "htParlorRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htParlorRail"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let bay = GeometryKit3D.splitRailBay(width: 1.8)
            bay.position = SCNVector3(p.x - 5.5 + Float(i) * 2.0, 0, p.z + 6.0)
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Separator

    /// Soft cream separator.
    private static func addCreamSeparator(on root: SCNNode) {
        if root.childNode(withName: "htCreamSep", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCreamSep"
        let p = WorldCoords3D.place(.barn)
        let sep = GeometryKit3D.creamSeparator()
        sep.position = SCNVector3(p.x - 7.0, 0, p.z + 4.5)
        group.addChildNode(sep)
        root.addChildNode(group)
    }

    // MARK: - Cheese press

    /// Soft cheese press.
    private static func addCheesePress(on root: SCNNode) {
        if root.childNode(withName: "htCheesePress", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCheesePress"
        let p = WorldCoords3D.place(.barn)
        let press = GeometryKit3D.cheesePress()
        press.position = SCNVector3(p.x - 8.0, 0, p.z + 5.5)
        group.addChildNode(press)
        root.addChildNode(group)
    }

    // MARK: - Churn

    /// Soft butter churn.
    private static func addButterChurn(on root: SCNNode) {
        if root.childNode(withName: "htButterChurn", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htButterChurn"
        let p = WorldCoords3D.place(.barn)
        let churn = GeometryKit3D.butterChurn()
        churn.position = SCNVector3(p.x - 7.5, 0, p.z + 3.5)
        group.addChildNode(churn)
        root.addChildNode(group)
    }

    // MARK: - Cooling trough

    /// Soft milk cooling trough.
    private static func addCoolingTrough(on root: SCNNode) {
        if root.childNode(withName: "htCoolTrough", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoolTrough"
        let p = WorldCoords3D.place(.barn)
        let trough = GeometryKit3D.waterTrough()
        trough.position = SCNVector3(p.x - 4.0, 0, p.z + 4.2)
        group.addChildNode(trough)
        root.addChildNode(group)
    }

    // MARK: - Stool

    /// Soft milking stool.
    private static func addDairyStool(on root: SCNNode) {
        if root.childNode(withName: "htDairyStool", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDairyStool"
        let p = WorldCoords3D.place(.barn)
        let stool = GeometryKit3D.milkingStool()
        stool.position = SCNVector3(p.x - 5.0, 0, p.z + 5.2)
        group.addChildNode(stool)
        root.addChildNode(group)
    }

    // MARK: - Wash sink

    /// Soft dairy wash sink.
    private static func addWashSink(on root: SCNNode) {
        if root.childNode(withName: "htDairySink", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDairySink"
        let p = WorldCoords3D.place(.barn)
        let sink = GeometryKit3D.dairyWashSink()
        sink.position = SCNVector3(p.x - 8.5, 0, p.z + 4.0)
        group.addChildNode(sink)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft satin metal cans + dry wood — cool dairy neutrals.
    private static func polishDairyMaterials(on root: SCNNode) {
        let names = [
            "htMilkCanRow", "htParlorRail", "htCreamSep", "htCheesePress",
            "htButterChurn", "htCoolTrough", "htDairyStool", "htDairySink",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("metal") || n.contains("can") || n.contains("sep") || n.contains("sink") {
                        mat.roughness.contents = NSNumber(value: 0.4)
                        mat.metalness.contents = NSNumber(value: 0.5)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
