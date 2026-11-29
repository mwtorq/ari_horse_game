import SceneKit
import UIKit

/// Soft HT SoftMedlarRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedlarRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKLBlooms(on: root)
        addAKLStems(on: root)
        addAKLLeaves(on: root)
        addAKLBees(on: root)
        addAKLDew(on: root)
        addAKLGrass(on: root)
        addAKLButterfly(on: root)
        addAKLStone(on: root)
        addAKLSoil(on: root)
        addAKLCloth(on: root)
        addAKLBase(on: root)
        addAKLShadow(on: root)
        polishSoftMedlarRowMossCrestMaterials(on: root)
    }

    private static func addAKLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedlarRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKLStems(on root: SCNNode) {
        if root.childNode(withName: "htAKLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedlarRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedlarRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKLBees(on root: SCNNode) {
        if root.childNode(withName: "htAKLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedlarRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKLDew(on root: SCNNode) {
        if root.childNode(withName: "htAKLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedlarRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedlarRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedlarRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKLStone(on root: SCNNode) {
        if root.childNode(withName: "htAKLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedlarRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedlarRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedlarRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKLBase(on root: SCNNode) {
        if root.childNode(withName: "htAKLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedlarRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedlarRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedlarRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
