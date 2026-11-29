import SceneKit
import UIKit

/// Soft HT SoftOwlHootsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlHootsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addItaBlooms(on: root)
        addItaStems(on: root)
        addItaLeaves(on: root)
        addItaBees(on: root)
        addItaDew(on: root)
        addItaGrass(on: root)
        addItaButterfly(on: root)
        addItaStone(on: root)
        addItaSoil(on: root)
        addItaCloth(on: root)
        addItaBase(on: root)
        addItaShadow(on: root)
        polishSoftOwlHootsMossCrestMaterials(on: root)
    }

    private static func addItaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htItaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlHootsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItaStems(on root: SCNNode) {
        if root.childNode(withName: "htItaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlHootsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htItaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlHootsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addItaBees(on root: SCNNode) {
        if root.childNode(withName: "htItaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlHootsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItaDew(on root: SCNNode) {
        if root.childNode(withName: "htItaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlHootsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addItaGrass(on root: SCNNode) {
        if root.childNode(withName: "htItaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlHootsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addItaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htItaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlHootsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItaStone(on root: SCNNode) {
        if root.childNode(withName: "htItaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlHootsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItaSoil(on root: SCNNode) {
        if root.childNode(withName: "htItaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOwlHootsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItaCloth(on root: SCNNode) {
        if root.childNode(withName: "htItaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOwlHootsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItaBase(on root: SCNNode) {
        if root.childNode(withName: "htItaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOwlHootsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItaShadow(on root: SCNNode) {
        if root.childNode(withName: "htItaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOwlHootsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlHootsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
