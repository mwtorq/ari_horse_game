import SceneKit
import UIKit

/// Soft HT SoftGloveShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIELBlooms(on: root)
        addIELStems(on: root)
        addIELLeaves(on: root)
        addIELBees(on: root)
        addIELDew(on: root)
        addIELGrass(on: root)
        addIELButterfly(on: root)
        addIELStone(on: root)
        addIELSoil(on: root)
        addIELCloth(on: root)
        addIELBase(on: root)
        addIELShadow(on: root)
        polishSoftGloveShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIELStems(on root: SCNNode) {
        if root.childNode(withName: "htIELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIELBees(on root: SCNNode) {
        if root.childNode(withName: "htIELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIELDew(on root: SCNNode) {
        if root.childNode(withName: "htIELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIELGrass(on root: SCNNode) {
        if root.childNode(withName: "htIELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIELStone(on root: SCNNode) {
        if root.childNode(withName: "htIELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIELSoil(on root: SCNNode) {
        if root.childNode(withName: "htIELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIELCloth(on root: SCNNode) {
        if root.childNode(withName: "htIELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIELBase(on root: SCNNode) {
        if root.childNode(withName: "htIELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIELShadow(on root: SCNNode) {
        if root.childNode(withName: "htIELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIELShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
