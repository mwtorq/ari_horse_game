import SceneKit
import UIKit

/// Soft HT SoftFoxgloveSpireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxgloveSpireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVmiBlooms(on: root)
        addVmiStems(on: root)
        addVmiLeaves(on: root)
        addVmiBees(on: root)
        addVmiDew(on: root)
        addVmiGrass(on: root)
        addVmiButterfly(on: root)
        addVmiStone(on: root)
        addVmiSoil(on: root)
        addVmiCloth(on: root)
        addVmiBase(on: root)
        addVmiShadow(on: root)
        polishSoftFoxgloveSpireMossCrestMaterials(on: root)
    }

    private static func addVmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxgloveSpireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVmiStems(on root: SCNNode) {
        if root.childNode(withName: "htVmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxgloveSpireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxgloveSpireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVmiBees(on root: SCNNode) {
        if root.childNode(withName: "htVmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxgloveSpireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVmiDew(on root: SCNNode) {
        if root.childNode(withName: "htVmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxgloveSpireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxgloveSpireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxgloveSpireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVmiStone(on root: SCNNode) {
        if root.childNode(withName: "htVmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxgloveSpireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoxgloveSpireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoxgloveSpireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVmiBase(on root: SCNNode) {
        if root.childNode(withName: "htVmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoxgloveSpireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVmiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFoxgloveSpireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxgloveSpireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
