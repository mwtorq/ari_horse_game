import SceneKit
import UIKit

/// Soft HT SoftEinkornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEinkornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEioBlooms(on: root)
        addEioStems(on: root)
        addEioLeaves(on: root)
        addEioBees(on: root)
        addEioDew(on: root)
        addEioGrass(on: root)
        addEioButterfly(on: root)
        addEioStone(on: root)
        addEioSoil(on: root)
        addEioCloth(on: root)
        addEioBase(on: root)
        addEioShadow(on: root)
        polishSoftEinkornCrestMaterials(on: root)
    }

    private static func addEioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEinkornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEioStems(on root: SCNNode) {
        if root.childNode(withName: "htEioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEinkornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEinkornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEioBees(on root: SCNNode) {
        if root.childNode(withName: "htEioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEinkornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEioDew(on root: SCNNode) {
        if root.childNode(withName: "htEioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEinkornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEioGrass(on root: SCNNode) {
        if root.childNode(withName: "htEioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEinkornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEinkornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEioStone(on root: SCNNode) {
        if root.childNode(withName: "htEioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEinkornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEioSoil(on root: SCNNode) {
        if root.childNode(withName: "htEioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEinkornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEioCloth(on root: SCNNode) {
        if root.childNode(withName: "htEioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEinkornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEioBase(on root: SCNNode) {
        if root.childNode(withName: "htEioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEinkornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEioShadow(on root: SCNNode) {
        if root.childNode(withName: "htEioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEioShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEinkornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEinkornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
