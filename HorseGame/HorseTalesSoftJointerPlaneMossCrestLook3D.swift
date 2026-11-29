import SceneKit
import UIKit

/// Soft HT SoftJointerPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJointerPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCIBlooms(on: root)
        addDCIStems(on: root)
        addDCILeaves(on: root)
        addDCIBees(on: root)
        addDCIDew(on: root)
        addDCIGrass(on: root)
        addDCIButterfly(on: root)
        addDCIStone(on: root)
        addDCISoil(on: root)
        addDCICloth(on: root)
        addDCIBase(on: root)
        addDCIShadow(on: root)
        polishSoftJointerPlaneMossCrestMaterials(on: root)
    }

    private static func addDCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJointerPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCIStems(on root: SCNNode) {
        if root.childNode(withName: "htDCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJointerPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJointerPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCIBees(on root: SCNNode) {
        if root.childNode(withName: "htDCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJointerPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCIDew(on root: SCNNode) {
        if root.childNode(withName: "htDCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJointerPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJointerPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJointerPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCIStone(on root: SCNNode) {
        if root.childNode(withName: "htDCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJointerPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCISoil(on root: SCNNode) {
        if root.childNode(withName: "htDCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJointerPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCICloth(on root: SCNNode) {
        if root.childNode(withName: "htDCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJointerPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCIBase(on root: SCNNode) {
        if root.childNode(withName: "htDCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJointerPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJointerPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJointerPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
