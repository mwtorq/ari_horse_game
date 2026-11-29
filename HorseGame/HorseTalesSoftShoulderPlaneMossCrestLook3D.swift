import SceneKit
import UIKit

/// Soft HT SoftShoulderPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoulderPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCLBlooms(on: root)
        addDCLStems(on: root)
        addDCLLeaves(on: root)
        addDCLBees(on: root)
        addDCLDew(on: root)
        addDCLGrass(on: root)
        addDCLButterfly(on: root)
        addDCLStone(on: root)
        addDCLSoil(on: root)
        addDCLCloth(on: root)
        addDCLBase(on: root)
        addDCLShadow(on: root)
        polishSoftShoulderPlaneMossCrestMaterials(on: root)
    }

    private static func addDCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoulderPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCLStems(on root: SCNNode) {
        if root.childNode(withName: "htDCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoulderPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoulderPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCLBees(on root: SCNNode) {
        if root.childNode(withName: "htDCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoulderPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCLDew(on root: SCNNode) {
        if root.childNode(withName: "htDCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoulderPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoulderPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoulderPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCLStone(on root: SCNNode) {
        if root.childNode(withName: "htDCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoulderPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoulderPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoulderPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCLBase(on root: SCNNode) {
        if root.childNode(withName: "htDCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoulderPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoulderPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoulderPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
