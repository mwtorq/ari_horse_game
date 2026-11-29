import SceneKit
import UIKit

/// Soft HT SoftRibbonGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINTBlooms(on: root)
        addINTStems(on: root)
        addINTLeaves(on: root)
        addINTBees(on: root)
        addINTDew(on: root)
        addINTGrass(on: root)
        addINTButterfly(on: root)
        addINTStone(on: root)
        addINTSoil(on: root)
        addINTCloth(on: root)
        addINTBase(on: root)
        addINTShadow(on: root)
        polishSoftRibbonGreenBarnMossCrestMaterials(on: root)
    }

    private static func addINTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINTStems(on root: SCNNode) {
        if root.childNode(withName: "htINTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINTBees(on root: SCNNode) {
        if root.childNode(withName: "htINTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINTDew(on root: SCNNode) {
        if root.childNode(withName: "htINTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINTGrass(on root: SCNNode) {
        if root.childNode(withName: "htINTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINTStone(on root: SCNNode) {
        if root.childNode(withName: "htINTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINTSoil(on root: SCNNode) {
        if root.childNode(withName: "htINTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINTCloth(on root: SCNNode) {
        if root.childNode(withName: "htINTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINTBase(on root: SCNNode) {
        if root.childNode(withName: "htINTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINTShadow(on root: SCNNode) {
        if root.childNode(withName: "htINTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
