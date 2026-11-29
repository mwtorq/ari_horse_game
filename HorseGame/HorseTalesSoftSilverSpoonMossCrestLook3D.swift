import SceneKit
import UIKit

/// Soft HT SoftSilverSpoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilverSpoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTnaBlooms(on: root)
        addTnaStems(on: root)
        addTnaLeaves(on: root)
        addTnaBees(on: root)
        addTnaDew(on: root)
        addTnaGrass(on: root)
        addTnaButterfly(on: root)
        addTnaStone(on: root)
        addTnaSoil(on: root)
        addTnaCloth(on: root)
        addTnaBase(on: root)
        addTnaShadow(on: root)
        polishSoftSilverSpoonMossCrestMaterials(on: root)
    }

    private static func addTnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilverSpoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnaStems(on root: SCNNode) {
        if root.childNode(withName: "htTnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilverSpoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilverSpoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTnaBees(on root: SCNNode) {
        if root.childNode(withName: "htTnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilverSpoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnaDew(on root: SCNNode) {
        if root.childNode(withName: "htTnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilverSpoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htTnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilverSpoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilverSpoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnaStone(on root: SCNNode) {
        if root.childNode(withName: "htTnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilverSpoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htTnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilverSpoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htTnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilverSpoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnaBase(on root: SCNNode) {
        if root.childNode(withName: "htTnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilverSpoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htTnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSilverSpoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilverSpoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
