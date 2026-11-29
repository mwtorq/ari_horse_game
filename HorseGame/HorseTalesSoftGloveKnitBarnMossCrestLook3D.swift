import SceneKit
import UIKit

/// Soft HT SoftGloveKnitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveKnitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEXBlooms(on: root)
        addIEXStems(on: root)
        addIEXLeaves(on: root)
        addIEXBees(on: root)
        addIEXDew(on: root)
        addIEXGrass(on: root)
        addIEXButterfly(on: root)
        addIEXStone(on: root)
        addIEXSoil(on: root)
        addIEXCloth(on: root)
        addIEXBase(on: root)
        addIEXShadow(on: root)
        polishSoftGloveKnitBarnMossCrestMaterials(on: root)
    }

    private static func addIEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveKnitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEXStems(on root: SCNNode) {
        if root.childNode(withName: "htIEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveKnitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveKnitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEXBees(on root: SCNNode) {
        if root.childNode(withName: "htIEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveKnitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEXDew(on root: SCNNode) {
        if root.childNode(withName: "htIEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveKnitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveKnitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveKnitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEXStone(on root: SCNNode) {
        if root.childNode(withName: "htIEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveKnitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveKnitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveKnitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEXBase(on root: SCNNode) {
        if root.childNode(withName: "htIEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveKnitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGloveKnitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveKnitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
