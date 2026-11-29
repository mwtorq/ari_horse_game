import SceneKit
import UIKit

/// Soft HT SoftPadRaceFeltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadRaceFeltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMRBlooms(on: root)
        addGMRStems(on: root)
        addGMRLeaves(on: root)
        addGMRBees(on: root)
        addGMRDew(on: root)
        addGMRGrass(on: root)
        addGMRButterfly(on: root)
        addGMRStone(on: root)
        addGMRSoil(on: root)
        addGMRCloth(on: root)
        addGMRBase(on: root)
        addGMRShadow(on: root)
        polishSoftPadRaceFeltMossCrestMaterials(on: root)
    }

    private static func addGMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadRaceFeltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMRStems(on root: SCNNode) {
        if root.childNode(withName: "htGMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadRaceFeltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadRaceFeltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMRBees(on root: SCNNode) {
        if root.childNode(withName: "htGMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadRaceFeltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMRDew(on root: SCNNode) {
        if root.childNode(withName: "htGMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadRaceFeltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadRaceFeltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadRaceFeltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMRStone(on root: SCNNode) {
        if root.childNode(withName: "htGMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadRaceFeltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPadRaceFeltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPadRaceFeltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMRBase(on root: SCNNode) {
        if root.childNode(withName: "htGMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPadRaceFeltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPadRaceFeltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadRaceFeltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
