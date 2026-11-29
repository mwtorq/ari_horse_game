import SceneKit
import UIKit

/// Soft HT SoftSugarBowlLidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarBowlLidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUXBlooms(on: root)
        addDUXStems(on: root)
        addDUXLeaves(on: root)
        addDUXBees(on: root)
        addDUXDew(on: root)
        addDUXGrass(on: root)
        addDUXButterfly(on: root)
        addDUXStone(on: root)
        addDUXSoil(on: root)
        addDUXCloth(on: root)
        addDUXBase(on: root)
        addDUXShadow(on: root)
        polishSoftSugarBowlLidMossCrestMaterials(on: root)
    }

    private static func addDUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarBowlLidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUXStems(on root: SCNNode) {
        if root.childNode(withName: "htDUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarBowlLidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarBowlLidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUXBees(on root: SCNNode) {
        if root.childNode(withName: "htDUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarBowlLidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUXDew(on root: SCNNode) {
        if root.childNode(withName: "htDUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarBowlLidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarBowlLidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarBowlLidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUXStone(on root: SCNNode) {
        if root.childNode(withName: "htDUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarBowlLidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBowlLidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBowlLidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUXBase(on root: SCNNode) {
        if root.childNode(withName: "htDUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBowlLidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBowlLidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarBowlLidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
