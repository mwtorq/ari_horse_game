import SceneKit
import UIKit

/// Soft HT SoftBreechesTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHZBlooms(on: root)
        addIHZStems(on: root)
        addIHZLeaves(on: root)
        addIHZBees(on: root)
        addIHZDew(on: root)
        addIHZGrass(on: root)
        addIHZButterfly(on: root)
        addIHZStone(on: root)
        addIHZSoil(on: root)
        addIHZCloth(on: root)
        addIHZBase(on: root)
        addIHZShadow(on: root)
        polishSoftBreechesTagBarnMossCrestMaterials(on: root)
    }

    private static func addIHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHZStems(on root: SCNNode) {
        if root.childNode(withName: "htIHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHZBees(on root: SCNNode) {
        if root.childNode(withName: "htIHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHZDew(on root: SCNNode) {
        if root.childNode(withName: "htIHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHZStone(on root: SCNNode) {
        if root.childNode(withName: "htIHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHZBase(on root: SCNNode) {
        if root.childNode(withName: "htIHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
