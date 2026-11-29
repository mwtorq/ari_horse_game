import SceneKit
import UIKit

/// Soft HT SoftSandingBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandingBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTWBlooms(on: root)
        addCTWStems(on: root)
        addCTWLeaves(on: root)
        addCTWBees(on: root)
        addCTWDew(on: root)
        addCTWGrass(on: root)
        addCTWButterfly(on: root)
        addCTWStone(on: root)
        addCTWSoil(on: root)
        addCTWCloth(on: root)
        addCTWBase(on: root)
        addCTWShadow(on: root)
        polishSoftSandingBlockMossCrestMaterials(on: root)
    }

    private static func addCTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandingBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTWStems(on root: SCNNode) {
        if root.childNode(withName: "htCTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandingBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandingBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTWBees(on root: SCNNode) {
        if root.childNode(withName: "htCTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandingBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTWDew(on root: SCNNode) {
        if root.childNode(withName: "htCTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandingBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandingBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandingBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTWStone(on root: SCNNode) {
        if root.childNode(withName: "htCTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandingBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSandingBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSandingBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTWBase(on root: SCNNode) {
        if root.childNode(withName: "htCTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSandingBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSandingBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandingBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
