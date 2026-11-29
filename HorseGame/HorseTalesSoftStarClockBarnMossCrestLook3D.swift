import SceneKit
import UIKit

/// Soft HT SoftStarClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQOBlooms(on: root)
        addJQOStems(on: root)
        addJQOLeaves(on: root)
        addJQOBees(on: root)
        addJQODew(on: root)
        addJQOGrass(on: root)
        addJQOButterfly(on: root)
        addJQOStone(on: root)
        addJQOSoil(on: root)
        addJQOCloth(on: root)
        addJQOBase(on: root)
        addJQOShadow(on: root)
        polishSoftStarClockBarnMossCrestMaterials(on: root)
    }

    private static func addJQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQOStems(on root: SCNNode) {
        if root.childNode(withName: "htJQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQOBees(on root: SCNNode) {
        if root.childNode(withName: "htJQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQODew(on root: SCNNode) {
        if root.childNode(withName: "htJQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQOStone(on root: SCNNode) {
        if root.childNode(withName: "htJQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQOBase(on root: SCNNode) {
        if root.childNode(withName: "htJQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
