import SceneKit
import UIKit

/// Soft HT SoftKilldeerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKilldeerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNtaBlooms(on: root)
        addNtaStems(on: root)
        addNtaLeaves(on: root)
        addNtaBees(on: root)
        addNtaDew(on: root)
        addNtaGrass(on: root)
        addNtaButterfly(on: root)
        addNtaStone(on: root)
        addNtaSoil(on: root)
        addNtaCloth(on: root)
        addNtaBase(on: root)
        addNtaShadow(on: root)
        polishSoftKilldeerMossCrestMaterials(on: root)
    }

    private static func addNtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKilldeerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtaStems(on root: SCNNode) {
        if root.childNode(withName: "htNtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKilldeerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKilldeerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtaBees(on root: SCNNode) {
        if root.childNode(withName: "htNtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKilldeerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtaDew(on root: SCNNode) {
        if root.childNode(withName: "htNtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKilldeerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKilldeerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKilldeerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtaStone(on root: SCNNode) {
        if root.childNode(withName: "htNtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKilldeerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKilldeerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKilldeerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtaBase(on root: SCNNode) {
        if root.childNode(withName: "htNtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKilldeerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKilldeerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKilldeerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
