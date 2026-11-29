import SceneKit
import UIKit

/// Soft HT SoftModenaPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftModenaPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOZBlooms(on: root)
        addBOZStems(on: root)
        addBOZLeaves(on: root)
        addBOZBees(on: root)
        addBOZDew(on: root)
        addBOZGrass(on: root)
        addBOZButterfly(on: root)
        addBOZStone(on: root)
        addBOZSoil(on: root)
        addBOZCloth(on: root)
        addBOZBase(on: root)
        addBOZShadow(on: root)
        polishSoftModenaPigeonMossCrestMaterials(on: root)
    }

    private static func addBOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softModenaPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOZStems(on root: SCNNode) {
        if root.childNode(withName: "htBOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softModenaPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softModenaPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOZBees(on root: SCNNode) {
        if root.childNode(withName: "htBOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softModenaPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOZDew(on root: SCNNode) {
        if root.childNode(withName: "htBOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softModenaPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softModenaPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softModenaPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOZStone(on root: SCNNode) {
        if root.childNode(withName: "htBOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softModenaPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softModenaPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softModenaPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOZBase(on root: SCNNode) {
        if root.childNode(withName: "htBOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softModenaPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softModenaPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftModenaPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
