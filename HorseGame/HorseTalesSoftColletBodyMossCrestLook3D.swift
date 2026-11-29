import SceneKit
import UIKit

/// Soft HT SoftColletBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColletBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIWBlooms(on: root)
        addEIWStems(on: root)
        addEIWLeaves(on: root)
        addEIWBees(on: root)
        addEIWDew(on: root)
        addEIWGrass(on: root)
        addEIWButterfly(on: root)
        addEIWStone(on: root)
        addEIWSoil(on: root)
        addEIWCloth(on: root)
        addEIWBase(on: root)
        addEIWShadow(on: root)
        polishSoftColletBodyMossCrestMaterials(on: root)
    }

    private static func addEIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softColletBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIWStems(on root: SCNNode) {
        if root.childNode(withName: "htEIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softColletBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softColletBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIWBees(on root: SCNNode) {
        if root.childNode(withName: "htEIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softColletBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIWDew(on root: SCNNode) {
        if root.childNode(withName: "htEIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softColletBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softColletBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softColletBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIWStone(on root: SCNNode) {
        if root.childNode(withName: "htEIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softColletBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColletBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColletBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIWBase(on root: SCNNode) {
        if root.childNode(withName: "htEIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColletBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softColletBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColletBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
