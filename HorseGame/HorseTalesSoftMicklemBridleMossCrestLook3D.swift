import SceneKit
import UIKit

/// Soft HT SoftMicklemBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMicklemBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIXBlooms(on: root)
        addFIXStems(on: root)
        addFIXLeaves(on: root)
        addFIXBees(on: root)
        addFIXDew(on: root)
        addFIXGrass(on: root)
        addFIXButterfly(on: root)
        addFIXStone(on: root)
        addFIXSoil(on: root)
        addFIXCloth(on: root)
        addFIXBase(on: root)
        addFIXShadow(on: root)
        polishSoftMicklemBridleMossCrestMaterials(on: root)
    }

    private static func addFIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMicklemBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIXStems(on root: SCNNode) {
        if root.childNode(withName: "htFIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMicklemBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMicklemBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIXBees(on root: SCNNode) {
        if root.childNode(withName: "htFIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMicklemBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIXDew(on root: SCNNode) {
        if root.childNode(withName: "htFIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMicklemBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMicklemBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMicklemBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIXStone(on root: SCNNode) {
        if root.childNode(withName: "htFIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMicklemBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMicklemBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMicklemBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIXBase(on root: SCNNode) {
        if root.childNode(withName: "htFIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMicklemBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMicklemBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMicklemBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
