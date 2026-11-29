import SceneKit
import UIKit

/// Soft HT SoftCourseMapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCourseMapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMLBlooms(on: root)
        addFMLStems(on: root)
        addFMLLeaves(on: root)
        addFMLBees(on: root)
        addFMLDew(on: root)
        addFMLGrass(on: root)
        addFMLButterfly(on: root)
        addFMLStone(on: root)
        addFMLSoil(on: root)
        addFMLCloth(on: root)
        addFMLBase(on: root)
        addFMLShadow(on: root)
        polishSoftCourseMapBarnMossCrestMaterials(on: root)
    }

    private static func addFMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCourseMapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMLStems(on root: SCNNode) {
        if root.childNode(withName: "htFMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCourseMapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCourseMapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMLBees(on root: SCNNode) {
        if root.childNode(withName: "htFMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCourseMapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMLDew(on root: SCNNode) {
        if root.childNode(withName: "htFMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCourseMapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCourseMapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCourseMapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMLStone(on root: SCNNode) {
        if root.childNode(withName: "htFMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCourseMapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCourseMapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCourseMapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMLBase(on root: SCNNode) {
        if root.childNode(withName: "htFMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCourseMapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCourseMapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCourseMapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
