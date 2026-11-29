import SceneKit
import UIKit

/// Soft HT SoftNylonReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNylonReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXIBlooms(on: root)
        addAXIStems(on: root)
        addAXILeaves(on: root)
        addAXIBees(on: root)
        addAXIDew(on: root)
        addAXIGrass(on: root)
        addAXIButterfly(on: root)
        addAXIStone(on: root)
        addAXISoil(on: root)
        addAXICloth(on: root)
        addAXIBase(on: root)
        addAXIShadow(on: root)
        polishSoftNylonReinMossCrestMaterials(on: root)
    }

    private static func addAXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNylonReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXIStems(on root: SCNNode) {
        if root.childNode(withName: "htAXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNylonReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNylonReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXIBees(on root: SCNNode) {
        if root.childNode(withName: "htAXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNylonReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXIDew(on root: SCNNode) {
        if root.childNode(withName: "htAXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNylonReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNylonReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNylonReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXIStone(on root: SCNNode) {
        if root.childNode(withName: "htAXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNylonReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXISoil(on root: SCNNode) {
        if root.childNode(withName: "htAXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXICloth(on root: SCNNode) {
        if root.childNode(withName: "htAXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXIBase(on root: SCNNode) {
        if root.childNode(withName: "htAXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNylonReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
