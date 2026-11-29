import SceneKit
import UIKit

/// Soft HT SoftCrossTiePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTiePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDRBlooms(on: root)
        addHDRStems(on: root)
        addHDRLeaves(on: root)
        addHDRBees(on: root)
        addHDRDew(on: root)
        addHDRGrass(on: root)
        addHDRButterfly(on: root)
        addHDRStone(on: root)
        addHDRSoil(on: root)
        addHDRCloth(on: root)
        addHDRBase(on: root)
        addHDRShadow(on: root)
        polishSoftCrossTiePadMossCrestMaterials(on: root)
    }

    private static func addHDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTiePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDRStems(on root: SCNNode) {
        if root.childNode(withName: "htHDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTiePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTiePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDRBees(on root: SCNNode) {
        if root.childNode(withName: "htHDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTiePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDRDew(on root: SCNNode) {
        if root.childNode(withName: "htHDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTiePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTiePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTiePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDRStone(on root: SCNNode) {
        if root.childNode(withName: "htHDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTiePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTiePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTiePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDRBase(on root: SCNNode) {
        if root.childNode(withName: "htHDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTiePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrossTiePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTiePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
