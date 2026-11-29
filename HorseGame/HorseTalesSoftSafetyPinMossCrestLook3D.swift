import SceneKit
import UIKit

/// Soft HT SoftSafetyPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQLBlooms(on: root)
        addCQLStems(on: root)
        addCQLLeaves(on: root)
        addCQLBees(on: root)
        addCQLDew(on: root)
        addCQLGrass(on: root)
        addCQLButterfly(on: root)
        addCQLStone(on: root)
        addCQLSoil(on: root)
        addCQLCloth(on: root)
        addCQLBase(on: root)
        addCQLShadow(on: root)
        polishSoftSafetyPinMossCrestMaterials(on: root)
    }

    private static func addCQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQLStems(on root: SCNNode) {
        if root.childNode(withName: "htCQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQLBees(on root: SCNNode) {
        if root.childNode(withName: "htCQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQLDew(on root: SCNNode) {
        if root.childNode(withName: "htCQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQLStone(on root: SCNNode) {
        if root.childNode(withName: "htCQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafetyPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafetyPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQLBase(on root: SCNNode) {
        if root.childNode(withName: "htCQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafetyPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSafetyPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
