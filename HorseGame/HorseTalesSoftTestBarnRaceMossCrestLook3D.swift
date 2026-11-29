import SceneKit
import UIKit

/// Soft HT SoftTestBarnRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTestBarnRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJYBlooms(on: root)
        addGJYStems(on: root)
        addGJYLeaves(on: root)
        addGJYBees(on: root)
        addGJYDew(on: root)
        addGJYGrass(on: root)
        addGJYButterfly(on: root)
        addGJYStone(on: root)
        addGJYSoil(on: root)
        addGJYCloth(on: root)
        addGJYBase(on: root)
        addGJYShadow(on: root)
        polishSoftTestBarnRaceMossCrestMaterials(on: root)
    }

    private static func addGJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTestBarnRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJYStems(on root: SCNNode) {
        if root.childNode(withName: "htGJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTestBarnRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTestBarnRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJYBees(on root: SCNNode) {
        if root.childNode(withName: "htGJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTestBarnRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJYDew(on root: SCNNode) {
        if root.childNode(withName: "htGJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTestBarnRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTestBarnRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTestBarnRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJYStone(on root: SCNNode) {
        if root.childNode(withName: "htGJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTestBarnRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTestBarnRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTestBarnRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJYBase(on root: SCNNode) {
        if root.childNode(withName: "htGJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTestBarnRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTestBarnRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTestBarnRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
