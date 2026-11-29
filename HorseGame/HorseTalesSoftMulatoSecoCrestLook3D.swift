import SceneKit
import UIKit

/// Soft HT SoftMulatoSecoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulatoSecoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMutBlooms(on: root)
        addMutStems(on: root)
        addMutLeaves(on: root)
        addMutBees(on: root)
        addMutDew(on: root)
        addMutGrass(on: root)
        addMutButterfly(on: root)
        addMutStone(on: root)
        addMutSoil(on: root)
        addMutCloth(on: root)
        addMutBase(on: root)
        addMutShadow(on: root)
        polishSoftMulatoSecoCrestMaterials(on: root)
    }

    private static func addMutBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMutBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulatoSecoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMutStems(on root: SCNNode) {
        if root.childNode(withName: "htMutStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulatoSecoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMutLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMutLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulatoSecoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMutBees(on root: SCNNode) {
        if root.childNode(withName: "htMutBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulatoSecoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMutDew(on root: SCNNode) {
        if root.childNode(withName: "htMutDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulatoSecoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMutGrass(on root: SCNNode) {
        if root.childNode(withName: "htMutGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulatoSecoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMutButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMutButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulatoSecoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMutStone(on root: SCNNode) {
        if root.childNode(withName: "htMutStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulatoSecoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMutSoil(on root: SCNNode) {
        if root.childNode(withName: "htMutSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoSecoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMutCloth(on root: SCNNode) {
        if root.childNode(withName: "htMutCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoSecoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMutBase(on root: SCNNode) {
        if root.childNode(withName: "htMutBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoSecoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMutShadow(on root: SCNNode) {
        if root.childNode(withName: "htMutShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMutShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulatoSecoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulatoSecoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
