import SceneKit
import UIKit

/// Soft HT SoftMustardRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFRBlooms(on: root)
        addAFRStems(on: root)
        addAFRLeaves(on: root)
        addAFRBees(on: root)
        addAFRDew(on: root)
        addAFRGrass(on: root)
        addAFRButterfly(on: root)
        addAFRStone(on: root)
        addAFRSoil(on: root)
        addAFRCloth(on: root)
        addAFRBase(on: root)
        addAFRShadow(on: root)
        polishSoftMustardRowMossCrestMaterials(on: root)
    }

    private static func addAFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFRStems(on root: SCNNode) {
        if root.childNode(withName: "htAFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFRBees(on root: SCNNode) {
        if root.childNode(withName: "htAFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFRDew(on root: SCNNode) {
        if root.childNode(withName: "htAFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFRStone(on root: SCNNode) {
        if root.childNode(withName: "htAFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFRBase(on root: SCNNode) {
        if root.childNode(withName: "htAFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustardRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
