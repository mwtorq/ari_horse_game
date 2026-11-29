import SceneKit
import UIKit

/// Soft HT SoftHydrogelPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydrogelPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIPBlooms(on: root)
        addCIPStems(on: root)
        addCIPLeaves(on: root)
        addCIPBees(on: root)
        addCIPDew(on: root)
        addCIPGrass(on: root)
        addCIPButterfly(on: root)
        addCIPStone(on: root)
        addCIPSoil(on: root)
        addCIPCloth(on: root)
        addCIPBase(on: root)
        addCIPShadow(on: root)
        polishSoftHydrogelPadMossCrestMaterials(on: root)
    }

    private static func addCIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydrogelPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIPStems(on root: SCNNode) {
        if root.childNode(withName: "htCIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydrogelPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydrogelPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIPBees(on root: SCNNode) {
        if root.childNode(withName: "htCIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydrogelPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIPDew(on root: SCNNode) {
        if root.childNode(withName: "htCIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydrogelPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydrogelPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydrogelPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIPStone(on root: SCNNode) {
        if root.childNode(withName: "htCIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydrogelPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHydrogelPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHydrogelPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIPBase(on root: SCNNode) {
        if root.childNode(withName: "htCIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHydrogelPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHydrogelPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydrogelPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
