import SceneKit
import UIKit

/// Soft HT SoftSnipePenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnipePenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNTBlooms(on: root)
        addBNTStems(on: root)
        addBNTLeaves(on: root)
        addBNTBees(on: root)
        addBNTDew(on: root)
        addBNTGrass(on: root)
        addBNTButterfly(on: root)
        addBNTStone(on: root)
        addBNTSoil(on: root)
        addBNTCloth(on: root)
        addBNTBase(on: root)
        addBNTShadow(on: root)
        polishSoftSnipePenMossCrestMaterials(on: root)
    }

    private static func addBNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnipePenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNTStems(on root: SCNNode) {
        if root.childNode(withName: "htBNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnipePenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnipePenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNTBees(on root: SCNNode) {
        if root.childNode(withName: "htBNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnipePenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNTDew(on root: SCNNode) {
        if root.childNode(withName: "htBNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnipePenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnipePenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnipePenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNTStone(on root: SCNNode) {
        if root.childNode(withName: "htBNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnipePenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnipePenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnipePenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNTBase(on root: SCNNode) {
        if root.childNode(withName: "htBNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnipePenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnipePenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnipePenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
