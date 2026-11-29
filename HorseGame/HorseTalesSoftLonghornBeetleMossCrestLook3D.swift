import SceneKit
import UIKit

/// Soft HT SoftLonghornBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLonghornBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbpBlooms(on: root)
        addWbpStems(on: root)
        addWbpLeaves(on: root)
        addWbpBees(on: root)
        addWbpDew(on: root)
        addWbpGrass(on: root)
        addWbpButterfly(on: root)
        addWbpStone(on: root)
        addWbpSoil(on: root)
        addWbpCloth(on: root)
        addWbpBase(on: root)
        addWbpShadow(on: root)
        polishSoftLonghornBeetleMossCrestMaterials(on: root)
    }

    private static func addWbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLonghornBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbpStems(on root: SCNNode) {
        if root.childNode(withName: "htWbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLonghornBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLonghornBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbpBees(on root: SCNNode) {
        if root.childNode(withName: "htWbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLonghornBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbpDew(on root: SCNNode) {
        if root.childNode(withName: "htWbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLonghornBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLonghornBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLonghornBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbpStone(on root: SCNNode) {
        if root.childNode(withName: "htWbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLonghornBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonghornBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonghornBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbpBase(on root: SCNNode) {
        if root.childNode(withName: "htWbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonghornBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLonghornBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLonghornBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
