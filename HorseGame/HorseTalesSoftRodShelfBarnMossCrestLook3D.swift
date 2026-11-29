import SceneKit
import UIKit

/// Soft HT SoftRodShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIXBlooms(on: root)
        addKIXStems(on: root)
        addKIXLeaves(on: root)
        addKIXBees(on: root)
        addKIXDew(on: root)
        addKIXGrass(on: root)
        addKIXButterfly(on: root)
        addKIXStone(on: root)
        addKIXSoil(on: root)
        addKIXCloth(on: root)
        addKIXBase(on: root)
        addKIXShadow(on: root)
        polishSoftRodShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIXStems(on root: SCNNode) {
        if root.childNode(withName: "htKIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIXBees(on root: SCNNode) {
        if root.childNode(withName: "htKIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIXDew(on root: SCNNode) {
        if root.childNode(withName: "htKIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIXStone(on root: SCNNode) {
        if root.childNode(withName: "htKIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIXBase(on root: SCNNode) {
        if root.childNode(withName: "htKIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
