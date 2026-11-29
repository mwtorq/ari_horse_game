import SceneKit
import UIKit

/// Soft HT SoftDateRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDateRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMJBlooms(on: root)
        addAMJStems(on: root)
        addAMJLeaves(on: root)
        addAMJBees(on: root)
        addAMJDew(on: root)
        addAMJGrass(on: root)
        addAMJButterfly(on: root)
        addAMJStone(on: root)
        addAMJSoil(on: root)
        addAMJCloth(on: root)
        addAMJBase(on: root)
        addAMJShadow(on: root)
        polishSoftDateRowMossCrestMaterials(on: root)
    }

    private static func addAMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDateRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMJStems(on root: SCNNode) {
        if root.childNode(withName: "htAMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDateRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDateRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMJBees(on root: SCNNode) {
        if root.childNode(withName: "htAMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDateRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMJDew(on root: SCNNode) {
        if root.childNode(withName: "htAMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDateRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDateRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDateRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMJStone(on root: SCNNode) {
        if root.childNode(withName: "htAMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDateRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDateRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDateRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMJBase(on root: SCNNode) {
        if root.childNode(withName: "htAMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDateRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDateRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDateRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
