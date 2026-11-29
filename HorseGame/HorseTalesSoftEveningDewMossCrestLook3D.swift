import SceneKit
import UIKit

/// Soft HT SoftEveningDewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEveningDewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTozBlooms(on: root)
        addTozStems(on: root)
        addTozLeaves(on: root)
        addTozBees(on: root)
        addTozDew(on: root)
        addTozGrass(on: root)
        addTozButterfly(on: root)
        addTozStone(on: root)
        addTozSoil(on: root)
        addTozCloth(on: root)
        addTozBase(on: root)
        addTozShadow(on: root)
        polishSoftEveningDewMossCrestMaterials(on: root)
    }

    private static func addTozBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTozBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEveningDewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTozStems(on root: SCNNode) {
        if root.childNode(withName: "htTozStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEveningDewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTozLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTozLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEveningDewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTozBees(on root: SCNNode) {
        if root.childNode(withName: "htTozBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEveningDewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTozDew(on root: SCNNode) {
        if root.childNode(withName: "htTozDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEveningDewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTozGrass(on root: SCNNode) {
        if root.childNode(withName: "htTozGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEveningDewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTozButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTozButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEveningDewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTozStone(on root: SCNNode) {
        if root.childNode(withName: "htTozStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEveningDewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTozSoil(on root: SCNNode) {
        if root.childNode(withName: "htTozSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEveningDewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTozCloth(on root: SCNNode) {
        if root.childNode(withName: "htTozCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEveningDewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTozBase(on root: SCNNode) {
        if root.childNode(withName: "htTozBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEveningDewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTozShadow(on root: SCNNode) {
        if root.childNode(withName: "htTozShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTozShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEveningDewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEveningDewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
