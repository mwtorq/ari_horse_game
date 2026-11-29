import SceneKit
import UIKit

/// Soft HT SoftCauchoisPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCauchoisPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQJBlooms(on: root)
        addBQJStems(on: root)
        addBQJLeaves(on: root)
        addBQJBees(on: root)
        addBQJDew(on: root)
        addBQJGrass(on: root)
        addBQJButterfly(on: root)
        addBQJStone(on: root)
        addBQJSoil(on: root)
        addBQJCloth(on: root)
        addBQJBase(on: root)
        addBQJShadow(on: root)
        polishSoftCauchoisPigeonMossCrestMaterials(on: root)
    }

    private static func addBQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCauchoisPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQJStems(on root: SCNNode) {
        if root.childNode(withName: "htBQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCauchoisPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCauchoisPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQJBees(on root: SCNNode) {
        if root.childNode(withName: "htBQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCauchoisPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQJDew(on root: SCNNode) {
        if root.childNode(withName: "htBQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCauchoisPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCauchoisPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCauchoisPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQJStone(on root: SCNNode) {
        if root.childNode(withName: "htBQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCauchoisPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCauchoisPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCauchoisPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQJBase(on root: SCNNode) {
        if root.childNode(withName: "htBQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCauchoisPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCauchoisPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCauchoisPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
