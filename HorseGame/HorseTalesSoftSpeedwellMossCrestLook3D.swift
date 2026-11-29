import SceneKit
import UIKit

/// Soft HT SoftSpeedwellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeedwellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFteBlooms(on: root)
        addFteStems(on: root)
        addFteLeaves(on: root)
        addFteBees(on: root)
        addFteDew(on: root)
        addFteGrass(on: root)
        addFteButterfly(on: root)
        addFteStone(on: root)
        addFteSoil(on: root)
        addFteCloth(on: root)
        addFteBase(on: root)
        addFteShadow(on: root)
        polishSoftSpeedwellMossCrestMaterials(on: root)
    }

    private static func addFteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeedwellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFteStems(on root: SCNNode) {
        if root.childNode(withName: "htFteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeedwellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeedwellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFteBees(on root: SCNNode) {
        if root.childNode(withName: "htFteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeedwellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFteDew(on root: SCNNode) {
        if root.childNode(withName: "htFteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeedwellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFteGrass(on root: SCNNode) {
        if root.childNode(withName: "htFteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeedwellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeedwellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFteStone(on root: SCNNode) {
        if root.childNode(withName: "htFteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeedwellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFteSoil(on root: SCNNode) {
        if root.childNode(withName: "htFteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpeedwellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFteCloth(on root: SCNNode) {
        if root.childNode(withName: "htFteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpeedwellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFteBase(on root: SCNNode) {
        if root.childNode(withName: "htFteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpeedwellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFteShadow(on root: SCNNode) {
        if root.childNode(withName: "htFteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFteShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpeedwellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeedwellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
