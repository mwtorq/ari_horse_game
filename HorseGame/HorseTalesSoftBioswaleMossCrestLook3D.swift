import SceneKit
import UIKit

/// Soft HT SoftBioswaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBioswaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQJBlooms(on: root)
        addAQJStems(on: root)
        addAQJLeaves(on: root)
        addAQJBees(on: root)
        addAQJDew(on: root)
        addAQJGrass(on: root)
        addAQJButterfly(on: root)
        addAQJStone(on: root)
        addAQJSoil(on: root)
        addAQJCloth(on: root)
        addAQJBase(on: root)
        addAQJShadow(on: root)
        polishSoftBioswaleMossCrestMaterials(on: root)
    }

    private static func addAQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBioswaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQJStems(on root: SCNNode) {
        if root.childNode(withName: "htAQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBioswaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBioswaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQJBees(on root: SCNNode) {
        if root.childNode(withName: "htAQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBioswaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQJDew(on root: SCNNode) {
        if root.childNode(withName: "htAQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBioswaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBioswaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBioswaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQJStone(on root: SCNNode) {
        if root.childNode(withName: "htAQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBioswaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBioswaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBioswaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQJBase(on root: SCNNode) {
        if root.childNode(withName: "htAQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBioswaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBioswaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBioswaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
