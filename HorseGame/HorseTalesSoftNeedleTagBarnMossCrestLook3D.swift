import SceneKit
import UIKit

/// Soft HT SoftNeedleTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCQBlooms(on: root)
        addKCQStems(on: root)
        addKCQLeaves(on: root)
        addKCQBees(on: root)
        addKCQDew(on: root)
        addKCQGrass(on: root)
        addKCQButterfly(on: root)
        addKCQStone(on: root)
        addKCQSoil(on: root)
        addKCQCloth(on: root)
        addKCQBase(on: root)
        addKCQShadow(on: root)
        polishSoftNeedleTagBarnMossCrestMaterials(on: root)
    }

    private static func addKCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCQStems(on root: SCNNode) {
        if root.childNode(withName: "htKCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCQBees(on root: SCNNode) {
        if root.childNode(withName: "htKCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCQDew(on root: SCNNode) {
        if root.childNode(withName: "htKCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCQStone(on root: SCNNode) {
        if root.childNode(withName: "htKCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCQBase(on root: SCNNode) {
        if root.childNode(withName: "htKCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
