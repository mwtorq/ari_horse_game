import SceneKit
import UIKit

/// Soft HT SoftSafetyCouplerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyCouplerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENRBlooms(on: root)
        addENRStems(on: root)
        addENRLeaves(on: root)
        addENRBees(on: root)
        addENRDew(on: root)
        addENRGrass(on: root)
        addENRButterfly(on: root)
        addENRStone(on: root)
        addENRSoil(on: root)
        addENRCloth(on: root)
        addENRBase(on: root)
        addENRShadow(on: root)
        polishSoftSafetyCouplerMossCrestMaterials(on: root)
    }

    private static func addENRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyCouplerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENRStems(on root: SCNNode) {
        if root.childNode(withName: "htENRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyCouplerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyCouplerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENRBees(on root: SCNNode) {
        if root.childNode(withName: "htENRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyCouplerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENRDew(on root: SCNNode) {
        if root.childNode(withName: "htENRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyCouplerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENRGrass(on root: SCNNode) {
        if root.childNode(withName: "htENRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyCouplerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyCouplerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENRStone(on root: SCNNode) {
        if root.childNode(withName: "htENRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyCouplerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENRSoil(on root: SCNNode) {
        if root.childNode(withName: "htENRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyCouplerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENRCloth(on root: SCNNode) {
        if root.childNode(withName: "htENRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyCouplerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENRBase(on root: SCNNode) {
        if root.childNode(withName: "htENRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyCouplerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENRShadow(on root: SCNNode) {
        if root.childNode(withName: "htENRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyCouplerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyCouplerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
