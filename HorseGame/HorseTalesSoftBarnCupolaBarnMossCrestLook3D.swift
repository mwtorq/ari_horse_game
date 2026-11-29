import SceneKit
import UIKit

/// Soft HT SoftBarnCupolaBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnCupolaBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNYBlooms(on: root)
        addGNYStems(on: root)
        addGNYLeaves(on: root)
        addGNYBees(on: root)
        addGNYDew(on: root)
        addGNYGrass(on: root)
        addGNYButterfly(on: root)
        addGNYStone(on: root)
        addGNYSoil(on: root)
        addGNYCloth(on: root)
        addGNYBase(on: root)
        addGNYShadow(on: root)
        polishSoftBarnCupolaBarnMossCrestMaterials(on: root)
    }

    private static func addGNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnCupolaBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNYStems(on root: SCNNode) {
        if root.childNode(withName: "htGNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnCupolaBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnCupolaBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNYBees(on root: SCNNode) {
        if root.childNode(withName: "htGNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnCupolaBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNYDew(on root: SCNNode) {
        if root.childNode(withName: "htGNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnCupolaBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnCupolaBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnCupolaBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNYStone(on root: SCNNode) {
        if root.childNode(withName: "htGNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnCupolaBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnCupolaBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnCupolaBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNYBase(on root: SCNNode) {
        if root.childNode(withName: "htGNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnCupolaBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnCupolaBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnCupolaBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
