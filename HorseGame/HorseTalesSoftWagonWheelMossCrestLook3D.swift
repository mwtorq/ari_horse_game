import SceneKit
import UIKit

/// Soft HT SoftWagonWheelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWagonWheelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJejBlooms(on: root)
        addJejStems(on: root)
        addJejLeaves(on: root)
        addJejBees(on: root)
        addJejDew(on: root)
        addJejGrass(on: root)
        addJejButterfly(on: root)
        addJejStone(on: root)
        addJejSoil(on: root)
        addJejCloth(on: root)
        addJejBase(on: root)
        addJejShadow(on: root)
        polishSoftWagonWheelMossCrestMaterials(on: root)
    }

    private static func addJejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWagonWheelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJejStems(on root: SCNNode) {
        if root.childNode(withName: "htJejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWagonWheelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWagonWheelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJejBees(on root: SCNNode) {
        if root.childNode(withName: "htJejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWagonWheelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJejDew(on root: SCNNode) {
        if root.childNode(withName: "htJejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWagonWheelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJejGrass(on root: SCNNode) {
        if root.childNode(withName: "htJejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWagonWheelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWagonWheelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJejStone(on root: SCNNode) {
        if root.childNode(withName: "htJejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWagonWheelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJejSoil(on root: SCNNode) {
        if root.childNode(withName: "htJejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonWheelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJejCloth(on root: SCNNode) {
        if root.childNode(withName: "htJejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonWheelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJejBase(on root: SCNNode) {
        if root.childNode(withName: "htJejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonWheelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJejShadow(on root: SCNNode) {
        if root.childNode(withName: "htJejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJejShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonWheelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWagonWheelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
