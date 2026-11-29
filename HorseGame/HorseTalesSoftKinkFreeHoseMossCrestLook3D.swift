import SceneKit
import UIKit

/// Soft HT SoftKinkFreeHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKinkFreeHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNJBlooms(on: root)
        addDNJStems(on: root)
        addDNJLeaves(on: root)
        addDNJBees(on: root)
        addDNJDew(on: root)
        addDNJGrass(on: root)
        addDNJButterfly(on: root)
        addDNJStone(on: root)
        addDNJSoil(on: root)
        addDNJCloth(on: root)
        addDNJBase(on: root)
        addDNJShadow(on: root)
        polishSoftKinkFreeHoseMossCrestMaterials(on: root)
    }

    private static func addDNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softKinkFreeHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNJStems(on root: SCNNode) {
        if root.childNode(withName: "htDNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softKinkFreeHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softKinkFreeHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNJBees(on root: SCNNode) {
        if root.childNode(withName: "htDNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softKinkFreeHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNJDew(on root: SCNNode) {
        if root.childNode(withName: "htDNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softKinkFreeHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softKinkFreeHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softKinkFreeHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNJStone(on root: SCNNode) {
        if root.childNode(withName: "htDNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softKinkFreeHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKinkFreeHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKinkFreeHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNJBase(on root: SCNNode) {
        if root.childNode(withName: "htDNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKinkFreeHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKinkFreeHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKinkFreeHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
