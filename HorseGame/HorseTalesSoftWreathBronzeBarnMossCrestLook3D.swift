import SceneKit
import UIKit

/// Soft HT SoftWreathBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEWBlooms(on: root)
        addJEWStems(on: root)
        addJEWLeaves(on: root)
        addJEWBees(on: root)
        addJEWDew(on: root)
        addJEWGrass(on: root)
        addJEWButterfly(on: root)
        addJEWStone(on: root)
        addJEWSoil(on: root)
        addJEWCloth(on: root)
        addJEWBase(on: root)
        addJEWShadow(on: root)
        polishSoftWreathBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEWStems(on root: SCNNode) {
        if root.childNode(withName: "htJEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEWBees(on root: SCNNode) {
        if root.childNode(withName: "htJEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEWDew(on root: SCNNode) {
        if root.childNode(withName: "htJEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEWStone(on root: SCNNode) {
        if root.childNode(withName: "htJEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEWBase(on root: SCNNode) {
        if root.childNode(withName: "htJEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWreathBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
