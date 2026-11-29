import SceneKit
import UIKit

/// Soft HT SoftChickadeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickadeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFtaBlooms(on: root)
        addFtaStems(on: root)
        addFtaLeaves(on: root)
        addFtaBees(on: root)
        addFtaDew(on: root)
        addFtaGrass(on: root)
        addFtaButterfly(on: root)
        addFtaStone(on: root)
        addFtaSoil(on: root)
        addFtaCloth(on: root)
        addFtaBase(on: root)
        addFtaShadow(on: root)
        polishSoftChickadeeMossCrestMaterials(on: root)
    }

    private static func addFtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickadeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtaStems(on root: SCNNode) {
        if root.childNode(withName: "htFtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickadeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickadeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFtaBees(on root: SCNNode) {
        if root.childNode(withName: "htFtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickadeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtaDew(on root: SCNNode) {
        if root.childNode(withName: "htFtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickadeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htFtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickadeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickadeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtaStone(on root: SCNNode) {
        if root.childNode(withName: "htFtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickadeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htFtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickadeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htFtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickadeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtaBase(on root: SCNNode) {
        if root.childNode(withName: "htFtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickadeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htFtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChickadeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickadeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
