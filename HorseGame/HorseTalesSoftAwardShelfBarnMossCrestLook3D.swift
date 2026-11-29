import SceneKit
import UIKit

/// Soft HT SoftAwardShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJALBlooms(on: root)
        addJALStems(on: root)
        addJALLeaves(on: root)
        addJALBees(on: root)
        addJALDew(on: root)
        addJALGrass(on: root)
        addJALButterfly(on: root)
        addJALStone(on: root)
        addJALSoil(on: root)
        addJALCloth(on: root)
        addJALBase(on: root)
        addJALShadow(on: root)
        polishSoftAwardShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJALStems(on root: SCNNode) {
        if root.childNode(withName: "htJALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJALBees(on root: SCNNode) {
        if root.childNode(withName: "htJALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJALDew(on root: SCNNode) {
        if root.childNode(withName: "htJALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJALGrass(on root: SCNNode) {
        if root.childNode(withName: "htJALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJALStone(on root: SCNNode) {
        if root.childNode(withName: "htJALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJALSoil(on root: SCNNode) {
        if root.childNode(withName: "htJALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJALCloth(on root: SCNNode) {
        if root.childNode(withName: "htJALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJALBase(on root: SCNNode) {
        if root.childNode(withName: "htJALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJALShadow(on root: SCNNode) {
        if root.childNode(withName: "htJALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJALShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
