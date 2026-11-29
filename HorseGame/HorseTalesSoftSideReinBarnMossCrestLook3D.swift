import SceneKit
import UIKit

/// Soft HT SoftSideReinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideReinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLQBlooms(on: root)
        addFLQStems(on: root)
        addFLQLeaves(on: root)
        addFLQBees(on: root)
        addFLQDew(on: root)
        addFLQGrass(on: root)
        addFLQButterfly(on: root)
        addFLQStone(on: root)
        addFLQSoil(on: root)
        addFLQCloth(on: root)
        addFLQBase(on: root)
        addFLQShadow(on: root)
        polishSoftSideReinBarnMossCrestMaterials(on: root)
    }

    private static func addFLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideReinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLQStems(on root: SCNNode) {
        if root.childNode(withName: "htFLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideReinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideReinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLQBees(on root: SCNNode) {
        if root.childNode(withName: "htFLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideReinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLQDew(on root: SCNNode) {
        if root.childNode(withName: "htFLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideReinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideReinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideReinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLQStone(on root: SCNNode) {
        if root.childNode(withName: "htFLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideReinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLQBase(on root: SCNNode) {
        if root.childNode(withName: "htFLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideReinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
