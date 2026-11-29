import SceneKit
import UIKit

/// Soft HT SoftChipotleMecoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipotleMecoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmcBlooms(on: root)
        addCmcStems(on: root)
        addCmcLeaves(on: root)
        addCmcBees(on: root)
        addCmcDew(on: root)
        addCmcGrass(on: root)
        addCmcButterfly(on: root)
        addCmcStone(on: root)
        addCmcSoil(on: root)
        addCmcCloth(on: root)
        addCmcBase(on: root)
        addCmcShadow(on: root)
        polishSoftChipotleMecoCrestMaterials(on: root)
    }

    private static func addCmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipotleMecoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmcStems(on root: SCNNode) {
        if root.childNode(withName: "htCmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipotleMecoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipotleMecoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmcBees(on root: SCNNode) {
        if root.childNode(withName: "htCmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipotleMecoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmcDew(on root: SCNNode) {
        if root.childNode(withName: "htCmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipotleMecoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipotleMecoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipotleMecoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmcStone(on root: SCNNode) {
        if root.childNode(withName: "htCmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipotleMecoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleMecoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleMecoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmcBase(on root: SCNNode) {
        if root.childNode(withName: "htCmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleMecoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChipotleMecoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipotleMecoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
