import SceneKit
import UIKit

/// Soft HT SoftStarFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQWBlooms(on: root)
        addJQWStems(on: root)
        addJQWLeaves(on: root)
        addJQWBees(on: root)
        addJQWDew(on: root)
        addJQWGrass(on: root)
        addJQWButterfly(on: root)
        addJQWStone(on: root)
        addJQWSoil(on: root)
        addJQWCloth(on: root)
        addJQWBase(on: root)
        addJQWShadow(on: root)
        polishSoftStarFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQWStems(on root: SCNNode) {
        if root.childNode(withName: "htJQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQWBees(on root: SCNNode) {
        if root.childNode(withName: "htJQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQWDew(on root: SCNNode) {
        if root.childNode(withName: "htJQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQWStone(on root: SCNNode) {
        if root.childNode(withName: "htJQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQWBase(on root: SCNNode) {
        if root.childNode(withName: "htJQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
