import SceneKit
import UIKit

/// Soft HT SoftColanderStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColanderStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVOBlooms(on: root)
        addDVOStems(on: root)
        addDVOLeaves(on: root)
        addDVOBees(on: root)
        addDVODew(on: root)
        addDVOGrass(on: root)
        addDVOButterfly(on: root)
        addDVOStone(on: root)
        addDVOSoil(on: root)
        addDVOCloth(on: root)
        addDVOBase(on: root)
        addDVOShadow(on: root)
        polishSoftColanderStandMossCrestMaterials(on: root)
    }

    private static func addDVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softColanderStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVOStems(on root: SCNNode) {
        if root.childNode(withName: "htDVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softColanderStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softColanderStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVOBees(on root: SCNNode) {
        if root.childNode(withName: "htDVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softColanderStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVODew(on root: SCNNode) {
        if root.childNode(withName: "htDVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softColanderStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softColanderStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softColanderStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVOStone(on root: SCNNode) {
        if root.childNode(withName: "htDVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softColanderStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColanderStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColanderStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVOBase(on root: SCNNode) {
        if root.childNode(withName: "htDVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColanderStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColanderStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColanderStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
