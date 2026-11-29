import SceneKit
import UIKit

/// Soft HT SoftWaterPipeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPipeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXCBlooms(on: root)
        addGXCStems(on: root)
        addGXCLeaves(on: root)
        addGXCBees(on: root)
        addGXCDew(on: root)
        addGXCGrass(on: root)
        addGXCButterfly(on: root)
        addGXCStone(on: root)
        addGXCSoil(on: root)
        addGXCCloth(on: root)
        addGXCBase(on: root)
        addGXCShadow(on: root)
        polishSoftWaterPipeBarnMossCrestMaterials(on: root)
    }

    private static func addGXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPipeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXCStems(on root: SCNNode) {
        if root.childNode(withName: "htGXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPipeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPipeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXCBees(on root: SCNNode) {
        if root.childNode(withName: "htGXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPipeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXCDew(on root: SCNNode) {
        if root.childNode(withName: "htGXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPipeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPipeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPipeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXCStone(on root: SCNNode) {
        if root.childNode(withName: "htGXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPipeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPipeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPipeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXCBase(on root: SCNNode) {
        if root.childNode(withName: "htGXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPipeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPipeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPipeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
