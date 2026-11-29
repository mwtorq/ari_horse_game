import SceneKit
import UIKit

/// Soft HT wind chime accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWindChimeLook3D {

    static func applyAll(on root: SCNNode) {
        addTubes(on: root)
        addDisk(on: root)
        addClapper(on: root)
        addStrings(on: root)
        addHook(on: root)
        addSail(on: root)
        addBeads(on: root)
        addBranch(on: root)
        addBell(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishWindChimeMaterials(on: root)
    }

    private static func addTubes(on root: SCNNode) {
        if root.childNode(withName: "htChimeTubes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeTubes"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let t = GeometryKit3D.windChimeTube(index: i)
            t.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 1.6 - Float(i) * 0.05, p.z - 0.8)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addDisk(on root: SCNNode) {
        if root.childNode(withName: "htChimeDisk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeDisk"
        let p = WorldCoords3D.place(.house)
        let d = GeometryKit3D.windChimeDisk()
        d.position = SCNVector3(p.x + 0.66, 2.0, p.z - 0.8)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addClapper(on root: SCNNode) {
        if root.childNode(withName: "htChimeClapper", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeClapper"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.windChimeClapper()
        c.position = SCNVector3(p.x + 0.66, 1.5, p.z - 0.8)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addStrings(on root: SCNNode) {
        if root.childNode(withName: "htChimeStrings", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeStrings"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let s = GeometryKit3D.windChimeString(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 1.85, p.z - 0.8)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htChimeHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeHook"
        let p = WorldCoords3D.place(.house)
        let h = GeometryKit3D.windChimeHook()
        h.position = SCNVector3(p.x + 0.66, 2.15, p.z - 0.8)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addSail(on root: SCNNode) {
        if root.childNode(withName: "htChimeSail", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeSail"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.windChimeSail()
        s.position = SCNVector3(p.x + 0.66, 1.2, p.z - 0.8)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addBeads(on root: SCNNode) {
        if root.childNode(withName: "htChimeBeads", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeBeads"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let b = GeometryKit3D.windChimeBead(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 1.35, p.z - 0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addBranch(on root: SCNNode) {
        if root.childNode(withName: "htChimeBranch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeBranch"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.windChimeBranch()
        b.position = SCNVector3(p.x + 0.66, 2.2, p.z - 0.8)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addBell(on root: SCNNode) {
        if root.childNode(withName: "htChimeBell", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeBell"
        let p = WorldCoords3D.place(.house)
        let bell = GeometryKit3D.windChimeBell()
        bell.position = SCNVector3(p.x + 0.9, 1.55, p.z - 0.8)
        group.addChildNode(bell); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htChimePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimePath"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.windChimePath(index: i)
            s.position = SCNVector3(p.x + 0.4 + Float(i) * 0.4, 0, p.z - 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htChimeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.windChimeBase()
        b.position = SCNVector3(p.x + 0.66, 0, p.z - 0.8)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htChimeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChimeShadow"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.windChimeShadow()
        s.position = SCNVector3(p.x + 0.66, 0.01, p.z - 0.8)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishWindChimeMaterials(on root: SCNNode) {
        let prefixes = ["htChime"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.5 }
                mat.metalness.contents = 0.35
            }
        }
    }
}
