import SceneKit
import UIKit

/// Soft HT SoftAllspiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAllspiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGJBlooms(on: root)
        addAGJStems(on: root)
        addAGJLeaves(on: root)
        addAGJBees(on: root)
        addAGJDew(on: root)
        addAGJGrass(on: root)
        addAGJButterfly(on: root)
        addAGJStone(on: root)
        addAGJSoil(on: root)
        addAGJCloth(on: root)
        addAGJBase(on: root)
        addAGJShadow(on: root)
        polishSoftAllspiceRowMossCrestMaterials(on: root)
    }

    private static func addAGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAllspiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGJStems(on root: SCNNode) {
        if root.childNode(withName: "htAGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAllspiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAllspiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGJBees(on root: SCNNode) {
        if root.childNode(withName: "htAGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAllspiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGJDew(on root: SCNNode) {
        if root.childNode(withName: "htAGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAllspiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAllspiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAllspiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGJStone(on root: SCNNode) {
        if root.childNode(withName: "htAGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAllspiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllspiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllspiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGJBase(on root: SCNNode) {
        if root.childNode(withName: "htAGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllspiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAllspiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAllspiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
