import SceneKit
import UIKit

/// Soft HT SoftSkirtLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkirtLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXZBlooms(on: root)
        addAXZStems(on: root)
        addAXZLeaves(on: root)
        addAXZBees(on: root)
        addAXZDew(on: root)
        addAXZGrass(on: root)
        addAXZButterfly(on: root)
        addAXZStone(on: root)
        addAXZSoil(on: root)
        addAXZCloth(on: root)
        addAXZBase(on: root)
        addAXZShadow(on: root)
        polishSoftSkirtLeatherMossCrestMaterials(on: root)
    }

    private static func addAXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkirtLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXZStems(on root: SCNNode) {
        if root.childNode(withName: "htAXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkirtLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkirtLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXZBees(on root: SCNNode) {
        if root.childNode(withName: "htAXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkirtLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXZDew(on root: SCNNode) {
        if root.childNode(withName: "htAXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkirtLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkirtLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkirtLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXZStone(on root: SCNNode) {
        if root.childNode(withName: "htAXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkirtLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkirtLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkirtLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXZBase(on root: SCNNode) {
        if root.childNode(withName: "htAXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkirtLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSkirtLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkirtLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
