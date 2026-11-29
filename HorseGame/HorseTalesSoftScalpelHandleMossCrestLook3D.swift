import SceneKit
import UIKit

/// Soft HT SoftScalpelHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScalpelHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJRBlooms(on: root)
        addCJRStems(on: root)
        addCJRLeaves(on: root)
        addCJRBees(on: root)
        addCJRDew(on: root)
        addCJRGrass(on: root)
        addCJRButterfly(on: root)
        addCJRStone(on: root)
        addCJRSoil(on: root)
        addCJRCloth(on: root)
        addCJRBase(on: root)
        addCJRShadow(on: root)
        polishSoftScalpelHandleMossCrestMaterials(on: root)
    }

    private static func addCJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScalpelHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJRStems(on root: SCNNode) {
        if root.childNode(withName: "htCJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScalpelHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScalpelHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJRBees(on root: SCNNode) {
        if root.childNode(withName: "htCJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScalpelHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJRDew(on root: SCNNode) {
        if root.childNode(withName: "htCJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScalpelHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScalpelHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScalpelHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJRStone(on root: SCNNode) {
        if root.childNode(withName: "htCJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScalpelHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScalpelHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScalpelHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJRBase(on root: SCNNode) {
        if root.childNode(withName: "htCJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScalpelHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScalpelHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScalpelHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
