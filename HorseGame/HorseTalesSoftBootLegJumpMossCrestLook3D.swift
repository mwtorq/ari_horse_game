import SceneKit
import UIKit

/// Soft HT SoftBootLegJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSTBlooms(on: root)
        addHSTStems(on: root)
        addHSTLeaves(on: root)
        addHSTBees(on: root)
        addHSTDew(on: root)
        addHSTGrass(on: root)
        addHSTButterfly(on: root)
        addHSTStone(on: root)
        addHSTSoil(on: root)
        addHSTCloth(on: root)
        addHSTBase(on: root)
        addHSTShadow(on: root)
        polishSoftBootLegJumpMossCrestMaterials(on: root)
    }

    private static func addHSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSTStems(on root: SCNNode) {
        if root.childNode(withName: "htHSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSTBees(on root: SCNNode) {
        if root.childNode(withName: "htHSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSTDew(on root: SCNNode) {
        if root.childNode(withName: "htHSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSTStone(on root: SCNNode) {
        if root.childNode(withName: "htHSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSTBase(on root: SCNNode) {
        if root.childNode(withName: "htHSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
