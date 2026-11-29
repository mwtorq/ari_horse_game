import SceneKit
import UIKit

/// Soft HT SoftEmblemGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTTBlooms(on: root)
        addJTTStems(on: root)
        addJTTLeaves(on: root)
        addJTTBees(on: root)
        addJTTDew(on: root)
        addJTTGrass(on: root)
        addJTTButterfly(on: root)
        addJTTStone(on: root)
        addJTTSoil(on: root)
        addJTTCloth(on: root)
        addJTTBase(on: root)
        addJTTShadow(on: root)
        polishSoftEmblemGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTTStems(on root: SCNNode) {
        if root.childNode(withName: "htJTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTTBees(on root: SCNNode) {
        if root.childNode(withName: "htJTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTTDew(on root: SCNNode) {
        if root.childNode(withName: "htJTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTTStone(on root: SCNNode) {
        if root.childNode(withName: "htJTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTTBase(on root: SCNNode) {
        if root.childNode(withName: "htJTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
