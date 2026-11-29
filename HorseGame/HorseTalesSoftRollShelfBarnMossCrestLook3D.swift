import SceneKit
import UIKit

/// Soft HT SoftRollShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSXBlooms(on: root)
        addJSXStems(on: root)
        addJSXLeaves(on: root)
        addJSXBees(on: root)
        addJSXDew(on: root)
        addJSXGrass(on: root)
        addJSXButterfly(on: root)
        addJSXStone(on: root)
        addJSXSoil(on: root)
        addJSXCloth(on: root)
        addJSXBase(on: root)
        addJSXShadow(on: root)
        polishSoftRollShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSXStems(on root: SCNNode) {
        if root.childNode(withName: "htJSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSXBees(on root: SCNNode) {
        if root.childNode(withName: "htJSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSXDew(on root: SCNNode) {
        if root.childNode(withName: "htJSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSXStone(on root: SCNNode) {
        if root.childNode(withName: "htJSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSXBase(on root: SCNNode) {
        if root.childNode(withName: "htJSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
