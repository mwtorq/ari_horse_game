import SceneKit
import UIKit

/// Soft HT SoftBandSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMRBlooms(on: root)
        addKMRStems(on: root)
        addKMRLeaves(on: root)
        addKMRBees(on: root)
        addKMRDew(on: root)
        addKMRGrass(on: root)
        addKMRButterfly(on: root)
        addKMRStone(on: root)
        addKMRSoil(on: root)
        addKMRCloth(on: root)
        addKMRBase(on: root)
        addKMRShadow(on: root)
        polishSoftBandSignBarnMossCrestMaterials(on: root)
    }

    private static func addKMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMRStems(on root: SCNNode) {
        if root.childNode(withName: "htKMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMRBees(on root: SCNNode) {
        if root.childNode(withName: "htKMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMRDew(on root: SCNNode) {
        if root.childNode(withName: "htKMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMRStone(on root: SCNNode) {
        if root.childNode(withName: "htKMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMRBase(on root: SCNNode) {
        if root.childNode(withName: "htKMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
