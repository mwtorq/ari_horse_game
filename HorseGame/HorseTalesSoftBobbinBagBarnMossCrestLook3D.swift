import SceneKit
import UIKit

/// Soft HT SoftBobbinBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDRBlooms(on: root)
        addKDRStems(on: root)
        addKDRLeaves(on: root)
        addKDRBees(on: root)
        addKDRDew(on: root)
        addKDRGrass(on: root)
        addKDRButterfly(on: root)
        addKDRStone(on: root)
        addKDRSoil(on: root)
        addKDRCloth(on: root)
        addKDRBase(on: root)
        addKDRShadow(on: root)
        polishSoftBobbinBagBarnMossCrestMaterials(on: root)
    }

    private static func addKDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDRStems(on root: SCNNode) {
        if root.childNode(withName: "htKDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDRBees(on root: SCNNode) {
        if root.childNode(withName: "htKDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDRDew(on root: SCNNode) {
        if root.childNode(withName: "htKDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDRStone(on root: SCNNode) {
        if root.childNode(withName: "htKDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDRBase(on root: SCNNode) {
        if root.childNode(withName: "htKDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
