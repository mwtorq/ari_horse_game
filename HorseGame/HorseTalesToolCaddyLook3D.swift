import SceneKit
import UIKit

/// Soft HT ToolCaddy accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesToolCaddyLook3D {

    static func applyAll(on root: SCNNode) {
        addCaddyBody(on: root)
        addCaddyHandle(on: root)
        addCaddyHammer(on: root)
        addCaddyWrench(on: root)
        addCaddyDrivers(on: root)
        addCaddyNails(on: root)
        addCaddyTape(on: root)
        addCaddyCloth(on: root)
        addCaddyPegs(on: root)
        addCaddyLevel(on: root)
        addCaddyBase(on: root)
        addCaddyShadow(on: root)
        polishToolCaddyMaterials(on: root)
    }

    private static func addCaddyBody(on root: SCNNode) {
        if root.childNode(withName: "htCaddyBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyBody"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.toolCaddyBody()
        b.position = SCNVector3(p.x - 0.6, 0.18, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCaddyHandle(on root: SCNNode) {
        if root.childNode(withName: "htCaddyHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.toolCaddyHandle()
        h.position = SCNVector3(p.x - 0.6, 0.32, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addCaddyHammer(on root: SCNNode) {
        if root.childNode(withName: "htCaddyHammer", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyHammer"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.toolCaddyHammer()
        h.position = SCNVector3(p.x - 0.45, 0.25, p.z + 0.45)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addCaddyWrench(on root: SCNNode) {
        if root.childNode(withName: "htCaddyWrench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyWrench"
        let p = WorldCoords3D.place(.barn)
        let w = GeometryKit3D.toolCaddyWrench()
        w.position = SCNVector3(p.x - 0.7, 0.22, p.z + 0.55)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addCaddyDrivers(on root: SCNNode) {
        if root.childNode(withName: "htCaddyDrivers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyDrivers"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let d = GeometryKit3D.toolCaddyScrewdriver(index: i)
            d.position = SCNVector3(p.x - 0.55 + Float(i) * 0.08, 0.28, p.z + 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addCaddyNails(on root: SCNNode) {
        if root.childNode(withName: "htCaddyNails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyNails"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let n = GeometryKit3D.toolCaddyNails(index: i)
            n.position = SCNVector3(p.x - 0.75 + Float(i) * 0.04, 0.15, p.z + 0.4)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    private static func addCaddyTape(on root: SCNNode) {
        if root.childNode(withName: "htCaddyTape", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyTape"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.toolCaddyTape()
        t.position = SCNVector3(p.x - 0.5, 0.2, p.z + 0.6)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addCaddyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCaddyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.toolCaddyCloth()
        c.position = SCNVector3(p.x - 0.6, 0.06, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCaddyPegs(on root: SCNNode) {
        if root.childNode(withName: "htCaddyPegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyPegs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let peg = GeometryKit3D.toolCaddyPeg(index: i)
            peg.position = SCNVector3(p.x - 0.7 + Float(i) * 0.2, 0.25, p.z + 0.6)
            group.addChildNode(peg)
        }
        root.addChildNode(group)
    }

    private static func addCaddyLevel(on root: SCNNode) {
        if root.childNode(withName: "htCaddyLevel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyLevel"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.toolCaddyLevel()
        l.position = SCNVector3(p.x - 0.4, 0.15, p.z + 0.55)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addCaddyBase(on root: SCNNode) {
        if root.childNode(withName: "htCaddyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.toolCaddyBase()
        b.position = SCNVector3(p.x - 0.6, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCaddyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCaddyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaddyShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.toolCaddyShadow()
        sh.position = SCNVector3(p.x - 0.6, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishToolCaddyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
