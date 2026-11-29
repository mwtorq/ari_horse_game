import SceneKit
import UIKit

/// Soft HT SoftBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbwBlooms(on: root)
        addHbwStems(on: root)
        addHbwLeaves(on: root)
        addHbwBees(on: root)
        addHbwDew(on: root)
        addHbwGrass(on: root)
        addHbwButterfly(on: root)
        addHbwStone(on: root)
        addHbwSoil(on: root)
        addHbwCloth(on: root)
        addHbwBase(on: root)
        addHbwShadow(on: root)
        polishSoftBarnMossCrestMaterials(on: root)
    }

    private static func addHbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbwStems(on root: SCNNode) {
        if root.childNode(withName: "htHbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbwBees(on root: SCNNode) {
        if root.childNode(withName: "htHbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbwDew(on root: SCNNode) {
        if root.childNode(withName: "htHbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbwStone(on root: SCNNode) {
        if root.childNode(withName: "htHbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbwBase(on root: SCNNode) {
        if root.childNode(withName: "htHbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
