import SceneKit
import UIKit

/// Soft HT SoftStirrupTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWYBlooms(on: root)
        addHWYStems(on: root)
        addHWYLeaves(on: root)
        addHWYBees(on: root)
        addHWYDew(on: root)
        addHWYGrass(on: root)
        addHWYButterfly(on: root)
        addHWYStone(on: root)
        addHWYSoil(on: root)
        addHWYCloth(on: root)
        addHWYBase(on: root)
        addHWYShadow(on: root)
        polishSoftStirrupTagMossCrestMaterials(on: root)
    }

    private static func addHWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWYStems(on root: SCNNode) {
        if root.childNode(withName: "htHWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWYBees(on root: SCNNode) {
        if root.childNode(withName: "htHWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWYDew(on root: SCNNode) {
        if root.childNode(withName: "htHWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWYStone(on root: SCNNode) {
        if root.childNode(withName: "htHWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWYBase(on root: SCNNode) {
        if root.childNode(withName: "htHWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
