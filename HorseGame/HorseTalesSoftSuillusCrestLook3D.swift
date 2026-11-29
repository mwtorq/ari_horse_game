import SceneKit
import UIKit

/// Soft HT SoftSuillusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSuillusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSuiBlooms(on: root)
        addSuiStems(on: root)
        addSuiLeaves(on: root)
        addSuiBees(on: root)
        addSuiDew(on: root)
        addSuiGrass(on: root)
        addSuiButterfly(on: root)
        addSuiStone(on: root)
        addSuiSoil(on: root)
        addSuiCloth(on: root)
        addSuiBase(on: root)
        addSuiShadow(on: root)
        polishSoftSuillusCrestMaterials(on: root)
    }

    private static func addSuiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSuiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSuillusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuiStems(on root: SCNNode) {
        if root.childNode(withName: "htSuiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSuillusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSuiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSuillusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSuiBees(on root: SCNNode) {
        if root.childNode(withName: "htSuiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSuillusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuiDew(on root: SCNNode) {
        if root.childNode(withName: "htSuiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSuillusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSuiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSuiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSuillusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSuiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSuiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSuillusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuiStone(on root: SCNNode) {
        if root.childNode(withName: "htSuiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSuillusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSuiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSuillusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSuiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSuillusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuiBase(on root: SCNNode) {
        if root.childNode(withName: "htSuiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSuillusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSuiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSuillusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSuillusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
