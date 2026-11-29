import SceneKit
import UIKit

/// Soft HT SoftIronRestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronRestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZJBlooms(on: root)
        addDZJStems(on: root)
        addDZJLeaves(on: root)
        addDZJBees(on: root)
        addDZJDew(on: root)
        addDZJGrass(on: root)
        addDZJButterfly(on: root)
        addDZJStone(on: root)
        addDZJSoil(on: root)
        addDZJCloth(on: root)
        addDZJBase(on: root)
        addDZJShadow(on: root)
        polishSoftIronRestMossCrestMaterials(on: root)
    }

    private static func addDZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronRestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZJStems(on root: SCNNode) {
        if root.childNode(withName: "htDZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronRestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronRestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZJBees(on root: SCNNode) {
        if root.childNode(withName: "htDZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronRestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZJDew(on root: SCNNode) {
        if root.childNode(withName: "htDZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronRestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronRestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronRestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZJStone(on root: SCNNode) {
        if root.childNode(withName: "htDZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronRestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronRestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronRestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZJBase(on root: SCNNode) {
        if root.childNode(withName: "htDZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronRestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIronRestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronRestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
