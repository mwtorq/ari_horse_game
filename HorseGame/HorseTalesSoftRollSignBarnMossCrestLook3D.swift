import SceneKit
import UIKit

/// Soft HT SoftRollSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSZBlooms(on: root)
        addJSZStems(on: root)
        addJSZLeaves(on: root)
        addJSZBees(on: root)
        addJSZDew(on: root)
        addJSZGrass(on: root)
        addJSZButterfly(on: root)
        addJSZStone(on: root)
        addJSZSoil(on: root)
        addJSZCloth(on: root)
        addJSZBase(on: root)
        addJSZShadow(on: root)
        polishSoftRollSignBarnMossCrestMaterials(on: root)
    }

    private static func addJSZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSZStems(on root: SCNNode) {
        if root.childNode(withName: "htJSZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSZBees(on root: SCNNode) {
        if root.childNode(withName: "htJSZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSZDew(on root: SCNNode) {
        if root.childNode(withName: "htJSZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSZStone(on root: SCNNode) {
        if root.childNode(withName: "htJSZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSZBase(on root: SCNNode) {
        if root.childNode(withName: "htJSZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRollSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
