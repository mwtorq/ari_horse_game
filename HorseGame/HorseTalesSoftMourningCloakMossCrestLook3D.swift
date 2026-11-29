import SceneKit
import UIKit

/// Soft HT SoftMourningCloakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMourningCloakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAneBlooms(on: root)
        addAneStems(on: root)
        addAneLeaves(on: root)
        addAneBees(on: root)
        addAneDew(on: root)
        addAneGrass(on: root)
        addAneButterfly(on: root)
        addAneStone(on: root)
        addAneSoil(on: root)
        addAneCloth(on: root)
        addAneBase(on: root)
        addAneShadow(on: root)
        polishSoftMourningCloakMossCrestMaterials(on: root)
    }

    private static func addAneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMourningCloakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAneStems(on root: SCNNode) {
        if root.childNode(withName: "htAneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMourningCloakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMourningCloakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAneBees(on root: SCNNode) {
        if root.childNode(withName: "htAneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMourningCloakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAneDew(on root: SCNNode) {
        if root.childNode(withName: "htAneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMourningCloakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAneGrass(on root: SCNNode) {
        if root.childNode(withName: "htAneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMourningCloakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMourningCloakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAneStone(on root: SCNNode) {
        if root.childNode(withName: "htAneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMourningCloakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAneSoil(on root: SCNNode) {
        if root.childNode(withName: "htAneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMourningCloakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAneCloth(on root: SCNNode) {
        if root.childNode(withName: "htAneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMourningCloakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAneBase(on root: SCNNode) {
        if root.childNode(withName: "htAneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMourningCloakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAneShadow(on root: SCNNode) {
        if root.childNode(withName: "htAneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAneShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMourningCloakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMourningCloakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
