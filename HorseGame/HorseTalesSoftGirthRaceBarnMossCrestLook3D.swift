import SceneKit
import UIKit

/// Soft HT SoftGirthRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKRBlooms(on: root)
        addGKRStems(on: root)
        addGKRLeaves(on: root)
        addGKRBees(on: root)
        addGKRDew(on: root)
        addGKRGrass(on: root)
        addGKRButterfly(on: root)
        addGKRStone(on: root)
        addGKRSoil(on: root)
        addGKRCloth(on: root)
        addGKRBase(on: root)
        addGKRShadow(on: root)
        polishSoftGirthRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKRStems(on root: SCNNode) {
        if root.childNode(withName: "htGKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKRBees(on root: SCNNode) {
        if root.childNode(withName: "htGKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKRDew(on root: SCNNode) {
        if root.childNode(withName: "htGKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKRStone(on root: SCNNode) {
        if root.childNode(withName: "htGKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKRBase(on root: SCNNode) {
        if root.childNode(withName: "htGKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
