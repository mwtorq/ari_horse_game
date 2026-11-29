import SceneKit
import UIKit

/// Soft HT SoftPepperMillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperMillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbuBlooms(on: root)
        addCbuStems(on: root)
        addCbuLeaves(on: root)
        addCbuBees(on: root)
        addCbuDew(on: root)
        addCbuGrass(on: root)
        addCbuButterfly(on: root)
        addCbuStone(on: root)
        addCbuSoil(on: root)
        addCbuCloth(on: root)
        addCbuBase(on: root)
        addCbuShadow(on: root)
        polishSoftPepperMillMossCrestMaterials(on: root)
    }

    private static func addCbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperMillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbuStems(on root: SCNNode) {
        if root.childNode(withName: "htCbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperMillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperMillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbuBees(on root: SCNNode) {
        if root.childNode(withName: "htCbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperMillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbuDew(on root: SCNNode) {
        if root.childNode(withName: "htCbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperMillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperMillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperMillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbuStone(on root: SCNNode) {
        if root.childNode(withName: "htCbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperMillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPepperMillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPepperMillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbuBase(on root: SCNNode) {
        if root.childNode(withName: "htCbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPepperMillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPepperMillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperMillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
