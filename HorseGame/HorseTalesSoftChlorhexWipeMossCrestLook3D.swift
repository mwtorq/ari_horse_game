import SceneKit
import UIKit

/// Soft HT SoftChlorhexWipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChlorhexWipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIRBlooms(on: root)
        addCIRStems(on: root)
        addCIRLeaves(on: root)
        addCIRBees(on: root)
        addCIRDew(on: root)
        addCIRGrass(on: root)
        addCIRButterfly(on: root)
        addCIRStone(on: root)
        addCIRSoil(on: root)
        addCIRCloth(on: root)
        addCIRBase(on: root)
        addCIRShadow(on: root)
        polishSoftChlorhexWipeMossCrestMaterials(on: root)
    }

    private static func addCIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChlorhexWipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIRStems(on root: SCNNode) {
        if root.childNode(withName: "htCIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChlorhexWipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChlorhexWipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIRBees(on root: SCNNode) {
        if root.childNode(withName: "htCIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChlorhexWipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIRDew(on root: SCNNode) {
        if root.childNode(withName: "htCIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChlorhexWipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChlorhexWipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChlorhexWipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIRStone(on root: SCNNode) {
        if root.childNode(withName: "htCIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChlorhexWipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChlorhexWipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChlorhexWipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIRBase(on root: SCNNode) {
        if root.childNode(withName: "htCIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChlorhexWipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChlorhexWipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChlorhexWipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
