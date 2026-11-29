import SceneKit
import UIKit

/// Soft HT SoftValiseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValiseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWfqBlooms(on: root)
        addWfqStems(on: root)
        addWfqLeaves(on: root)
        addWfqBees(on: root)
        addWfqDew(on: root)
        addWfqGrass(on: root)
        addWfqButterfly(on: root)
        addWfqStone(on: root)
        addWfqSoil(on: root)
        addWfqCloth(on: root)
        addWfqBase(on: root)
        addWfqShadow(on: root)
        polishSoftValiseMossCrestMaterials(on: root)
    }

    private static func addWfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softValiseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfqStems(on root: SCNNode) {
        if root.childNode(withName: "htWfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softValiseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softValiseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWfqBees(on root: SCNNode) {
        if root.childNode(withName: "htWfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softValiseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfqDew(on root: SCNNode) {
        if root.childNode(withName: "htWfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softValiseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softValiseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softValiseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfqStone(on root: SCNNode) {
        if root.childNode(withName: "htWfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softValiseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValiseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValiseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfqBase(on root: SCNNode) {
        if root.childNode(withName: "htWfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValiseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValiseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValiseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
