import SceneKit
import UIKit

/// Soft HT SoftSwitchbackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwitchbackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWboBlooms(on: root)
        addWboStems(on: root)
        addWboLeaves(on: root)
        addWboBees(on: root)
        addWboDew(on: root)
        addWboGrass(on: root)
        addWboButterfly(on: root)
        addWboStone(on: root)
        addWboSoil(on: root)
        addWboCloth(on: root)
        addWboBase(on: root)
        addWboShadow(on: root)
        polishSoftSwitchbackMossCrestMaterials(on: root)
    }

    private static func addWboBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWboBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwitchbackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWboStems(on root: SCNNode) {
        if root.childNode(withName: "htWboStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwitchbackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWboLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWboLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwitchbackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWboBees(on root: SCNNode) {
        if root.childNode(withName: "htWboBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwitchbackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWboDew(on root: SCNNode) {
        if root.childNode(withName: "htWboDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwitchbackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWboGrass(on root: SCNNode) {
        if root.childNode(withName: "htWboGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwitchbackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWboButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWboButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwitchbackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWboStone(on root: SCNNode) {
        if root.childNode(withName: "htWboStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwitchbackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWboSoil(on root: SCNNode) {
        if root.childNode(withName: "htWboSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchbackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWboCloth(on root: SCNNode) {
        if root.childNode(withName: "htWboCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchbackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWboBase(on root: SCNNode) {
        if root.childNode(withName: "htWboBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchbackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWboShadow(on root: SCNNode) {
        if root.childNode(withName: "htWboShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWboShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwitchbackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwitchbackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
