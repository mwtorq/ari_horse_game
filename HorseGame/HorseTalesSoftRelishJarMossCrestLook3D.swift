import SceneKit
import UIKit

/// Soft HT SoftRelishJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRelishJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUQBlooms(on: root)
        addDUQStems(on: root)
        addDUQLeaves(on: root)
        addDUQBees(on: root)
        addDUQDew(on: root)
        addDUQGrass(on: root)
        addDUQButterfly(on: root)
        addDUQStone(on: root)
        addDUQSoil(on: root)
        addDUQCloth(on: root)
        addDUQBase(on: root)
        addDUQShadow(on: root)
        polishSoftRelishJarMossCrestMaterials(on: root)
    }

    private static func addDUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRelishJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUQStems(on root: SCNNode) {
        if root.childNode(withName: "htDUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRelishJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRelishJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUQBees(on root: SCNNode) {
        if root.childNode(withName: "htDUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRelishJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUQDew(on root: SCNNode) {
        if root.childNode(withName: "htDUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRelishJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRelishJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRelishJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUQStone(on root: SCNNode) {
        if root.childNode(withName: "htDUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRelishJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRelishJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRelishJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUQBase(on root: SCNNode) {
        if root.childNode(withName: "htDUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRelishJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRelishJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRelishJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
