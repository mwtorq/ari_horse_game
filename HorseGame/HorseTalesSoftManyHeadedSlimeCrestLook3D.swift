import SceneKit
import UIKit

/// Soft HT SoftManyHeadedSlimeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManyHeadedSlimeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTpwBlooms(on: root)
        addTpwStems(on: root)
        addTpwLeaves(on: root)
        addTpwBees(on: root)
        addTpwDew(on: root)
        addTpwGrass(on: root)
        addTpwButterfly(on: root)
        addTpwStone(on: root)
        addTpwSoil(on: root)
        addTpwCloth(on: root)
        addTpwBase(on: root)
        addTpwShadow(on: root)
        polishSoftManyHeadedSlimeCrestMaterials(on: root)
    }

    private static func addTpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softManyHeadedSlimeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpwStems(on root: SCNNode) {
        if root.childNode(withName: "htTpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softManyHeadedSlimeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softManyHeadedSlimeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTpwBees(on root: SCNNode) {
        if root.childNode(withName: "htTpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softManyHeadedSlimeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpwDew(on root: SCNNode) {
        if root.childNode(withName: "htTpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softManyHeadedSlimeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softManyHeadedSlimeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softManyHeadedSlimeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpwStone(on root: SCNNode) {
        if root.childNode(withName: "htTpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softManyHeadedSlimeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManyHeadedSlimeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManyHeadedSlimeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpwBase(on root: SCNNode) {
        if root.childNode(withName: "htTpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManyHeadedSlimeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManyHeadedSlimeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManyHeadedSlimeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
