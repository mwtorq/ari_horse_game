import SceneKit
import UIKit

/// Soft HT SoftCavessonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavessonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWIBlooms(on: root)
        addAWIStems(on: root)
        addAWILeaves(on: root)
        addAWIBees(on: root)
        addAWIDew(on: root)
        addAWIGrass(on: root)
        addAWIButterfly(on: root)
        addAWIStone(on: root)
        addAWISoil(on: root)
        addAWICloth(on: root)
        addAWIBase(on: root)
        addAWIShadow(on: root)
        polishSoftCavessonMossCrestMaterials(on: root)
    }

    private static func addAWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavessonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWIStems(on root: SCNNode) {
        if root.childNode(withName: "htAWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavessonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavessonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWIBees(on root: SCNNode) {
        if root.childNode(withName: "htAWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavessonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWIDew(on root: SCNNode) {
        if root.childNode(withName: "htAWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavessonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavessonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavessonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWIStone(on root: SCNNode) {
        if root.childNode(withName: "htAWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavessonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWISoil(on root: SCNNode) {
        if root.childNode(withName: "htAWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavessonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWICloth(on root: SCNNode) {
        if root.childNode(withName: "htAWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavessonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWIBase(on root: SCNNode) {
        if root.childNode(withName: "htAWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavessonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCavessonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavessonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
