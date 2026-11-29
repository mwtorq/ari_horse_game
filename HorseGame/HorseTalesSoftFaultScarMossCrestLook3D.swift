import SceneKit
import UIKit

/// Soft HT SoftFaultScarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaultScarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDyeBlooms(on: root)
        addDyeStems(on: root)
        addDyeLeaves(on: root)
        addDyeBees(on: root)
        addDyeDew(on: root)
        addDyeGrass(on: root)
        addDyeButterfly(on: root)
        addDyeStone(on: root)
        addDyeSoil(on: root)
        addDyeCloth(on: root)
        addDyeBase(on: root)
        addDyeShadow(on: root)
        polishSoftFaultScarMossCrestMaterials(on: root)
    }

    private static func addDyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaultScarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyeStems(on root: SCNNode) {
        if root.childNode(withName: "htDyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaultScarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaultScarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDyeBees(on root: SCNNode) {
        if root.childNode(withName: "htDyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaultScarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyeDew(on root: SCNNode) {
        if root.childNode(withName: "htDyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaultScarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htDyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaultScarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaultScarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyeStone(on root: SCNNode) {
        if root.childNode(withName: "htDyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaultScarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htDyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaultScarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htDyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaultScarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyeBase(on root: SCNNode) {
        if root.childNode(withName: "htDyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaultScarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htDyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaultScarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaultScarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
