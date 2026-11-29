import SceneKit
import UIKit

/// Soft HT SoftLipSealBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipSealBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLRBlooms(on: root)
        addKLRStems(on: root)
        addKLRLeaves(on: root)
        addKLRBees(on: root)
        addKLRDew(on: root)
        addKLRGrass(on: root)
        addKLRButterfly(on: root)
        addKLRStone(on: root)
        addKLRSoil(on: root)
        addKLRCloth(on: root)
        addKLRBase(on: root)
        addKLRShadow(on: root)
        polishSoftLipSealBarnMossCrestMaterials(on: root)
    }

    private static func addKLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipSealBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLRStems(on root: SCNNode) {
        if root.childNode(withName: "htKLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipSealBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipSealBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLRBees(on root: SCNNode) {
        if root.childNode(withName: "htKLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipSealBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLRDew(on root: SCNNode) {
        if root.childNode(withName: "htKLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipSealBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipSealBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipSealBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLRStone(on root: SCNNode) {
        if root.childNode(withName: "htKLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipSealBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSealBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSealBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLRBase(on root: SCNNode) {
        if root.childNode(withName: "htKLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSealBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipSealBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipSealBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
