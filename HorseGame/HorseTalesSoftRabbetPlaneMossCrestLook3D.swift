import SceneKit
import UIKit

/// Soft HT SoftRabbetPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRabbetPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCJBlooms(on: root)
        addDCJStems(on: root)
        addDCJLeaves(on: root)
        addDCJBees(on: root)
        addDCJDew(on: root)
        addDCJGrass(on: root)
        addDCJButterfly(on: root)
        addDCJStone(on: root)
        addDCJSoil(on: root)
        addDCJCloth(on: root)
        addDCJBase(on: root)
        addDCJShadow(on: root)
        polishSoftRabbetPlaneMossCrestMaterials(on: root)
    }

    private static func addDCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRabbetPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCJStems(on root: SCNNode) {
        if root.childNode(withName: "htDCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRabbetPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRabbetPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCJBees(on root: SCNNode) {
        if root.childNode(withName: "htDCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRabbetPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCJDew(on root: SCNNode) {
        if root.childNode(withName: "htDCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRabbetPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRabbetPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRabbetPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCJStone(on root: SCNNode) {
        if root.childNode(withName: "htDCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRabbetPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRabbetPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRabbetPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCJBase(on root: SCNNode) {
        if root.childNode(withName: "htDCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRabbetPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRabbetPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRabbetPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
