import SceneKit
import UIKit

/// Soft HT SoftPigeonCoteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigeonCoteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASEBlooms(on: root)
        addASEStems(on: root)
        addASELeaves(on: root)
        addASEBees(on: root)
        addASEDew(on: root)
        addASEGrass(on: root)
        addASEButterfly(on: root)
        addASEStone(on: root)
        addASESoil(on: root)
        addASECloth(on: root)
        addASEBase(on: root)
        addASEShadow(on: root)
        polishSoftPigeonCoteMossCrestMaterials(on: root)
    }

    private static func addASEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigeonCoteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASEStems(on root: SCNNode) {
        if root.childNode(withName: "htASEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigeonCoteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASELeaves(on root: SCNNode) {
        if root.childNode(withName: "htASELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigeonCoteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASEBees(on root: SCNNode) {
        if root.childNode(withName: "htASEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigeonCoteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASEDew(on root: SCNNode) {
        if root.childNode(withName: "htASEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigeonCoteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASEGrass(on root: SCNNode) {
        if root.childNode(withName: "htASEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigeonCoteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigeonCoteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASEStone(on root: SCNNode) {
        if root.childNode(withName: "htASEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigeonCoteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASESoil(on root: SCNNode) {
        if root.childNode(withName: "htASESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPigeonCoteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASECloth(on root: SCNNode) {
        if root.childNode(withName: "htASECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPigeonCoteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASEBase(on root: SCNNode) {
        if root.childNode(withName: "htASEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPigeonCoteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASEShadow(on root: SCNNode) {
        if root.childNode(withName: "htASEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPigeonCoteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigeonCoteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
