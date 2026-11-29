import SceneKit
import UIKit

/// Soft HT SoftGrainDryerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainDryerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGULBlooms(on: root)
        addGULStems(on: root)
        addGULLeaves(on: root)
        addGULBees(on: root)
        addGULDew(on: root)
        addGULGrass(on: root)
        addGULButterfly(on: root)
        addGULStone(on: root)
        addGULSoil(on: root)
        addGULCloth(on: root)
        addGULBase(on: root)
        addGULShadow(on: root)
        polishSoftGrainDryerMossCrestMaterials(on: root)
    }

    private static func addGULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainDryerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGULStems(on root: SCNNode) {
        if root.childNode(withName: "htGULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainDryerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainDryerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGULBees(on root: SCNNode) {
        if root.childNode(withName: "htGULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainDryerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGULDew(on root: SCNNode) {
        if root.childNode(withName: "htGULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainDryerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGULGrass(on root: SCNNode) {
        if root.childNode(withName: "htGULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainDryerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainDryerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGULStone(on root: SCNNode) {
        if root.childNode(withName: "htGULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainDryerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGULSoil(on root: SCNNode) {
        if root.childNode(withName: "htGULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainDryerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGULCloth(on root: SCNNode) {
        if root.childNode(withName: "htGULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainDryerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGULBase(on root: SCNNode) {
        if root.childNode(withName: "htGULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainDryerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGULShadow(on root: SCNNode) {
        if root.childNode(withName: "htGULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGULShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainDryerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainDryerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
