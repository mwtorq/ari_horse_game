import SceneKit
import UIKit

/// Soft HT SoftScarletRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarletRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADRBlooms(on: root)
        addADRStems(on: root)
        addADRLeaves(on: root)
        addADRBees(on: root)
        addADRDew(on: root)
        addADRGrass(on: root)
        addADRButterfly(on: root)
        addADRStone(on: root)
        addADRSoil(on: root)
        addADRCloth(on: root)
        addADRBase(on: root)
        addADRShadow(on: root)
        polishSoftScarletRowMossCrestMaterials(on: root)
    }

    private static func addADRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarletRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADRStems(on root: SCNNode) {
        if root.childNode(withName: "htADRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarletRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarletRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADRBees(on root: SCNNode) {
        if root.childNode(withName: "htADRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarletRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADRDew(on root: SCNNode) {
        if root.childNode(withName: "htADRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarletRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADRGrass(on root: SCNNode) {
        if root.childNode(withName: "htADRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarletRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarletRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADRStone(on root: SCNNode) {
        if root.childNode(withName: "htADRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarletRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADRSoil(on root: SCNNode) {
        if root.childNode(withName: "htADRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADRCloth(on root: SCNNode) {
        if root.childNode(withName: "htADRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADRBase(on root: SCNNode) {
        if root.childNode(withName: "htADRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADRShadow(on root: SCNNode) {
        if root.childNode(withName: "htADRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarletRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarletRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
