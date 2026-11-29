import SceneKit
import UIKit

/// Soft HT SoftFeldsparMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeldsparMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmwBlooms(on: root)
        addFmwStems(on: root)
        addFmwLeaves(on: root)
        addFmwBees(on: root)
        addFmwDew(on: root)
        addFmwGrass(on: root)
        addFmwButterfly(on: root)
        addFmwStone(on: root)
        addFmwSoil(on: root)
        addFmwCloth(on: root)
        addFmwBase(on: root)
        addFmwShadow(on: root)
        polishSoftFeldsparMossCrestMaterials(on: root)
    }

    private static func addFmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeldsparMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmwStems(on root: SCNNode) {
        if root.childNode(withName: "htFmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeldsparMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeldsparMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmwBees(on root: SCNNode) {
        if root.childNode(withName: "htFmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeldsparMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmwDew(on root: SCNNode) {
        if root.childNode(withName: "htFmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeldsparMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeldsparMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeldsparMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmwStone(on root: SCNNode) {
        if root.childNode(withName: "htFmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeldsparMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeldsparMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeldsparMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmwBase(on root: SCNNode) {
        if root.childNode(withName: "htFmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeldsparMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeldsparMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeldsparMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
