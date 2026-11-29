import SceneKit
import UIKit

/// Soft HT SoftKelpMealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKelpMealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQSBlooms(on: root)
        addDQSStems(on: root)
        addDQSLeaves(on: root)
        addDQSBees(on: root)
        addDQSDew(on: root)
        addDQSGrass(on: root)
        addDQSButterfly(on: root)
        addDQSStone(on: root)
        addDQSSoil(on: root)
        addDQSCloth(on: root)
        addDQSBase(on: root)
        addDQSShadow(on: root)
        polishSoftKelpMealMossCrestMaterials(on: root)
    }

    private static func addDQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKelpMealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQSStems(on root: SCNNode) {
        if root.childNode(withName: "htDQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKelpMealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKelpMealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQSBees(on root: SCNNode) {
        if root.childNode(withName: "htDQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKelpMealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQSDew(on root: SCNNode) {
        if root.childNode(withName: "htDQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKelpMealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKelpMealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKelpMealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQSStone(on root: SCNNode) {
        if root.childNode(withName: "htDQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKelpMealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKelpMealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKelpMealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQSBase(on root: SCNNode) {
        if root.childNode(withName: "htDQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKelpMealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKelpMealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKelpMealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
