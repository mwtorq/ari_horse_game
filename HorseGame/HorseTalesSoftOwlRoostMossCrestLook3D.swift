import SceneKit
import UIKit

/// Soft HT SoftOwlRoostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlRoostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJSBlooms(on: root)
        addBJSStems(on: root)
        addBJSLeaves(on: root)
        addBJSBees(on: root)
        addBJSDew(on: root)
        addBJSGrass(on: root)
        addBJSButterfly(on: root)
        addBJSStone(on: root)
        addBJSSoil(on: root)
        addBJSCloth(on: root)
        addBJSBase(on: root)
        addBJSShadow(on: root)
        polishSoftOwlRoostMossCrestMaterials(on: root)
    }

    private static func addBJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlRoostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJSStems(on root: SCNNode) {
        if root.childNode(withName: "htBJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlRoostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlRoostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJSBees(on root: SCNNode) {
        if root.childNode(withName: "htBJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlRoostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJSDew(on root: SCNNode) {
        if root.childNode(withName: "htBJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlRoostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlRoostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlRoostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJSStone(on root: SCNNode) {
        if root.childNode(withName: "htBJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlRoostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlRoostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlRoostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJSBase(on root: SCNNode) {
        if root.childNode(withName: "htBJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlRoostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlRoostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlRoostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
