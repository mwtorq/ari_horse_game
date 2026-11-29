import SceneKit
import UIKit

/// Soft HT SoftDripBathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDripBathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSRBlooms(on: root)
        addDSRStems(on: root)
        addDSRLeaves(on: root)
        addDSRBees(on: root)
        addDSRDew(on: root)
        addDSRGrass(on: root)
        addDSRButterfly(on: root)
        addDSRStone(on: root)
        addDSRSoil(on: root)
        addDSRCloth(on: root)
        addDSRBase(on: root)
        addDSRShadow(on: root)
        polishSoftDripBathMossCrestMaterials(on: root)
    }

    private static func addDSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDripBathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSRStems(on root: SCNNode) {
        if root.childNode(withName: "htDSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDripBathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDripBathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSRBees(on root: SCNNode) {
        if root.childNode(withName: "htDSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDripBathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSRDew(on root: SCNNode) {
        if root.childNode(withName: "htDSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDripBathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDripBathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDripBathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSRStone(on root: SCNNode) {
        if root.childNode(withName: "htDSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDripBathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDripBathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDripBathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSRBase(on root: SCNNode) {
        if root.childNode(withName: "htDSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDripBathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDripBathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDripBathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
