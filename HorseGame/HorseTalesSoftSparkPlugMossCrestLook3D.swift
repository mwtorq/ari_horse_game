import SceneKit
import UIKit

/// Soft HT SoftSparkPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparkPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRBBlooms(on: root)
        addCRBStems(on: root)
        addCRBLeaves(on: root)
        addCRBBees(on: root)
        addCRBDew(on: root)
        addCRBGrass(on: root)
        addCRBButterfly(on: root)
        addCRBStone(on: root)
        addCRBSoil(on: root)
        addCRBCloth(on: root)
        addCRBBase(on: root)
        addCRBShadow(on: root)
        polishSoftSparkPlugMossCrestMaterials(on: root)
    }

    private static func addCRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparkPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRBStems(on root: SCNNode) {
        if root.childNode(withName: "htCRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparkPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparkPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRBBees(on root: SCNNode) {
        if root.childNode(withName: "htCRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparkPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRBDew(on root: SCNNode) {
        if root.childNode(withName: "htCRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparkPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparkPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparkPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRBStone(on root: SCNNode) {
        if root.childNode(withName: "htCRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparkPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRBBase(on root: SCNNode) {
        if root.childNode(withName: "htCRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparkPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
