import SceneKit
import UIKit

/// Soft HT SoftNunPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNunPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOXBlooms(on: root)
        addBOXStems(on: root)
        addBOXLeaves(on: root)
        addBOXBees(on: root)
        addBOXDew(on: root)
        addBOXGrass(on: root)
        addBOXButterfly(on: root)
        addBOXStone(on: root)
        addBOXSoil(on: root)
        addBOXCloth(on: root)
        addBOXBase(on: root)
        addBOXShadow(on: root)
        polishSoftNunPigeonMossCrestMaterials(on: root)
    }

    private static func addBOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNunPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOXStems(on root: SCNNode) {
        if root.childNode(withName: "htBOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNunPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNunPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOXBees(on root: SCNNode) {
        if root.childNode(withName: "htBOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNunPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOXDew(on root: SCNNode) {
        if root.childNode(withName: "htBOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNunPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNunPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNunPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOXStone(on root: SCNNode) {
        if root.childNode(withName: "htBOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNunPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNunPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNunPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOXBase(on root: SCNNode) {
        if root.childNode(withName: "htBOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNunPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNunPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNunPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
