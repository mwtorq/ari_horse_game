import SceneKit
import UIKit

/// Soft HT SoftPowderhornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowderhornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPoxBlooms(on: root)
        addPoxStems(on: root)
        addPoxLeaves(on: root)
        addPoxBees(on: root)
        addPoxDew(on: root)
        addPoxGrass(on: root)
        addPoxButterfly(on: root)
        addPoxStone(on: root)
        addPoxSoil(on: root)
        addPoxCloth(on: root)
        addPoxBase(on: root)
        addPoxShadow(on: root)
        polishSoftPowderhornCrestMaterials(on: root)
    }

    private static func addPoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowderhornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoxStems(on root: SCNNode) {
        if root.childNode(withName: "htPoxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowderhornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowderhornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPoxBees(on root: SCNNode) {
        if root.childNode(withName: "htPoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowderhornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoxDew(on root: SCNNode) {
        if root.childNode(withName: "htPoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowderhornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htPoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowderhornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowderhornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoxStone(on root: SCNNode) {
        if root.childNode(withName: "htPoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowderhornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htPoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderhornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htPoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderhornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPoxBase(on root: SCNNode) {
        if root.childNode(withName: "htPoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderhornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htPoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderhornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowderhornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
