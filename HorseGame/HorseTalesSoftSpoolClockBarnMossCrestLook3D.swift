import SceneKit
import UIKit

/// Soft HT SoftSpoolClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBQBlooms(on: root)
        addKBQStems(on: root)
        addKBQLeaves(on: root)
        addKBQBees(on: root)
        addKBQDew(on: root)
        addKBQGrass(on: root)
        addKBQButterfly(on: root)
        addKBQStone(on: root)
        addKBQSoil(on: root)
        addKBQCloth(on: root)
        addKBQBase(on: root)
        addKBQShadow(on: root)
        polishSoftSpoolClockBarnMossCrestMaterials(on: root)
    }

    private static func addKBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBQStems(on root: SCNNode) {
        if root.childNode(withName: "htKBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBQBees(on root: SCNNode) {
        if root.childNode(withName: "htKBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBQDew(on root: SCNNode) {
        if root.childNode(withName: "htKBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBQStone(on root: SCNNode) {
        if root.childNode(withName: "htKBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBQBase(on root: SCNNode) {
        if root.childNode(withName: "htKBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpoolClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
