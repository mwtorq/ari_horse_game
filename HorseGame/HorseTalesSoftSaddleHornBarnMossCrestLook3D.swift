import SceneKit
import UIKit

/// Soft HT SoftSaddleHornBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleHornBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPLBlooms(on: root)
        addHPLStems(on: root)
        addHPLLeaves(on: root)
        addHPLBees(on: root)
        addHPLDew(on: root)
        addHPLGrass(on: root)
        addHPLButterfly(on: root)
        addHPLStone(on: root)
        addHPLSoil(on: root)
        addHPLCloth(on: root)
        addHPLBase(on: root)
        addHPLShadow(on: root)
        polishSoftSaddleHornBarnMossCrestMaterials(on: root)
    }

    private static func addHPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleHornBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPLStems(on root: SCNNode) {
        if root.childNode(withName: "htHPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleHornBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleHornBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPLBees(on root: SCNNode) {
        if root.childNode(withName: "htHPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleHornBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPLDew(on root: SCNNode) {
        if root.childNode(withName: "htHPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleHornBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleHornBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleHornBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPLStone(on root: SCNNode) {
        if root.childNode(withName: "htHPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleHornBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleHornBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleHornBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPLBase(on root: SCNNode) {
        if root.childNode(withName: "htHPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleHornBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleHornBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleHornBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
