import SceneKit
import UIKit

/// Soft HT SoftStrapLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOJBlooms(on: root)
        addKOJStems(on: root)
        addKOJLeaves(on: root)
        addKOJBees(on: root)
        addKOJDew(on: root)
        addKOJGrass(on: root)
        addKOJButterfly(on: root)
        addKOJStone(on: root)
        addKOJSoil(on: root)
        addKOJCloth(on: root)
        addKOJBase(on: root)
        addKOJShadow(on: root)
        polishSoftStrapLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOJStems(on root: SCNNode) {
        if root.childNode(withName: "htKOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOJBees(on root: SCNNode) {
        if root.childNode(withName: "htKOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOJDew(on root: SCNNode) {
        if root.childNode(withName: "htKOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOJStone(on root: SCNNode) {
        if root.childNode(withName: "htKOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOJBase(on root: SCNNode) {
        if root.childNode(withName: "htKOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrapLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
