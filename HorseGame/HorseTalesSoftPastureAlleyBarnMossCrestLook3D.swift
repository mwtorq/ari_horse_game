import SceneKit
import UIKit

/// Soft HT SoftPastureAlleyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureAlleyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZYBlooms(on: root)
        addGZYStems(on: root)
        addGZYLeaves(on: root)
        addGZYBees(on: root)
        addGZYDew(on: root)
        addGZYGrass(on: root)
        addGZYButterfly(on: root)
        addGZYStone(on: root)
        addGZYSoil(on: root)
        addGZYCloth(on: root)
        addGZYBase(on: root)
        addGZYShadow(on: root)
        polishSoftPastureAlleyBarnMossCrestMaterials(on: root)
    }

    private static func addGZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureAlleyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZYStems(on root: SCNNode) {
        if root.childNode(withName: "htGZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureAlleyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureAlleyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZYBees(on root: SCNNode) {
        if root.childNode(withName: "htGZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureAlleyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZYDew(on root: SCNNode) {
        if root.childNode(withName: "htGZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureAlleyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureAlleyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureAlleyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZYStone(on root: SCNNode) {
        if root.childNode(withName: "htGZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureAlleyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureAlleyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureAlleyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZYBase(on root: SCNNode) {
        if root.childNode(withName: "htGZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureAlleyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPastureAlleyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureAlleyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
