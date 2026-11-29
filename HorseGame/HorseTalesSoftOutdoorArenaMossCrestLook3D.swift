import SceneKit
import UIKit

/// Soft HT SoftOutdoorArenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOutdoorArenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASZBlooms(on: root)
        addASZStems(on: root)
        addASZLeaves(on: root)
        addASZBees(on: root)
        addASZDew(on: root)
        addASZGrass(on: root)
        addASZButterfly(on: root)
        addASZStone(on: root)
        addASZSoil(on: root)
        addASZCloth(on: root)
        addASZBase(on: root)
        addASZShadow(on: root)
        polishSoftOutdoorArenaMossCrestMaterials(on: root)
    }

    private static func addASZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOutdoorArenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASZStems(on root: SCNNode) {
        if root.childNode(withName: "htASZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOutdoorArenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOutdoorArenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASZBees(on root: SCNNode) {
        if root.childNode(withName: "htASZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOutdoorArenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASZDew(on root: SCNNode) {
        if root.childNode(withName: "htASZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOutdoorArenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASZGrass(on root: SCNNode) {
        if root.childNode(withName: "htASZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOutdoorArenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOutdoorArenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASZStone(on root: SCNNode) {
        if root.childNode(withName: "htASZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOutdoorArenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASZSoil(on root: SCNNode) {
        if root.childNode(withName: "htASZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOutdoorArenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASZCloth(on root: SCNNode) {
        if root.childNode(withName: "htASZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOutdoorArenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASZBase(on root: SCNNode) {
        if root.childNode(withName: "htASZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOutdoorArenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASZShadow(on root: SCNNode) {
        if root.childNode(withName: "htASZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOutdoorArenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOutdoorArenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
