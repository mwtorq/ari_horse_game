import SceneKit
import UIKit

/// Soft HT SoftNunatakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNunatakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJswBlooms(on: root)
        addJswStems(on: root)
        addJswLeaves(on: root)
        addJswBees(on: root)
        addJswDew(on: root)
        addJswGrass(on: root)
        addJswButterfly(on: root)
        addJswStone(on: root)
        addJswSoil(on: root)
        addJswCloth(on: root)
        addJswBase(on: root)
        addJswShadow(on: root)
        polishSoftNunatakMossCrestMaterials(on: root)
    }

    private static func addJswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNunatakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJswStems(on root: SCNNode) {
        if root.childNode(withName: "htJswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNunatakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNunatakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJswBees(on root: SCNNode) {
        if root.childNode(withName: "htJswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNunatakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJswDew(on root: SCNNode) {
        if root.childNode(withName: "htJswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNunatakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJswGrass(on root: SCNNode) {
        if root.childNode(withName: "htJswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNunatakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNunatakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJswStone(on root: SCNNode) {
        if root.childNode(withName: "htJswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNunatakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJswSoil(on root: SCNNode) {
        if root.childNode(withName: "htJswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNunatakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJswCloth(on root: SCNNode) {
        if root.childNode(withName: "htJswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNunatakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJswBase(on root: SCNNode) {
        if root.childNode(withName: "htJswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNunatakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJswShadow(on root: SCNNode) {
        if root.childNode(withName: "htJswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJswShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNunatakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNunatakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
