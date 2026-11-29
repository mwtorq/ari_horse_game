import SceneKit
import UIKit

/// Soft HT SoftNumberHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMYBlooms(on: root)
        addIMYStems(on: root)
        addIMYLeaves(on: root)
        addIMYBees(on: root)
        addIMYDew(on: root)
        addIMYGrass(on: root)
        addIMYButterfly(on: root)
        addIMYStone(on: root)
        addIMYSoil(on: root)
        addIMYCloth(on: root)
        addIMYBase(on: root)
        addIMYShadow(on: root)
        polishSoftNumberHangerMossCrestMaterials(on: root)
    }

    private static func addIMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMYStems(on root: SCNNode) {
        if root.childNode(withName: "htIMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMYBees(on root: SCNNode) {
        if root.childNode(withName: "htIMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMYDew(on root: SCNNode) {
        if root.childNode(withName: "htIMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMYStone(on root: SCNNode) {
        if root.childNode(withName: "htIMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMYBase(on root: SCNNode) {
        if root.childNode(withName: "htIMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNumberHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
