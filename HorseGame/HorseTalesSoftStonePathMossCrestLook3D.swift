import SceneKit
import UIKit

/// Soft HT SoftStonePathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStonePathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQABlooms(on: root)
        addAQAStems(on: root)
        addAQALeaves(on: root)
        addAQABees(on: root)
        addAQADew(on: root)
        addAQAGrass(on: root)
        addAQAButterfly(on: root)
        addAQAStone(on: root)
        addAQASoil(on: root)
        addAQACloth(on: root)
        addAQABase(on: root)
        addAQAShadow(on: root)
        polishSoftStonePathMossCrestMaterials(on: root)
    }

    private static func addAQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStonePathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQAStems(on root: SCNNode) {
        if root.childNode(withName: "htAQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStonePathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStonePathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQABees(on root: SCNNode) {
        if root.childNode(withName: "htAQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStonePathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQADew(on root: SCNNode) {
        if root.childNode(withName: "htAQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStonePathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStonePathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStonePathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQAStone(on root: SCNNode) {
        if root.childNode(withName: "htAQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStonePathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQASoil(on root: SCNNode) {
        if root.childNode(withName: "htAQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStonePathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQACloth(on root: SCNNode) {
        if root.childNode(withName: "htAQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStonePathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQABase(on root: SCNNode) {
        if root.childNode(withName: "htAQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStonePathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStonePathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStonePathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
