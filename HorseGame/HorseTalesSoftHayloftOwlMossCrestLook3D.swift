import SceneKit
import UIKit

/// Soft HT SoftHayloftOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTTBlooms(on: root)
        addGTTStems(on: root)
        addGTTLeaves(on: root)
        addGTTBees(on: root)
        addGTTDew(on: root)
        addGTTGrass(on: root)
        addGTTButterfly(on: root)
        addGTTStone(on: root)
        addGTTSoil(on: root)
        addGTTCloth(on: root)
        addGTTBase(on: root)
        addGTTShadow(on: root)
        polishSoftHayloftOwlMossCrestMaterials(on: root)
    }

    private static func addGTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTTStems(on root: SCNNode) {
        if root.childNode(withName: "htGTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTTBees(on root: SCNNode) {
        if root.childNode(withName: "htGTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTTDew(on root: SCNNode) {
        if root.childNode(withName: "htGTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTTStone(on root: SCNNode) {
        if root.childNode(withName: "htGTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTTBase(on root: SCNNode) {
        if root.childNode(withName: "htGTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
