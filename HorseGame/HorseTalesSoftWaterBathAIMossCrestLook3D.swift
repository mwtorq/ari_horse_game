import SceneKit
import UIKit

/// Soft HT SoftWaterBathAIMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBathAIMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFIBlooms(on: root)
        addGFIStems(on: root)
        addGFILeaves(on: root)
        addGFIBees(on: root)
        addGFIDew(on: root)
        addGFIGrass(on: root)
        addGFIButterfly(on: root)
        addGFIStone(on: root)
        addGFISoil(on: root)
        addGFICloth(on: root)
        addGFIBase(on: root)
        addGFIShadow(on: root)
        polishSoftWaterBathAIMossCrestMaterials(on: root)
    }

    private static func addGFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBathAIMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFIStems(on root: SCNNode) {
        if root.childNode(withName: "htGFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBathAIMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBathAIMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFIBees(on root: SCNNode) {
        if root.childNode(withName: "htGFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBathAIMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFIDew(on root: SCNNode) {
        if root.childNode(withName: "htGFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBathAIMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBathAIMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBathAIMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFIStone(on root: SCNNode) {
        if root.childNode(withName: "htGFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBathAIMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFISoil(on root: SCNNode) {
        if root.childNode(withName: "htGFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBathAIMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFICloth(on root: SCNNode) {
        if root.childNode(withName: "htGFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBathAIMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFIBase(on root: SCNNode) {
        if root.childNode(withName: "htGFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBathAIMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBathAIMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBathAIMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
