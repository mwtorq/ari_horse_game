import SceneKit
import UIKit

/// Soft HT SoftPiquinCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPiquinCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPiqBlooms(on: root)
        addPiqStems(on: root)
        addPiqLeaves(on: root)
        addPiqBees(on: root)
        addPiqDew(on: root)
        addPiqGrass(on: root)
        addPiqButterfly(on: root)
        addPiqStone(on: root)
        addPiqSoil(on: root)
        addPiqCloth(on: root)
        addPiqBase(on: root)
        addPiqShadow(on: root)
        polishSoftPiquinCrestMaterials(on: root)
    }

    private static func addPiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPiquinCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPiqStems(on root: SCNNode) {
        if root.childNode(withName: "htPiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPiquinCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPiquinCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPiqBees(on root: SCNNode) {
        if root.childNode(withName: "htPiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPiquinCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPiqDew(on root: SCNNode) {
        if root.childNode(withName: "htPiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPiquinCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPiquinCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPiquinCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPiqStone(on root: SCNNode) {
        if root.childNode(withName: "htPiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPiquinCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPiquinCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPiquinCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPiqBase(on root: SCNNode) {
        if root.childNode(withName: "htPiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPiquinCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPiqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPiquinCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPiquinCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
