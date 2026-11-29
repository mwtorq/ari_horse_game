import SceneKit
import UIKit

/// Soft HT SoftHorseradishCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseradishCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHrtBlooms(on: root)
        addHrtStems(on: root)
        addHrtLeaves(on: root)
        addHrtBees(on: root)
        addHrtDew(on: root)
        addHrtGrass(on: root)
        addHrtButterfly(on: root)
        addHrtStone(on: root)
        addHrtSoil(on: root)
        addHrtCloth(on: root)
        addHrtBase(on: root)
        addHrtShadow(on: root)
        polishSoftHorseradishCrestMaterials(on: root)
    }

    private static func addHrtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHrtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseradishCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrtStems(on root: SCNNode) {
        if root.childNode(withName: "htHrtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseradishCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHrtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseradishCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHrtBees(on root: SCNNode) {
        if root.childNode(withName: "htHrtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseradishCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrtDew(on root: SCNNode) {
        if root.childNode(withName: "htHrtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseradishCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHrtGrass(on root: SCNNode) {
        if root.childNode(withName: "htHrtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseradishCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHrtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHrtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseradishCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrtStone(on root: SCNNode) {
        if root.childNode(withName: "htHrtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseradishCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrtSoil(on root: SCNNode) {
        if root.childNode(withName: "htHrtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseradishCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrtCloth(on root: SCNNode) {
        if root.childNode(withName: "htHrtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseradishCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrtBase(on root: SCNNode) {
        if root.childNode(withName: "htHrtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseradishCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrtShadow(on root: SCNNode) {
        if root.childNode(withName: "htHrtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrtShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseradishCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseradishCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
