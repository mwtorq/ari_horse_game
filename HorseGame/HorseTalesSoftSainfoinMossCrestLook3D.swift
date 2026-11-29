import SceneKit
import UIKit

/// Soft HT SoftSainfoinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSainfoinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFkxBlooms(on: root)
        addFkxStems(on: root)
        addFkxLeaves(on: root)
        addFkxBees(on: root)
        addFkxDew(on: root)
        addFkxGrass(on: root)
        addFkxButterfly(on: root)
        addFkxStone(on: root)
        addFkxSoil(on: root)
        addFkxCloth(on: root)
        addFkxBase(on: root)
        addFkxShadow(on: root)
        polishSoftSainfoinMossCrestMaterials(on: root)
    }

    private static func addFkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSainfoinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkxStems(on root: SCNNode) {
        if root.childNode(withName: "htFkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSainfoinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSainfoinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFkxBees(on root: SCNNode) {
        if root.childNode(withName: "htFkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSainfoinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkxDew(on root: SCNNode) {
        if root.childNode(withName: "htFkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSainfoinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htFkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSainfoinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSainfoinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkxStone(on root: SCNNode) {
        if root.childNode(withName: "htFkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSainfoinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htFkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSainfoinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htFkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSainfoinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkxBase(on root: SCNNode) {
        if root.childNode(withName: "htFkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSainfoinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htFkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSainfoinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSainfoinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
