import SceneKit
import UIKit

/// Soft HT SoftPicnicBlanketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPicnicBlanketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVleBlooms(on: root)
        addVleStems(on: root)
        addVleLeaves(on: root)
        addVleBees(on: root)
        addVleDew(on: root)
        addVleGrass(on: root)
        addVleButterfly(on: root)
        addVleStone(on: root)
        addVleSoil(on: root)
        addVleCloth(on: root)
        addVleBase(on: root)
        addVleShadow(on: root)
        polishSoftPicnicBlanketMossCrestMaterials(on: root)
    }

    private static func addVleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPicnicBlanketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVleStems(on root: SCNNode) {
        if root.childNode(withName: "htVleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPicnicBlanketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPicnicBlanketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVleBees(on root: SCNNode) {
        if root.childNode(withName: "htVleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPicnicBlanketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVleDew(on root: SCNNode) {
        if root.childNode(withName: "htVleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPicnicBlanketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVleGrass(on root: SCNNode) {
        if root.childNode(withName: "htVleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPicnicBlanketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPicnicBlanketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVleStone(on root: SCNNode) {
        if root.childNode(withName: "htVleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPicnicBlanketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVleSoil(on root: SCNNode) {
        if root.childNode(withName: "htVleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicnicBlanketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVleCloth(on root: SCNNode) {
        if root.childNode(withName: "htVleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicnicBlanketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVleBase(on root: SCNNode) {
        if root.childNode(withName: "htVleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicnicBlanketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVleShadow(on root: SCNNode) {
        if root.childNode(withName: "htVleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVleShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPicnicBlanketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPicnicBlanketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
