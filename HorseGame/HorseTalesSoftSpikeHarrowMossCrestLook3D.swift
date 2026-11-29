import SceneKit
import UIKit

/// Soft HT SoftSpikeHarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpikeHarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZYBlooms(on: root)
        addBZYStems(on: root)
        addBZYLeaves(on: root)
        addBZYBees(on: root)
        addBZYDew(on: root)
        addBZYGrass(on: root)
        addBZYButterfly(on: root)
        addBZYStone(on: root)
        addBZYSoil(on: root)
        addBZYCloth(on: root)
        addBZYBase(on: root)
        addBZYShadow(on: root)
        polishSoftSpikeHarrowMossCrestMaterials(on: root)
    }

    private static func addBZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpikeHarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZYStems(on root: SCNNode) {
        if root.childNode(withName: "htBZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpikeHarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpikeHarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZYBees(on root: SCNNode) {
        if root.childNode(withName: "htBZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpikeHarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZYDew(on root: SCNNode) {
        if root.childNode(withName: "htBZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpikeHarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpikeHarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpikeHarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZYStone(on root: SCNNode) {
        if root.childNode(withName: "htBZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpikeHarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeHarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeHarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZYBase(on root: SCNNode) {
        if root.childNode(withName: "htBZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeHarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeHarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpikeHarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
