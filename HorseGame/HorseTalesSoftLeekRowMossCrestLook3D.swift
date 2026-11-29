import SceneKit
import UIKit

/// Soft HT SoftLeekRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeekRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHRBlooms(on: root)
        addAHRStems(on: root)
        addAHRLeaves(on: root)
        addAHRBees(on: root)
        addAHRDew(on: root)
        addAHRGrass(on: root)
        addAHRButterfly(on: root)
        addAHRStone(on: root)
        addAHRSoil(on: root)
        addAHRCloth(on: root)
        addAHRBase(on: root)
        addAHRShadow(on: root)
        polishSoftLeekRowMossCrestMaterials(on: root)
    }

    private static func addAHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeekRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHRStems(on root: SCNNode) {
        if root.childNode(withName: "htAHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeekRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeekRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHRBees(on root: SCNNode) {
        if root.childNode(withName: "htAHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeekRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHRDew(on root: SCNNode) {
        if root.childNode(withName: "htAHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeekRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeekRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeekRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHRStone(on root: SCNNode) {
        if root.childNode(withName: "htAHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeekRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeekRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeekRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHRBase(on root: SCNNode) {
        if root.childNode(withName: "htAHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeekRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeekRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeekRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
