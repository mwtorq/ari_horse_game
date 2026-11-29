import SceneKit
import UIKit

/// Soft HT SoftPailOpenerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPailOpenerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERJBlooms(on: root)
        addERJStems(on: root)
        addERJLeaves(on: root)
        addERJBees(on: root)
        addERJDew(on: root)
        addERJGrass(on: root)
        addERJButterfly(on: root)
        addERJStone(on: root)
        addERJSoil(on: root)
        addERJCloth(on: root)
        addERJBase(on: root)
        addERJShadow(on: root)
        polishSoftPailOpenerMossCrestMaterials(on: root)
    }

    private static func addERJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPailOpenerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERJStems(on root: SCNNode) {
        if root.childNode(withName: "htERJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPailOpenerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPailOpenerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERJBees(on root: SCNNode) {
        if root.childNode(withName: "htERJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPailOpenerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERJDew(on root: SCNNode) {
        if root.childNode(withName: "htERJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPailOpenerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERJGrass(on root: SCNNode) {
        if root.childNode(withName: "htERJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPailOpenerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPailOpenerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERJStone(on root: SCNNode) {
        if root.childNode(withName: "htERJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPailOpenerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERJSoil(on root: SCNNode) {
        if root.childNode(withName: "htERJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPailOpenerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERJCloth(on root: SCNNode) {
        if root.childNode(withName: "htERJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPailOpenerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERJBase(on root: SCNNode) {
        if root.childNode(withName: "htERJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPailOpenerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERJShadow(on root: SCNNode) {
        if root.childNode(withName: "htERJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPailOpenerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPailOpenerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
