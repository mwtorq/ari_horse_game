import SceneKit
import UIKit

/// Soft HT SoftBobbinShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDZBlooms(on: root)
        addKDZStems(on: root)
        addKDZLeaves(on: root)
        addKDZBees(on: root)
        addKDZDew(on: root)
        addKDZGrass(on: root)
        addKDZButterfly(on: root)
        addKDZStone(on: root)
        addKDZSoil(on: root)
        addKDZCloth(on: root)
        addKDZBase(on: root)
        addKDZShadow(on: root)
        polishSoftBobbinShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDZStems(on root: SCNNode) {
        if root.childNode(withName: "htKDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDZBees(on root: SCNNode) {
        if root.childNode(withName: "htKDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDZDew(on root: SCNNode) {
        if root.childNode(withName: "htKDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDZStone(on root: SCNNode) {
        if root.childNode(withName: "htKDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDZBase(on root: SCNNode) {
        if root.childNode(withName: "htKDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBobbinShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
