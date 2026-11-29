import SceneKit
import UIKit

/// Soft HT SoftHardyToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardyToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCLBlooms(on: root)
        addCCLStems(on: root)
        addCCLLeaves(on: root)
        addCCLBees(on: root)
        addCCLDew(on: root)
        addCCLGrass(on: root)
        addCCLButterfly(on: root)
        addCCLStone(on: root)
        addCCLSoil(on: root)
        addCCLCloth(on: root)
        addCCLBase(on: root)
        addCCLShadow(on: root)
        polishSoftHardyToolMossCrestMaterials(on: root)
    }

    private static func addCCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardyToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCLStems(on root: SCNNode) {
        if root.childNode(withName: "htCCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardyToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardyToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCLBees(on root: SCNNode) {
        if root.childNode(withName: "htCCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardyToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCLDew(on root: SCNNode) {
        if root.childNode(withName: "htCCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardyToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardyToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardyToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCLStone(on root: SCNNode) {
        if root.childNode(withName: "htCCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardyToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardyToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardyToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCLBase(on root: SCNNode) {
        if root.childNode(withName: "htCCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardyToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHardyToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardyToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
