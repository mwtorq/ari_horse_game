import SceneKit
import UIKit

/// Soft HT SoftAbaloneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbaloneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCyiBlooms(on: root)
        addCyiStems(on: root)
        addCyiLeaves(on: root)
        addCyiBees(on: root)
        addCyiDew(on: root)
        addCyiGrass(on: root)
        addCyiButterfly(on: root)
        addCyiStone(on: root)
        addCyiSoil(on: root)
        addCyiCloth(on: root)
        addCyiBase(on: root)
        addCyiShadow(on: root)
        polishSoftAbaloneMossCrestMaterials(on: root)
    }

    private static func addCyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbaloneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyiStems(on root: SCNNode) {
        if root.childNode(withName: "htCyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbaloneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbaloneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCyiBees(on root: SCNNode) {
        if root.childNode(withName: "htCyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbaloneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyiDew(on root: SCNNode) {
        if root.childNode(withName: "htCyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbaloneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbaloneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbaloneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyiStone(on root: SCNNode) {
        if root.childNode(withName: "htCyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbaloneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAbaloneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAbaloneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyiBase(on root: SCNNode) {
        if root.childNode(withName: "htCyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAbaloneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAbaloneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbaloneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
