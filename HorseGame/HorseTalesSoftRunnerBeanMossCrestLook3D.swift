import SceneKit
import UIKit

/// Soft HT SoftRunnerBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunnerBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACJBlooms(on: root)
        addACJStems(on: root)
        addACJLeaves(on: root)
        addACJBees(on: root)
        addACJDew(on: root)
        addACJGrass(on: root)
        addACJButterfly(on: root)
        addACJStone(on: root)
        addACJSoil(on: root)
        addACJCloth(on: root)
        addACJBase(on: root)
        addACJShadow(on: root)
        polishSoftRunnerBeanMossCrestMaterials(on: root)
    }

    private static func addACJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunnerBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACJStems(on root: SCNNode) {
        if root.childNode(withName: "htACJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunnerBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunnerBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACJBees(on root: SCNNode) {
        if root.childNode(withName: "htACJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunnerBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACJDew(on root: SCNNode) {
        if root.childNode(withName: "htACJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunnerBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACJGrass(on root: SCNNode) {
        if root.childNode(withName: "htACJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunnerBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunnerBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACJStone(on root: SCNNode) {
        if root.childNode(withName: "htACJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunnerBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACJSoil(on root: SCNNode) {
        if root.childNode(withName: "htACJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRunnerBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACJCloth(on root: SCNNode) {
        if root.childNode(withName: "htACJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRunnerBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACJBase(on root: SCNNode) {
        if root.childNode(withName: "htACJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRunnerBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACJShadow(on root: SCNNode) {
        if root.childNode(withName: "htACJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRunnerBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunnerBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
