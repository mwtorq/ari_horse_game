import SceneKit
import UIKit

/// Soft HT SoftMayBlossomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMayBlossomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbjBlooms(on: root)
        addUbjStems(on: root)
        addUbjLeaves(on: root)
        addUbjBees(on: root)
        addUbjDew(on: root)
        addUbjGrass(on: root)
        addUbjButterfly(on: root)
        addUbjStone(on: root)
        addUbjSoil(on: root)
        addUbjCloth(on: root)
        addUbjBase(on: root)
        addUbjShadow(on: root)
        polishSoftMayBlossomMossCrestMaterials(on: root)
    }

    private static func addUbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMayBlossomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbjStems(on root: SCNNode) {
        if root.childNode(withName: "htUbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMayBlossomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMayBlossomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbjBees(on root: SCNNode) {
        if root.childNode(withName: "htUbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMayBlossomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbjDew(on root: SCNNode) {
        if root.childNode(withName: "htUbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMayBlossomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMayBlossomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMayBlossomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbjStone(on root: SCNNode) {
        if root.childNode(withName: "htUbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMayBlossomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMayBlossomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMayBlossomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbjBase(on root: SCNNode) {
        if root.childNode(withName: "htUbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMayBlossomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMayBlossomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMayBlossomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
