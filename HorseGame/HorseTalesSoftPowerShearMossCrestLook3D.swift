import SceneKit
import UIKit

/// Soft HT SoftPowerShearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowerShearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVTBlooms(on: root)
        addEVTStems(on: root)
        addEVTLeaves(on: root)
        addEVTBees(on: root)
        addEVTDew(on: root)
        addEVTGrass(on: root)
        addEVTButterfly(on: root)
        addEVTStone(on: root)
        addEVTSoil(on: root)
        addEVTCloth(on: root)
        addEVTBase(on: root)
        addEVTShadow(on: root)
        polishSoftPowerShearMossCrestMaterials(on: root)
    }

    private static func addEVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowerShearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVTStems(on root: SCNNode) {
        if root.childNode(withName: "htEVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowerShearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowerShearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVTBees(on root: SCNNode) {
        if root.childNode(withName: "htEVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowerShearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVTDew(on root: SCNNode) {
        if root.childNode(withName: "htEVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowerShearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowerShearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowerShearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVTStone(on root: SCNNode) {
        if root.childNode(withName: "htEVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowerShearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerShearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerShearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVTBase(on root: SCNNode) {
        if root.childNode(withName: "htEVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerShearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPowerShearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowerShearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
