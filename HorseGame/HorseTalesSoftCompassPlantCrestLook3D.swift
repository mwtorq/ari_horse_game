import SceneKit
import UIKit

/// Soft HT SoftCompassPlantCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassPlantCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCpkBlooms(on: root)
        addCpkStems(on: root)
        addCpkLeaves(on: root)
        addCpkBees(on: root)
        addCpkDew(on: root)
        addCpkGrass(on: root)
        addCpkButterfly(on: root)
        addCpkStone(on: root)
        addCpkSoil(on: root)
        addCpkCloth(on: root)
        addCpkBase(on: root)
        addCpkShadow(on: root)
        polishSoftCompassPlantCrestMaterials(on: root)
    }

    private static func addCpkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassPlantCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpkStems(on root: SCNNode) {
        if root.childNode(withName: "htCpkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassPlantCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassPlantCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpkBees(on root: SCNNode) {
        if root.childNode(withName: "htCpkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassPlantCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpkDew(on root: SCNNode) {
        if root.childNode(withName: "htCpkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassPlantCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpkGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassPlantCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassPlantCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpkStone(on root: SCNNode) {
        if root.childNode(withName: "htCpkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassPlantCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpkSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassPlantCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpkCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassPlantCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpkBase(on root: SCNNode) {
        if root.childNode(withName: "htCpkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassPlantCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpkShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpkShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassPlantCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassPlantCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
