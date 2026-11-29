import SceneKit
import UIKit

/// Soft HT SoftDaciteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDaciteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAwiBlooms(on: root)
        addAwiStems(on: root)
        addAwiLeaves(on: root)
        addAwiBees(on: root)
        addAwiDew(on: root)
        addAwiGrass(on: root)
        addAwiButterfly(on: root)
        addAwiStone(on: root)
        addAwiSoil(on: root)
        addAwiCloth(on: root)
        addAwiBase(on: root)
        addAwiShadow(on: root)
        polishSoftDaciteMossCrestMaterials(on: root)
    }

    private static func addAwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDaciteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAwiStems(on root: SCNNode) {
        if root.childNode(withName: "htAwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDaciteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDaciteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAwiBees(on root: SCNNode) {
        if root.childNode(withName: "htAwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDaciteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAwiDew(on root: SCNNode) {
        if root.childNode(withName: "htAwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDaciteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDaciteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDaciteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAwiStone(on root: SCNNode) {
        if root.childNode(withName: "htAwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDaciteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDaciteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDaciteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAwiBase(on root: SCNNode) {
        if root.childNode(withName: "htAwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDaciteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAwiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDaciteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDaciteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
