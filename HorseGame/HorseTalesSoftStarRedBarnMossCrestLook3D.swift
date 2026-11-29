import SceneKit
import UIKit

/// Soft HT SoftStarRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQABlooms(on: root)
        addJQAStems(on: root)
        addJQALeaves(on: root)
        addJQABees(on: root)
        addJQADew(on: root)
        addJQAGrass(on: root)
        addJQAButterfly(on: root)
        addJQAStone(on: root)
        addJQASoil(on: root)
        addJQACloth(on: root)
        addJQABase(on: root)
        addJQAShadow(on: root)
        polishSoftStarRedBarnMossCrestMaterials(on: root)
    }

    private static func addJQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQAStems(on root: SCNNode) {
        if root.childNode(withName: "htJQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQABees(on root: SCNNode) {
        if root.childNode(withName: "htJQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQADew(on root: SCNNode) {
        if root.childNode(withName: "htJQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQAStone(on root: SCNNode) {
        if root.childNode(withName: "htJQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQASoil(on root: SCNNode) {
        if root.childNode(withName: "htJQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQACloth(on root: SCNNode) {
        if root.childNode(withName: "htJQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQABase(on root: SCNNode) {
        if root.childNode(withName: "htJQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
