import SceneKit
import UIKit

/// Soft HT SoftBreechesRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHTBlooms(on: root)
        addIHTStems(on: root)
        addIHTLeaves(on: root)
        addIHTBees(on: root)
        addIHTDew(on: root)
        addIHTGrass(on: root)
        addIHTButterfly(on: root)
        addIHTStone(on: root)
        addIHTSoil(on: root)
        addIHTCloth(on: root)
        addIHTBase(on: root)
        addIHTShadow(on: root)
        polishSoftBreechesRackBarnMossCrestMaterials(on: root)
    }

    private static func addIHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHTStems(on root: SCNNode) {
        if root.childNode(withName: "htIHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHTBees(on root: SCNNode) {
        if root.childNode(withName: "htIHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHTDew(on root: SCNNode) {
        if root.childNode(withName: "htIHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHTStone(on root: SCNNode) {
        if root.childNode(withName: "htIHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHTBase(on root: SCNNode) {
        if root.childNode(withName: "htIHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreechesRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
