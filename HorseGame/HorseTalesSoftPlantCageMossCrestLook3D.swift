import SceneKit
import UIKit

/// Soft HT SoftPlantCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPPBlooms(on: root)
        addDPPStems(on: root)
        addDPPLeaves(on: root)
        addDPPBees(on: root)
        addDPPDew(on: root)
        addDPPGrass(on: root)
        addDPPButterfly(on: root)
        addDPPStone(on: root)
        addDPPSoil(on: root)
        addDPPCloth(on: root)
        addDPPBase(on: root)
        addDPPShadow(on: root)
        polishSoftPlantCageMossCrestMaterials(on: root)
    }

    private static func addDPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPPStems(on root: SCNNode) {
        if root.childNode(withName: "htDPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPPBees(on root: SCNNode) {
        if root.childNode(withName: "htDPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPPDew(on root: SCNNode) {
        if root.childNode(withName: "htDPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPPStone(on root: SCNNode) {
        if root.childNode(withName: "htDPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPPBase(on root: SCNNode) {
        if root.childNode(withName: "htDPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
