import SceneKit
import UIKit

/// Soft HT SoftFenGardenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenGardenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQZBlooms(on: root)
        addAQZStems(on: root)
        addAQZLeaves(on: root)
        addAQZBees(on: root)
        addAQZDew(on: root)
        addAQZGrass(on: root)
        addAQZButterfly(on: root)
        addAQZStone(on: root)
        addAQZSoil(on: root)
        addAQZCloth(on: root)
        addAQZBase(on: root)
        addAQZShadow(on: root)
        polishSoftFenGardenMossCrestMaterials(on: root)
    }

    private static func addAQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenGardenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQZStems(on root: SCNNode) {
        if root.childNode(withName: "htAQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenGardenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenGardenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQZBees(on root: SCNNode) {
        if root.childNode(withName: "htAQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenGardenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQZDew(on root: SCNNode) {
        if root.childNode(withName: "htAQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenGardenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenGardenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenGardenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQZStone(on root: SCNNode) {
        if root.childNode(withName: "htAQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenGardenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenGardenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenGardenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQZBase(on root: SCNNode) {
        if root.childNode(withName: "htAQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenGardenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenGardenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenGardenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
