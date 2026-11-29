import SceneKit
import UIKit

/// Soft HT SoftSageBushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSageBushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNejBlooms(on: root)
        addNejStems(on: root)
        addNejLeaves(on: root)
        addNejBees(on: root)
        addNejDew(on: root)
        addNejGrass(on: root)
        addNejButterfly(on: root)
        addNejStone(on: root)
        addNejSoil(on: root)
        addNejCloth(on: root)
        addNejBase(on: root)
        addNejShadow(on: root)
        polishSoftSageBushMossCrestMaterials(on: root)
    }

    private static func addNejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSageBushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNejStems(on root: SCNNode) {
        if root.childNode(withName: "htNejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSageBushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSageBushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNejBees(on root: SCNNode) {
        if root.childNode(withName: "htNejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSageBushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNejDew(on root: SCNNode) {
        if root.childNode(withName: "htNejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSageBushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNejGrass(on root: SCNNode) {
        if root.childNode(withName: "htNejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSageBushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSageBushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNejStone(on root: SCNNode) {
        if root.childNode(withName: "htNejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSageBushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNejSoil(on root: SCNNode) {
        if root.childNode(withName: "htNejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNejCloth(on root: SCNNode) {
        if root.childNode(withName: "htNejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNejBase(on root: SCNNode) {
        if root.childNode(withName: "htNejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNejShadow(on root: SCNNode) {
        if root.childNode(withName: "htNejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNejShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSageBushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSageBushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
