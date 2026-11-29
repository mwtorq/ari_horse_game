import SceneKit
import UIKit

/// Soft HT SoftWaterPumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRKBlooms(on: root)
        addCRKStems(on: root)
        addCRKLeaves(on: root)
        addCRKBees(on: root)
        addCRKDew(on: root)
        addCRKGrass(on: root)
        addCRKButterfly(on: root)
        addCRKStone(on: root)
        addCRKSoil(on: root)
        addCRKCloth(on: root)
        addCRKBase(on: root)
        addCRKShadow(on: root)
        polishSoftWaterPumpMossCrestMaterials(on: root)
    }

    private static func addCRKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRKStems(on root: SCNNode) {
        if root.childNode(withName: "htCRKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRKBees(on root: SCNNode) {
        if root.childNode(withName: "htCRKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRKDew(on root: SCNNode) {
        if root.childNode(withName: "htCRKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRKStone(on root: SCNNode) {
        if root.childNode(withName: "htCRKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterPumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterPumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRKBase(on root: SCNNode) {
        if root.childNode(withName: "htCRKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterPumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterPumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
