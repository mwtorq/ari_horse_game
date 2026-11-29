import SceneKit
import UIKit

/// Soft HT SoftCrampBallsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrampBallsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXawBlooms(on: root)
        addXawStems(on: root)
        addXawLeaves(on: root)
        addXawBees(on: root)
        addXawDew(on: root)
        addXawGrass(on: root)
        addXawButterfly(on: root)
        addXawStone(on: root)
        addXawSoil(on: root)
        addXawCloth(on: root)
        addXawBase(on: root)
        addXawShadow(on: root)
        polishSoftCrampBallsCrestMaterials(on: root)
    }

    private static func addXawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrampBallsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXawStems(on root: SCNNode) {
        if root.childNode(withName: "htXawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrampBallsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrampBallsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXawBees(on root: SCNNode) {
        if root.childNode(withName: "htXawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrampBallsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXawDew(on root: SCNNode) {
        if root.childNode(withName: "htXawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrampBallsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXawGrass(on root: SCNNode) {
        if root.childNode(withName: "htXawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrampBallsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrampBallsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXawStone(on root: SCNNode) {
        if root.childNode(withName: "htXawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrampBallsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXawSoil(on root: SCNNode) {
        if root.childNode(withName: "htXawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrampBallsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXawCloth(on root: SCNNode) {
        if root.childNode(withName: "htXawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrampBallsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXawBase(on root: SCNNode) {
        if root.childNode(withName: "htXawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrampBallsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXawShadow(on root: SCNNode) {
        if root.childNode(withName: "htXawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXawShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrampBallsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrampBallsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
