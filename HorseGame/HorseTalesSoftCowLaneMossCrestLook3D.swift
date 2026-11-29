import SceneKit
import UIKit

/// Soft HT SoftCowLaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowLaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUweBlooms(on: root)
        addUweStems(on: root)
        addUweLeaves(on: root)
        addUweBees(on: root)
        addUweDew(on: root)
        addUweGrass(on: root)
        addUweButterfly(on: root)
        addUweStone(on: root)
        addUweSoil(on: root)
        addUweCloth(on: root)
        addUweBase(on: root)
        addUweShadow(on: root)
        polishSoftCowLaneMossCrestMaterials(on: root)
    }

    private static func addUweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowLaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUweStems(on root: SCNNode) {
        if root.childNode(withName: "htUweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowLaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowLaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUweBees(on root: SCNNode) {
        if root.childNode(withName: "htUweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowLaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUweDew(on root: SCNNode) {
        if root.childNode(withName: "htUweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowLaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUweGrass(on root: SCNNode) {
        if root.childNode(withName: "htUweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowLaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowLaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUweStone(on root: SCNNode) {
        if root.childNode(withName: "htUweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowLaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUweSoil(on root: SCNNode) {
        if root.childNode(withName: "htUweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCowLaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUweCloth(on root: SCNNode) {
        if root.childNode(withName: "htUweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCowLaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUweBase(on root: SCNNode) {
        if root.childNode(withName: "htUweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCowLaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUweShadow(on root: SCNNode) {
        if root.childNode(withName: "htUweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUweShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCowLaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowLaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
