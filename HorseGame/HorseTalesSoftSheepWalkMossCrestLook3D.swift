import SceneKit
import UIKit

/// Soft HT SoftSheepWalkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepWalkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVweBlooms(on: root)
        addVweStems(on: root)
        addVweLeaves(on: root)
        addVweBees(on: root)
        addVweDew(on: root)
        addVweGrass(on: root)
        addVweButterfly(on: root)
        addVweStone(on: root)
        addVweSoil(on: root)
        addVweCloth(on: root)
        addVweBase(on: root)
        addVweShadow(on: root)
        polishSoftSheepWalkMossCrestMaterials(on: root)
    }

    private static func addVweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepWalkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVweStems(on root: SCNNode) {
        if root.childNode(withName: "htVweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepWalkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepWalkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVweBees(on root: SCNNode) {
        if root.childNode(withName: "htVweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepWalkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVweDew(on root: SCNNode) {
        if root.childNode(withName: "htVweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepWalkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVweGrass(on root: SCNNode) {
        if root.childNode(withName: "htVweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepWalkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepWalkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVweStone(on root: SCNNode) {
        if root.childNode(withName: "htVweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepWalkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVweSoil(on root: SCNNode) {
        if root.childNode(withName: "htVweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheepWalkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVweCloth(on root: SCNNode) {
        if root.childNode(withName: "htVweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheepWalkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVweBase(on root: SCNNode) {
        if root.childNode(withName: "htVweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheepWalkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVweShadow(on root: SCNNode) {
        if root.childNode(withName: "htVweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVweShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSheepWalkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepWalkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
