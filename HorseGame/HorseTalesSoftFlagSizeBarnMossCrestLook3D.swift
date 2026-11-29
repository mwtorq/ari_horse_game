import SceneKit
import UIKit

/// Soft HT SoftFlagSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWTBlooms(on: root)
        addIWTStems(on: root)
        addIWTLeaves(on: root)
        addIWTBees(on: root)
        addIWTDew(on: root)
        addIWTGrass(on: root)
        addIWTButterfly(on: root)
        addIWTStone(on: root)
        addIWTSoil(on: root)
        addIWTCloth(on: root)
        addIWTBase(on: root)
        addIWTShadow(on: root)
        polishSoftFlagSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWTStems(on root: SCNNode) {
        if root.childNode(withName: "htIWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWTBees(on root: SCNNode) {
        if root.childNode(withName: "htIWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWTDew(on root: SCNNode) {
        if root.childNode(withName: "htIWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWTStone(on root: SCNNode) {
        if root.childNode(withName: "htIWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWTBase(on root: SCNNode) {
        if root.childNode(withName: "htIWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlagSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
