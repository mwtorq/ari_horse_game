import SceneKit
import UIKit

/// Soft HT SoftCalroseRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalroseRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFGBlooms(on: root)
        addAFGStems(on: root)
        addAFGLeaves(on: root)
        addAFGBees(on: root)
        addAFGDew(on: root)
        addAFGGrass(on: root)
        addAFGButterfly(on: root)
        addAFGStone(on: root)
        addAFGSoil(on: root)
        addAFGCloth(on: root)
        addAFGBase(on: root)
        addAFGShadow(on: root)
        polishSoftCalroseRowMossCrestMaterials(on: root)
    }

    private static func addAFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalroseRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFGStems(on root: SCNNode) {
        if root.childNode(withName: "htAFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalroseRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalroseRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFGBees(on root: SCNNode) {
        if root.childNode(withName: "htAFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalroseRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFGDew(on root: SCNNode) {
        if root.childNode(withName: "htAFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalroseRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalroseRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalroseRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFGStone(on root: SCNNode) {
        if root.childNode(withName: "htAFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalroseRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalroseRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalroseRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFGBase(on root: SCNNode) {
        if root.childNode(withName: "htAFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalroseRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalroseRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalroseRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
