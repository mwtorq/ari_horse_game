import SceneKit
import UIKit

/// Soft HT SoftCircleSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCircleSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVQBlooms(on: root)
        addEVQStems(on: root)
        addEVQLeaves(on: root)
        addEVQBees(on: root)
        addEVQDew(on: root)
        addEVQGrass(on: root)
        addEVQButterfly(on: root)
        addEVQStone(on: root)
        addEVQSoil(on: root)
        addEVQCloth(on: root)
        addEVQBase(on: root)
        addEVQShadow(on: root)
        polishSoftCircleSnipMossCrestMaterials(on: root)
    }

    private static func addEVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCircleSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVQStems(on root: SCNNode) {
        if root.childNode(withName: "htEVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCircleSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCircleSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVQBees(on root: SCNNode) {
        if root.childNode(withName: "htEVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCircleSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVQDew(on root: SCNNode) {
        if root.childNode(withName: "htEVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCircleSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCircleSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCircleSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVQStone(on root: SCNNode) {
        if root.childNode(withName: "htEVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCircleSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCircleSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCircleSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVQBase(on root: SCNNode) {
        if root.childNode(withName: "htEVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCircleSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCircleSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCircleSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
