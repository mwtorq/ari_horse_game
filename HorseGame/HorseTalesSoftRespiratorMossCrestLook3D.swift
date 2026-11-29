import SceneKit
import UIKit

/// Soft HT SoftRespiratorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRespiratorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXQBlooms(on: root)
        addCXQStems(on: root)
        addCXQLeaves(on: root)
        addCXQBees(on: root)
        addCXQDew(on: root)
        addCXQGrass(on: root)
        addCXQButterfly(on: root)
        addCXQStone(on: root)
        addCXQSoil(on: root)
        addCXQCloth(on: root)
        addCXQBase(on: root)
        addCXQShadow(on: root)
        polishSoftRespiratorMossCrestMaterials(on: root)
    }

    private static func addCXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRespiratorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXQStems(on root: SCNNode) {
        if root.childNode(withName: "htCXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRespiratorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRespiratorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXQBees(on root: SCNNode) {
        if root.childNode(withName: "htCXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRespiratorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXQDew(on root: SCNNode) {
        if root.childNode(withName: "htCXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRespiratorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRespiratorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRespiratorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXQStone(on root: SCNNode) {
        if root.childNode(withName: "htCXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRespiratorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRespiratorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRespiratorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXQBase(on root: SCNNode) {
        if root.childNode(withName: "htCXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRespiratorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRespiratorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRespiratorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
