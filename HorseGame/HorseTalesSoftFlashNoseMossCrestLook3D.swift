import SceneKit
import UIKit

/// Soft HT SoftFlashNoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashNoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWJBlooms(on: root)
        addAWJStems(on: root)
        addAWJLeaves(on: root)
        addAWJBees(on: root)
        addAWJDew(on: root)
        addAWJGrass(on: root)
        addAWJButterfly(on: root)
        addAWJStone(on: root)
        addAWJSoil(on: root)
        addAWJCloth(on: root)
        addAWJBase(on: root)
        addAWJShadow(on: root)
        polishSoftFlashNoseMossCrestMaterials(on: root)
    }

    private static func addAWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashNoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWJStems(on root: SCNNode) {
        if root.childNode(withName: "htAWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashNoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashNoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWJBees(on root: SCNNode) {
        if root.childNode(withName: "htAWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashNoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWJDew(on root: SCNNode) {
        if root.childNode(withName: "htAWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashNoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashNoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashNoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWJStone(on root: SCNNode) {
        if root.childNode(withName: "htAWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashNoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWJBase(on root: SCNNode) {
        if root.childNode(withName: "htAWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlashNoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashNoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
