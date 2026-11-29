import SceneKit
import UIKit

/// Soft HT SoftRibbonStreamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonStreamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIORBlooms(on: root)
        addIORStems(on: root)
        addIORLeaves(on: root)
        addIORBees(on: root)
        addIORDew(on: root)
        addIORGrass(on: root)
        addIORButterfly(on: root)
        addIORStone(on: root)
        addIORSoil(on: root)
        addIORCloth(on: root)
        addIORBase(on: root)
        addIORShadow(on: root)
        polishSoftRibbonStreamMossCrestMaterials(on: root)
    }

    private static func addIORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonStreamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIORStems(on root: SCNNode) {
        if root.childNode(withName: "htIORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonStreamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonStreamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIORBees(on root: SCNNode) {
        if root.childNode(withName: "htIORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonStreamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIORDew(on root: SCNNode) {
        if root.childNode(withName: "htIORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonStreamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIORGrass(on root: SCNNode) {
        if root.childNode(withName: "htIORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonStreamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonStreamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIORStone(on root: SCNNode) {
        if root.childNode(withName: "htIORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonStreamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIORSoil(on root: SCNNode) {
        if root.childNode(withName: "htIORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonStreamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIORCloth(on root: SCNNode) {
        if root.childNode(withName: "htIORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonStreamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIORBase(on root: SCNNode) {
        if root.childNode(withName: "htIORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonStreamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIORShadow(on root: SCNNode) {
        if root.childNode(withName: "htIORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIORShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRibbonStreamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonStreamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
