import SceneKit
import UIKit

/// Soft HT map board accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMapBoardLook3D {

    static func applyAll(on root: SCNNode) {
        addBoard(on: root)
        addFrame(on: root)
        addPins(on: root)
        addRibbon(on: root)
        addCompass(on: root)
        addLegend(on: root)
        addPost(on: root)
        addPencil(on: root)
        addNotes(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishMapBoardMaterials(on: root)
    }

    private static func addBoard(on root: SCNNode) {
        if root.childNode(withName: "htMapBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapBoard"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.mapBoardPanel()
        b.position = SCNVector3(p.x + 1.5, 1.2, p.z - 1.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addFrame(on root: SCNNode) {
        if root.childNode(withName: "htMapFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapFrame"
        let p = WorldCoords3D.place(.townPlaza)
        let f = GeometryKit3D.mapBoardFrame()
        f.position = SCNVector3(p.x + 1.5, 1.2, p.z - 1.0)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addPins(on root: SCNNode) {
        if root.childNode(withName: "htMapPins", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapPins"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<5 {
            let pin = GeometryKit3D.mapBoardPin(index: i)
            pin.position = SCNVector3(p.x + 1.2 + Float(i) * 0.15, 1.0 + Float(i % 3) * 0.15, p.z - 0.95)
            group.addChildNode(pin)
        }
        root.addChildNode(group)
    }

    private static func addRibbon(on root: SCNNode) {
        if root.childNode(withName: "htMapRibbon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapRibbon"
        let p = WorldCoords3D.place(.townPlaza)
        let r = GeometryKit3D.mapBoardRibbon()
        r.position = SCNVector3(p.x + 1.5, 1.5, p.z - 0.98)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addCompass(on root: SCNNode) {
        if root.childNode(withName: "htMapCompass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapCompass"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.mapBoardCompass()
        c.position = SCNVector3(p.x + 1.9, 0.9, p.z - 0.95)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addLegend(on root: SCNNode) {
        if root.childNode(withName: "htMapLegend", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapLegend"
        let p = WorldCoords3D.place(.townPlaza)
        let l = GeometryKit3D.mapBoardLegend()
        l.position = SCNVector3(p.x + 1.15, 0.85, p.z - 0.95)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htMapPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapPost"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<2 {
            let post = GeometryKit3D.mapBoardPost(index: i)
            post.position = SCNVector3(p.x + 1.1 + Float(i) * 0.8, 0, p.z - 1.0)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addPencil(on root: SCNNode) {
        if root.childNode(withName: "htMapPencil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapPencil"
        let p = WorldCoords3D.place(.townPlaza)
        let pen = GeometryKit3D.mapBoardPencil()
        pen.position = SCNVector3(p.x + 1.7, 0.05, p.z - 0.7)
        group.addChildNode(pen); root.addChildNode(group)
    }

    private static func addNotes(on root: SCNNode) {
        if root.childNode(withName: "htMapNotes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapNotes"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let n = GeometryKit3D.mapBoardNote(index: i)
            n.position = SCNVector3(p.x + 1.3 + Float(i) * 0.15, 1.35, p.z - 0.95)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htMapPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapPath"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let s = GeometryKit3D.mapBoardPath(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i) * 0.4, 0, p.z - 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htMapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.mapBoardBase()
        b.position = SCNVector3(p.x + 1.5, 0, p.z - 1.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htMapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.mapBoardShadow()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z - 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishMapBoardMaterials(on root: SCNNode) {
        let prefixes = ["htMap"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
