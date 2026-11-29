import SceneKit
import UIKit

/// Soft HT SoftStrapBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNJBlooms(on: root)
        addKNJStems(on: root)
        addKNJLeaves(on: root)
        addKNJBees(on: root)
        addKNJDew(on: root)
        addKNJGrass(on: root)
        addKNJButterfly(on: root)
        addKNJStone(on: root)
        addKNJSoil(on: root)
        addKNJCloth(on: root)
        addKNJBase(on: root)
        addKNJShadow(on: root)
        polishSoftStrapBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNJStems(on root: SCNNode) {
        if root.childNode(withName: "htKNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNJBees(on root: SCNNode) {
        if root.childNode(withName: "htKNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNJDew(on root: SCNNode) {
        if root.childNode(withName: "htKNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNJStone(on root: SCNNode) {
        if root.childNode(withName: "htKNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNJBase(on root: SCNNode) {
        if root.childNode(withName: "htKNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrapBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
