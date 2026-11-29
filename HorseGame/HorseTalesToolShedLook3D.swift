import SceneKit
import UIKit

/// Soft HT tool-shed accents near barn — racks, workbench, oil cans, ladder, wheelbarrow.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesToolShedLook3D {

    static func applyAll(on root: SCNNode) {
        addToolRack(on: root)
        addWorkbench(on: root)
        addOilCans(on: root)
        addPegboard(on: root)
        addWheelbarrow(on: root)
        addExtensionLadder(on: root)
        addSawHorse(on: root)
        addNailCaddy(on: root)
        addPaintShelf(on: root)
        addTwineSpool(on: root)
        addBootTray(on: root)
        addSpareHandles(on: root)
        polishToolShedMaterials(on: root)
    }

    private static func addToolRack(on root: SCNNode) {
        if root.childNode(withName: "htToolRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htToolRack"
        let p = WorldCoords3D.place(.barn)
        let rack = GeometryKit3D.ranchToolRack()
        rack.position = SCNVector3(p.x + 5.5, 0, p.z - 7.0)
        group.addChildNode(rack); root.addChildNode(group)
    }

    private static func addWorkbench(on root: SCNNode) {
        if root.childNode(withName: "htToolBench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htToolBench"
        let p = WorldCoords3D.place(.barn)
        let bench = GeometryKit3D.toolWorkbench()
        bench.position = SCNVector3(p.x + 4.0, 0, p.z - 6.5)
        group.addChildNode(bench); root.addChildNode(group)
    }

    private static func addOilCans(on root: SCNNode) {
        if root.childNode(withName: "htOilCans", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOilCans"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let can = GeometryKit3D.oilCan(index: i)
            can.position = SCNVector3(p.x + 3.5 + Float(i) * 0.35, 0.85, p.z - 6.3)
            group.addChildNode(can)
        }
        root.addChildNode(group)
    }

    private static func addPegboard(on root: SCNNode) {
        if root.childNode(withName: "htPegboard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPegboard"
        let p = WorldCoords3D.place(.barn)
        let board = GeometryKit3D.toolPegboard()
        board.position = SCNVector3(p.x + 5.5, 1.4, p.z - 7.5)
        group.addChildNode(board); root.addChildNode(group)
    }

    private static func addWheelbarrow(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelbarrow"
        let p = WorldCoords3D.place(.barn)
        let barrow = GeometryKit3D.ranchWheelbarrow()
        barrow.position = SCNVector3(p.x + 3.0, 0, p.z - 7.5)
        group.addChildNode(barrow); root.addChildNode(group)
    }

    private static func addExtensionLadder(on root: SCNNode) {
        if root.childNode(withName: "htExtLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExtLadder"
        let p = WorldCoords3D.place(.barn)
        let ladder = GeometryKit3D.extensionLadder()
        ladder.position = SCNVector3(p.x + 6.5, 0, p.z - 6.0)
        ladder.eulerAngles.x = -0.12
        group.addChildNode(ladder); root.addChildNode(group)
    }

    private static func addSawHorse(on root: SCNNode) {
        if root.childNode(withName: "htSawHorse", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSawHorse"
        let p = WorldCoords3D.place(.barn)
        let horse = GeometryKit3D.toolSawHorse()
        horse.position = SCNVector3(p.x + 4.5, 0, p.z - 5.5)
        group.addChildNode(horse); root.addChildNode(group)
    }

    private static func addNailCaddy(on root: SCNNode) {
        if root.childNode(withName: "htNailCaddy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNailCaddy"
        let p = WorldCoords3D.place(.barn)
        let caddy = GeometryKit3D.nailCaddy()
        caddy.position = SCNVector3(p.x + 4.2, 0.9, p.z - 6.2)
        group.addChildNode(caddy); root.addChildNode(group)
    }

    private static func addPaintShelf(on root: SCNNode) {
        if root.childNode(withName: "htPaintShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaintShelf"
        let p = WorldCoords3D.place(.barn)
        let shelf = GeometryKit3D.paintCanShelf()
        shelf.position = SCNVector3(p.x + 6.0, 0.9, p.z - 7.2)
        group.addChildNode(shelf); root.addChildNode(group)
    }

    private static func addTwineSpool(on root: SCNNode) {
        if root.childNode(withName: "htTwineSpool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwineSpool"
        let p = WorldCoords3D.place(.barn)
        let spool = GeometryKit3D.twineSpool()
        spool.position = SCNVector3(p.x + 3.8, 0, p.z - 5.8)
        group.addChildNode(spool); root.addChildNode(group)
    }

    private static func addBootTray(on root: SCNNode) {
        if root.childNode(withName: "htBootTray", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBootTray"
        let p = WorldCoords3D.place(.barn)
        let tray = GeometryKit3D.bootMudTray()
        tray.position = SCNVector3(p.x + 5.0, 0, p.z - 5.8)
        group.addChildNode(tray); root.addChildNode(group)
    }

    private static func addSpareHandles(on root: SCNNode) {
        if root.childNode(withName: "htSpareHandles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpareHandles"
        let p = WorldCoords3D.place(.barn)
        let handles = GeometryKit3D.spareToolHandles()
        handles.position = SCNVector3(p.x + 6.2, 0, p.z - 5.5)
        group.addChildNode(handles); root.addChildNode(group)
    }

    private static func polishToolShedMaterials(on root: SCNNode) {
        let names = [
            "htToolRack", "htToolBench", "htOilCans", "htPegboard",
            "htWheelbarrow", "htExtLadder", "htSawHorse", "htNailCaddy",
            "htPaintShelf", "htTwineSpool", "htBootTray", "htSpareHandles",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
