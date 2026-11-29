import SceneKit
import UIKit

/// Soft HT SoftCrestBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUWBlooms(on: root)
        addJUWStems(on: root)
        addJUWLeaves(on: root)
        addJUWBees(on: root)
        addJUWDew(on: root)
        addJUWGrass(on: root)
        addJUWButterfly(on: root)
        addJUWStone(on: root)
        addJUWSoil(on: root)
        addJUWCloth(on: root)
        addJUWBase(on: root)
        addJUWShadow(on: root)
        polishSoftCrestBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUWStems(on root: SCNNode) {
        if root.childNode(withName: "htJUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUWBees(on root: SCNNode) {
        if root.childNode(withName: "htJUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUWDew(on root: SCNNode) {
        if root.childNode(withName: "htJUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUWStone(on root: SCNNode) {
        if root.childNode(withName: "htJUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUWBase(on root: SCNNode) {
        if root.childNode(withName: "htJUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrestBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
