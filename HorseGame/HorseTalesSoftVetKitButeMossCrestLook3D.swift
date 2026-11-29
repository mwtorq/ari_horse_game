import SceneKit
import UIKit

/// Soft HT SoftVetKitButeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitButeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLXBlooms(on: root)
        addHLXStems(on: root)
        addHLXLeaves(on: root)
        addHLXBees(on: root)
        addHLXDew(on: root)
        addHLXGrass(on: root)
        addHLXButterfly(on: root)
        addHLXStone(on: root)
        addHLXSoil(on: root)
        addHLXCloth(on: root)
        addHLXBase(on: root)
        addHLXShadow(on: root)
        polishSoftVetKitButeMossCrestMaterials(on: root)
    }

    private static func addHLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitButeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLXStems(on root: SCNNode) {
        if root.childNode(withName: "htHLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitButeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitButeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLXBees(on root: SCNNode) {
        if root.childNode(withName: "htHLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitButeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLXDew(on root: SCNNode) {
        if root.childNode(withName: "htHLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitButeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitButeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitButeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLXStone(on root: SCNNode) {
        if root.childNode(withName: "htHLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitButeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitButeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitButeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLXBase(on root: SCNNode) {
        if root.childNode(withName: "htHLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitButeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softVetKitButeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitButeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
