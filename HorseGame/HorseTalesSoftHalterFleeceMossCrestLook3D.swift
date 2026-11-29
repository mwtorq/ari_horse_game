import SceneKit
import UIKit

/// Soft HT SoftHalterFleeceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterFleeceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRVBlooms(on: root)
        addHRVStems(on: root)
        addHRVLeaves(on: root)
        addHRVBees(on: root)
        addHRVDew(on: root)
        addHRVGrass(on: root)
        addHRVButterfly(on: root)
        addHRVStone(on: root)
        addHRVSoil(on: root)
        addHRVCloth(on: root)
        addHRVBase(on: root)
        addHRVShadow(on: root)
        polishSoftHalterFleeceMossCrestMaterials(on: root)
    }

    private static func addHRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterFleeceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRVStems(on root: SCNNode) {
        if root.childNode(withName: "htHRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterFleeceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterFleeceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRVBees(on root: SCNNode) {
        if root.childNode(withName: "htHRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterFleeceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRVDew(on root: SCNNode) {
        if root.childNode(withName: "htHRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterFleeceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterFleeceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterFleeceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRVStone(on root: SCNNode) {
        if root.childNode(withName: "htHRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterFleeceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterFleeceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterFleeceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRVBase(on root: SCNNode) {
        if root.childNode(withName: "htHRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterFleeceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterFleeceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterFleeceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
