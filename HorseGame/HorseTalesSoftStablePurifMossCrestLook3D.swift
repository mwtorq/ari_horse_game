import SceneKit
import UIKit

/// Soft HT SoftStablePurifMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStablePurifMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSRBlooms(on: root)
        addGSRStems(on: root)
        addGSRLeaves(on: root)
        addGSRBees(on: root)
        addGSRDew(on: root)
        addGSRGrass(on: root)
        addGSRButterfly(on: root)
        addGSRStone(on: root)
        addGSRSoil(on: root)
        addGSRCloth(on: root)
        addGSRBase(on: root)
        addGSRShadow(on: root)
        polishSoftStablePurifMossCrestMaterials(on: root)
    }

    private static func addGSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStablePurifMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSRStems(on root: SCNNode) {
        if root.childNode(withName: "htGSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStablePurifMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStablePurifMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSRBees(on root: SCNNode) {
        if root.childNode(withName: "htGSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStablePurifMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSRDew(on root: SCNNode) {
        if root.childNode(withName: "htGSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStablePurifMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStablePurifMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStablePurifMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSRStone(on root: SCNNode) {
        if root.childNode(withName: "htGSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStablePurifMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStablePurifMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStablePurifMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSRBase(on root: SCNNode) {
        if root.childNode(withName: "htGSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStablePurifMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStablePurifMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStablePurifMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
